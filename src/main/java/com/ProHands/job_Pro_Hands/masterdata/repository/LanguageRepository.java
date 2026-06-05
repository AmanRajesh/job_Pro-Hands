package com.ProHands.job_Pro_Hands.masterdata.repository;

import com.ProHands.job_Pro_Hands.masterdata.entity.Language;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface LanguageRepository extends JpaRepository<Language, Long> {
    boolean existsByName(String name);
}