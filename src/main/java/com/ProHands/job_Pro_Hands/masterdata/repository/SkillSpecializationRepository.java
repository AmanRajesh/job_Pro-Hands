package com.ProHands.job_Pro_Hands.masterdata.repository;

import com.ProHands.job_Pro_Hands.masterdata.entity.SkillSpecialization;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface SkillSpecializationRepository extends JpaRepository<SkillSpecialization, Long> {

    // Custom method to fetch specializations if you only have the parent skill ID
    List<SkillSpecialization> findBySkill_Id(Long skillId);
}