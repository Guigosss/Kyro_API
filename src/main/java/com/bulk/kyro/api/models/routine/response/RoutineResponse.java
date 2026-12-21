package com.bulk.kyro.api.models.routine.response;

import com.bulk.kyro.api.models.exercise.responses.ExerciseResponse;
import com.bulk.kyro.dl.entities.ExerciseEntity;
import com.bulk.kyro.dl.entities.RoutineEntity;

import java.util.List;

public record RoutineResponse(
        Integer id,
        String name,
        List<ExerciseResponse> exercises
) {
    public static RoutineResponse fromEntity(RoutineEntity routine) {
        return new RoutineResponse(
                routine.getId(),
                routine.getName(),
                routine.getExercises().stream()
                        .filter(ExerciseEntity::isEnabled)
                        .map(ExerciseResponse::fromEntity)
                        .toList()
        );
    }
}
