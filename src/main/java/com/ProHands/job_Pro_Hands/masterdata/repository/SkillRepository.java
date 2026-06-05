package com.ProHands.job_Pro_Hands.masterdata.repository;

import com.ProHands.job_Pro_Hands.masterdata.entity.Skill;
import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface SkillRepository extends JpaRepository<Skill, Long> {
    boolean existsByName(String skillName);
    @EntityGraph(attributePaths = {"specializations"})
    List<Skill> findAll();
}