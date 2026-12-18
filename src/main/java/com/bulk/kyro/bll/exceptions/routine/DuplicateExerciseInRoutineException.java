package com.bulk.kyro.bll.exceptions.routine;

import org.springframework.http.HttpStatus;

import java.util.HashMap;
import java.util.Map;

public class DuplicateExerciseInRoutineException extends RoutineException {

    public DuplicateExerciseInRoutineException(Integer exerciseId) {
        super(HttpStatus.CONFLICT, new HashMap<String, String>(
                Map.of("exercises", "Exercise with id " + exerciseId + " appears more than once in the routine.")
        ));
    }

    public DuplicateExerciseInRoutineException(Map<String, String> body) {
        super(HttpStatus.CONFLICT, body);
    }
}
