package com.bulk.kyro.bll.exceptions.routine;

import com.bulk.kyro.bll.exceptions.KyroException;
import com.bulk.kyro.dl.enums.Section;
import org.springframework.http.HttpStatus;

public abstract class RoutineException extends KyroException {

    public RoutineException(HttpStatus status, Object body) {
        super(status, body, Section.ROUTINE.name());
    }

    @Override
    public String toString() { return getBody().toString(); }
}
