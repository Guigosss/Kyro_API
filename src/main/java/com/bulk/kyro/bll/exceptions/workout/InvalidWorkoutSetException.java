package com.bulk.kyro.bll.exceptions.workout;

import org.springframework.http.HttpStatus;

import java.util.Map;

public class InvalidWorkoutSetException extends WorkoutException {

    public InvalidWorkoutSetException(String message) {
        super(HttpStatus.BAD_REQUEST, Map.of("sets", message));
    }
}
