package com.bulk.kyro.bll.services.impls;

import com.bulk.kyro.api.models.exerciseworkout.requests.ExerciseWorkoutRequest;
import com.bulk.kyro.api.models.exerciseworkout.responses.ExerciseWorkoutResponse;
import com.bulk.kyro.api.models.workoutsession.requests.WorkoutSessionRequest;
import com.bulk.kyro.api.models.workoutsession.responses.WorkoutSessionResponse;
import com.bulk.kyro.api.models.workoutset.requests.WorkoutSetRequest;
import com.bulk.kyro.bll.exceptions.exercise.ExerciseNotFoundException;
import com.bulk.kyro.bll.exceptions.workout.WorkoutSessionNotFoundException;
import com.bulk.kyro.bll.exceptions.workout.EmptyWorkoutSessionException;
import com.bulk.kyro.bll.exceptions.workout.DuplicateExerciseInSessionException;
import com.bulk.kyro.bll.exceptions.workout.EmptyExerciseSetsException;
import com.bulk.kyro.bll.exceptions.workout.InvalidWorkoutSetException;
import com.bulk.kyro.bll.exceptions.workout.WorkoutSetNotFoundException;
import com.bulk.kyro.bll.services.WorkoutSessionService;
import com.bulk.kyro.bll.services.WorkoutSetService;
import com.bulk.kyro.dal.repositories.ExerciseRepository;
import com.bulk.kyro.dal.repositories.WorkoutSessionRepository;
import com.bulk.kyro.dl.entities.ExerciseEntity;
import com.bulk.kyro.dl.entities.UserEntity;
import com.bulk.kyro.dl.entities.WorkoutSessionEntity;
import com.bulk.kyro.dl.entities.WorkoutSetEntity;
import com.bulk.kyro.dl.enums.Measure;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.HashSet;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class WorkoutSessionServiceImpl implements WorkoutSessionService {

    private final WorkoutSessionRepository workoutSessionRepository;
    private final ExerciseRepository exerciseRepository;
    private final WorkoutSetService workoutSetService;

    @Override
    public Page<WorkoutSessionResponse> findSessions(Integer userId, Pageable pageable) {
        return workoutSessionRepository.findByUserId(userId, pageable).map(this::toResponse);
    }

    @Override
    public WorkoutSessionResponse findSession(Integer sessionId, Integer userId) {
        return toResponse(findEntity(sessionId, userId));
    }

    @Override
    @Transactional
    public WorkoutSessionResponse createSession(WorkoutSessionRequest request, UserEntity user) {
        WorkoutSessionEntity savedSession = workoutSessionRepository.save(request.toEntity(user));
        saveExerciseWorkouts(savedSession, request.exercises());
        return toResponse(savedSession);
    }

    @Override
    @Transactional
    public void updateSession(Integer sessionId, WorkoutSessionRequest request, UserEntity user) {
        WorkoutSessionEntity existing = findEntity(sessionId, user.getId());

        existing.setName(request.name());
        existing.setDate(request.date());
        existing.setNotes(request.notes());
        existing.setDurationSeconds(request.durationSeconds());

        saveExerciseWorkouts(existing, request.exercises());
    }

    @Override
    public void deleteSession(Integer id, Integer userId) {
        if (!workoutSessionRepository.existsByIdAndUserId(id, userId)) {
            throw new WorkoutSessionNotFoundException(id);
        }
        workoutSessionRepository.deleteById(id);
    }

    private WorkoutSessionEntity findEntity(Integer sessionId, Integer userId) {
        WorkoutSessionEntity session = workoutSessionRepository.findByIdAndUserId(sessionId, userId);
        if (session == null) {
            throw new WorkoutSessionNotFoundException(sessionId);
        }
        return session;
    }

    private WorkoutSessionResponse toResponse(WorkoutSessionEntity session) {
        List<WorkoutSetEntity> sets = workoutSetService.findBySessionId(session.getId());
        Map<ExerciseEntity, List<WorkoutSetEntity>> byExercise = sets.stream()
                .collect(Collectors.groupingBy(WorkoutSetEntity::getExercise));

        List<ExerciseWorkoutResponse> exercises = byExercise.entrySet().stream()
                .map(e -> ExerciseWorkoutResponse.fromEntity(e.getKey(), e.getValue()))
                .toList();

        return WorkoutSessionResponse.fromEntity(session, exercises);
    }

    private void saveExerciseWorkouts(WorkoutSessionEntity session, List<ExerciseWorkoutRequest> exercises) {
        validateExercises(exercises);

        List<WorkoutSetEntity> existingSets = workoutSetService.findBySessionId(session.getId());

        Set<Integer> receivedIds = new HashSet<>();

        for (ExerciseWorkoutRequest ew : exercises) {
            ExerciseEntity exercise = exerciseRepository.findVisibleById(ew.exerciseId(), session.getUser().getId()).orElseThrow(() -> new ExerciseNotFoundException(ew.exerciseId()));

            for (int i = 0; i < ew.sets().size(); i++) {
                WorkoutSetRequest request = ew.sets().get(i);
                validateSet(exercise, request);

                if (request.id() == null) {
                    //- Create Workout Set
                    workoutSetService.save(request.toEntity(i + 1, session, exercise));
                } else {
                    //- Update Workout Set
                    WorkoutSetEntity set = existingSets.stream()
                            .filter(s -> s.getId().equals(request.id()))
                            .findFirst()
                            .orElseThrow(() -> new WorkoutSetNotFoundException(request.id()));

                    set.setWeight(request.weight());
                    set.setReps(request.reps());
                    set.setDurationSeconds(request.durationSeconds());
                    set.setOrderIndex(i + 1);

                    receivedIds.add(set.getId());
                }
            }
        }

        //- Delete Removed Sets
        List<WorkoutSetEntity> toDelete = existingSets.stream()
                .filter(s -> !receivedIds.contains(s.getId()))
                .toList();

        workoutSetService.deleteAll(toDelete);
    }

    //- REPS needs weight and reps, DURATION needs a duration, BOTH needs reps and a duration
    private void validateSet(ExerciseEntity exercise, WorkoutSetRequest set) {
        Measure measure = exercise.getMeasure();

        if (measure == Measure.REPS && set.weight() == null) {
            throw new InvalidWorkoutSetException(exercise.getName() + " needs a weight.");
        }
        if (measure != Measure.DURATION && set.reps() == null) {
            throw new InvalidWorkoutSetException(exercise.getName() + " needs reps.");
        }
        if (measure != Measure.REPS && set.durationSeconds() == null) {
            throw new InvalidWorkoutSetException(exercise.getName() + " needs a duration.");
        }
    }

    private void validateExercises(List<ExerciseWorkoutRequest> exercises) {
        if (exercises == null || exercises.isEmpty()) {
            throw new EmptyWorkoutSessionException();
        }

        Set<Integer> exerciseIds = new HashSet<>();

        for (ExerciseWorkoutRequest ew : exercises) {
            if (!exerciseIds.add(ew.exerciseId())) {
                throw new DuplicateExerciseInSessionException(ew.exerciseId());
            }

            if (ew.sets() == null || ew.sets().isEmpty()) {
                throw new EmptyExerciseSetsException(ew.exerciseId());
            }
        }
    }
}
