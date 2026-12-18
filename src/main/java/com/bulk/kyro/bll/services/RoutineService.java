package com.bulk.kyro.bll.services;

import com.bulk.kyro.api.models.routine.request.RoutineRequest;
import com.bulk.kyro.api.models.routine.response.RoutineResponse;
import com.bulk.kyro.dl.entities.UserEntity;
import org.springframework.data.domain.Page;

import org.springframework.data.domain.Pageable;

public interface RoutineService {

    Page<RoutineResponse> findAll(UserEntity user, Pageable pageable);
    RoutineResponse findById(Integer id, UserEntity user);
    RoutineResponse save(RoutineRequest request, UserEntity user);
    RoutineResponse update (Integer id, RoutineRequest routineRequest, UserEntity user);
    void delete(Integer id, UserEntity user);
}
