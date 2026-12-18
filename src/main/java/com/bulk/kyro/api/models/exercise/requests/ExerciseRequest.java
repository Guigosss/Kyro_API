package com.bulk.kyro.api.models.exercise.requests;

import com.bulk.kyro.dl.entities.ExerciseEntity;
import com.bulk.kyro.dl.entities.MuscleGroupEntity;
import com.bulk.kyro.dl.entities.UserEntity;
import com.bulk.kyro.dl.enums.Measure;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;

import java.util.Set;

public record ExerciseRequest(
        @NotBlank String name,
        @NotNull Set<Integer> muscleGroupIds,
        @NotNull Measure measure
) {
    public ExerciseEntity toEntity(Set<MuscleGroupEntity> muscleGroups, UserEntity user){
        ExerciseEntity exercise = new ExerciseEntity(name);
        exercise.setMuscleGroups(muscleGroups);
        exercise.setUser(user);
        exercise.setMeasure(measure);
        return exercise;
    }
}
