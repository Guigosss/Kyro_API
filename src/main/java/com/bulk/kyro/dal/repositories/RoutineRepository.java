package com.bulk.kyro.dal.repositories;

import com.bulk.kyro.dl.entities.RoutineEntity;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface RoutineRepository extends JpaRepository<RoutineEntity, Integer> {

    Page<RoutineEntity> findByUserId(Integer userId, Pageable pageable);

    Optional<RoutineEntity> findByIdAndUserId(Integer id, Integer userId);
}
