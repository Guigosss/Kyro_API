package com.bulk.kyro.api.models.workoutset.requests;

import com.bulk.kyro.api.validators.MinMaxWeight;
import com.bulk.kyro.dl.entities.ExerciseEntity;
import com.bulk.kyro.dl.entities.WorkoutSessionEntity;
import com.bulk.kyro.dl.entities.WorkoutSetEntity;
import jakarta.validation.constraints.Positive;
import jakarta.validation.constraints.PositiveOrZero;

public record WorkoutSetRequest(
        Integer id,
        @PositiveOrZero @MinMaxWeight() Double weight,
        @Positive Integer reps,
        @Positive Integer durationSeconds
) {
    public WorkoutSetEntity toEntity(Integer orderIndex,
                                     WorkoutSessionEntity session,
                                     ExerciseEntity exercise) {
        WorkoutSetEntity set = new WorkoutSetEntity(weight, reps, orderIndex, session, exercise);
        set.setDurationSeconds(durationSeconds);
        return set;
    }
}
