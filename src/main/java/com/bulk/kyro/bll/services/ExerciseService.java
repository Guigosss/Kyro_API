package com.bulk.kyro.bll.services;

import com.bulk.kyro.api.models.exercise.requests.ExerciseRequest;
import com.bulk.kyro.api.models.exercise.responses.ExerciseResponse;
import com.bulk.kyro.dl.entities.UserEntity;
import org.springframework.data.domain.Page;

import org.springframework.data.domain.Pageable;

public interface ExerciseService {

    Page<ExerciseResponse> find(UserEntity user, Pageable pageable);
    ExerciseResponse findById(Integer id, UserEntity user);
    ExerciseResponse save(ExerciseRequest exercise, UserEntity user);
    ExerciseResponse update(Integer id, ExerciseRequest exerciseRequest, UserEntity user);
    void delete(Integer id, UserEntity user);
}
