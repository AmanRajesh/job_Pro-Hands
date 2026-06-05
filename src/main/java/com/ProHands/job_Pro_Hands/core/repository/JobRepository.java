package com.ProHands.job_Pro_Hands.core.repository;

import com.ProHands.job_Pro_Hands.core.entity.Job;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import java.util.UUID;

@Repository
public interface JobRepository extends JpaRepository<Job, UUID> ,JobRepositoryCustom{

    @Query(value = """
        SELECT * FROM jobs j 
        WHERE j.status = 'ACTIVE' 
        AND ST_DWithin(
            j.location, 
            ST_SetSRID(ST_MakePoint(:lng, :lat), 4326)::geography, 
            :radius * 1000
        )
        """,
            countQuery = """
        SELECT count(*) FROM jobs j 
        WHERE j.status = 'ACTIVE' 
        AND ST_DWithin(
            j.location, 
            ST_SetSRID(ST_MakePoint(:lng, :lat), 4326)::geography, 
            :radius * 1000
        )
        """,
            nativeQuery = true)
    Page<Job> findJobsNearby(
            @Param("lat") Double lat,
            @Param("lng") Double lng,
            @Param("radius") Double radiusInKm,
            Pageable pageable
    );
}