package com.bulk.kyro.api.models.exercise.responses;

import com.bulk.kyro.dl.entities.ExerciseEntity;
import com.bulk.kyro.dl.entities.MuscleGroupEntity;
import com.bulk.kyro.dl.enums.Measure;

import java.util.List;

public record ExerciseResponse(
        Integer id,
        String name,
        List<String> muscleGroups,
        boolean personal,
        Measure measure
) {
    public static ExerciseResponse fromEntity(ExerciseEntity exercise) {
        return new ExerciseResponse(
                exercise.getId(),
                exercise.getName(),
                exercise.getMuscleGroups().stream()
                        .map(MuscleGroupEntity::getName)
                        .sorted()
                        .toList(),
                exercise.getUser() != null,
                exercise.getMeasure()
        );
    }
}
