package com.bulk.kyro.dal.repositories;

import com.bulk.kyro.dl.entities.ExerciseEntity;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface ExerciseRepository extends JpaRepository<ExerciseEntity, Integer> {

    @Query("SELECT e FROM ExerciseEntity e WHERE e.enabled = true AND (e.user IS NULL OR e.user.id = :userId)")
    Page<ExerciseEntity> findVisible(Integer userId, Pageable pageable);

    //- Disabled exercises included: an old session that uses one can still be edited
    @Query("SELECT e FROM ExerciseEntity e WHERE e.id = :id AND (e.user IS NULL OR e.user.id = :userId)")
    Optional<ExerciseEntity> findVisibleById(Integer id, Integer userId);
}
