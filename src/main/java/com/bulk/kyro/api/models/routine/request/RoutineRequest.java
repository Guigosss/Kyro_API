package com.bulk.kyro.api.models.routine.request;

import com.bulk.kyro.dl.entities.ExerciseEntity;
import com.bulk.kyro.dl.entities.RoutineEntity;
import com.bulk.kyro.dl.entities.UserEntity;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotEmpty;
import jakarta.validation.constraints.NotNull;

import java.util.List;

public record RoutineRequest(
        @NotBlank String name,
        @NotEmpty List<@NotNull Integer> exerciseIds
) {
    public RoutineEntity toEntity(List<ExerciseEntity> exercises, UserEntity user){
        RoutineEntity routine = new RoutineEntity(name, user);
        routine.setExercises(exercises);
        return routine;
    }
}
