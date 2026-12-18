package com.bulk.kyro.bll.services.impls;

import com.bulk.kyro.api.models.routine.request.RoutineRequest;
import com.bulk.kyro.api.models.routine.response.RoutineResponse;
import com.bulk.kyro.bll.exceptions.exercise.ExerciseNotFoundException;
import com.bulk.kyro.bll.exceptions.routine.DuplicateExerciseInRoutineException;
import com.bulk.kyro.bll.exceptions.routine.RoutineNotFoundException;
import com.bulk.kyro.bll.services.RoutineService;
import com.bulk.kyro.dal.repositories.ExerciseRepository;
import com.bulk.kyro.dal.repositories.RoutineRepository;
import com.bulk.kyro.dl.entities.ExerciseEntity;
import com.bulk.kyro.dl.entities.RoutineEntity;
import com.bulk.kyro.dl.entities.UserEntity;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

@Service
@RequiredArgsConstructor
public class RoutineServiceImpl implements RoutineService {

    private final RoutineRepository routineRepository;
    private final ExerciseRepository exerciseRepository;

    @Override
    public Page<RoutineResponse> findAll(UserEntity user, Pageable pageable) {
        return routineRepository.findByUserId(user.getId(), pageable).map(RoutineResponse::fromEntity);
    }

    @Override
    public RoutineResponse findById(Integer id, UserEntity user) {
        return RoutineResponse.fromEntity(findEntityById(id, user));
    }

    @Override
    @Transactional
    public RoutineResponse save(RoutineRequest request, UserEntity user) {
        List<ExerciseEntity> exercises = findExercises(request.exerciseIds(), user);
        RoutineEntity saved = routineRepository.save(request.toEntity(exercises, user));
        return RoutineResponse.fromEntity(saved);
    }

    @Override
    @Transactional
    public RoutineResponse update(Integer id, RoutineRequest request, UserEntity user) {
        RoutineEntity existing = findEntityById(id, user);
        List<ExerciseEntity> exercises = findExercises(request.exerciseIds(), user);

        existing.setName(request.name());
        existing.getExercises().clear();
        existing.getExercises().addAll(exercises);

        return RoutineResponse.fromEntity(existing);
    }

    @Override
    @Transactional
    public void delete(Integer id, UserEntity user) {
        routineRepository.delete(findEntityById(id, user));
    }

    //- Only the routines of the user
    private RoutineEntity findEntityById(Integer id, UserEntity user) {
        return routineRepository.findByIdAndUserId(id, user.getId())
                .orElseThrow(() -> new RoutineNotFoundException(id));
    }

    //- Keeps the order of the ids
    private List<ExerciseEntity> findExercises(List<Integer> exerciseIds, UserEntity user) {
        Set<Integer> seen = new HashSet<>();
        List<ExerciseEntity> exercises = new ArrayList<>();

        for (Integer exerciseId : exerciseIds) {
            if (!seen.add(exerciseId)) {
                throw new DuplicateExerciseInRoutineException(exerciseId);
            }
            //- Catalog exercise or personal exercise of the user
            ExerciseEntity exercise = exerciseRepository.findVisibleById(exerciseId, user.getId())
                    .orElseThrow(() -> new ExerciseNotFoundException(exerciseId));
            exercises.add(exercise);
        }
        return exercises;
    }
}
