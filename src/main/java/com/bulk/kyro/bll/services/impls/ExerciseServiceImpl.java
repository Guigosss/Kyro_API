package com.bulk.kyro.bll.services.impls;

import com.bulk.kyro.api.models.exercise.requests.ExerciseRequest;
import com.bulk.kyro.api.models.exercise.responses.ExerciseResponse;
import com.bulk.kyro.bll.exceptions.exercise.ExerciseNotFoundException;
import com.bulk.kyro.bll.services.ExerciseService;
import com.bulk.kyro.bll.services.MuscleGroupService;
import com.bulk.kyro.dal.repositories.ExerciseRepository;
import com.bulk.kyro.dl.entities.ExerciseEntity;
import com.bulk.kyro.dl.entities.MuscleGroupEntity;
import com.bulk.kyro.dl.entities.UserEntity;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;

import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Set;

@Service
@RequiredArgsConstructor
public class ExerciseServiceImpl implements ExerciseService {

    private final ExerciseRepository exerciseRepository;
    private final MuscleGroupService muscleGroupService;

    @Override
    public Page<ExerciseResponse> find(UserEntity user, Pageable pageable) {
        return exerciseRepository.findVisible(userId(user), pageable).map(ExerciseResponse::fromEntity);
    }

    @Override
    public ExerciseResponse findById(Integer id, UserEntity user) {
        return ExerciseResponse.fromEntity(findEntityById(id, user));
    }

    @Override
    @Transactional
    public ExerciseResponse save(ExerciseRequest request, UserEntity user) {
        Set<MuscleGroupEntity> muscleGroups = muscleGroupService.findAllByIds(request.muscleGroupIds());
        //- An admin adds to the catalog, a user adds a personal exercise
        UserEntity owner = user.getRole().getName().equals("ADMIN") ? null : user;
        ExerciseEntity saved = exerciseRepository.save(request.toEntity(muscleGroups, owner));
        return ExerciseResponse.fromEntity(saved);
    }

    @Override
    @Transactional
    public ExerciseResponse update(Integer id, ExerciseRequest request, UserEntity user) {
        ExerciseEntity existing = findEditableById(id, user);
        Set<MuscleGroupEntity> muscleGroups = muscleGroupService.findAllByIds(request.muscleGroupIds());

        existing.setName(request.name());
        existing.setMeasure(request.measure());
        existing.getMuscleGroups().clear();
        existing.getMuscleGroups().addAll(muscleGroups);

        return ExerciseResponse.fromEntity(existing);
    }

    @Override
    @Transactional
    public void delete(Integer id, UserEntity user) {
        //- Not a real delete: the old sessions still use the exercise
        findEditableById(id, user).setEnabled(false);
    }

    private ExerciseEntity findEntityById(Integer id, UserEntity user) {
        return exerciseRepository.findVisibleById(id, userId(user))
                .orElseThrow(() -> new ExerciseNotFoundException(id));
    }

    //- The catalog (no owner) can only be changed by an admin
    private ExerciseEntity findEditableById(Integer id, UserEntity user) {
        ExerciseEntity exercise = findEntityById(id, user);
        boolean isAdmin = user.getRole().getName().equals("ADMIN");

        if (exercise.getUser() == null && !isAdmin) {
            throw new ExerciseNotFoundException(id);
        }
        return exercise;
    }

    //- null when nobody is logged in: only the catalog is visible
    private Integer userId(UserEntity user) {
        return user == null ? null : user.getId();
    }
}
