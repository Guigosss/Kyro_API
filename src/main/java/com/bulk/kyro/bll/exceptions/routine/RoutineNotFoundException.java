package com.bulk.kyro.bll.exceptions.routine;

import org.springframework.http.HttpStatus;

import java.util.HashMap;
import java.util.Map;

public class RoutineNotFoundException extends RoutineException {

    public RoutineNotFoundException(Integer id) {
        super(HttpStatus.NOT_FOUND, new HashMap<String, String>(
                Map.of("id", "Routine with id " + id + " does not exist.")
        ));
    }

    public RoutineNotFoundException(Map<String, String> body) {
        super(HttpStatus.NOT_FOUND, body);
    }
}
