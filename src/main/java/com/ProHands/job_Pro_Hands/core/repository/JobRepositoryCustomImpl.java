package com.ProHands.job_Pro_Hands.core.repository;

import com.ProHands.job_Pro_Hands.core.dto.JobSearchFilterDTO;
import com.ProHands.job_Pro_Hands.core.entity.Job;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.TypedQuery;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class JobRepositoryCustomImpl implements JobRepositoryCustom {

    @PersistenceContext
    private EntityManager entityManager;

    @Override
    public List<Job> searchJobsDynamically(JobSearchFilterDTO filters) {
        StringBuilder hql = new StringBuilder("SELECT DISTINCT j FROM Job j ");
        Map<String, Object> parameters = new HashMap<>();

        // ==========================================
        // 1. DYNAMIC JOINS (Must happen before WHERE)
        // ==========================================

        // Many-to-Many Joins
        if (filters.getMandatorySkillIds() != null && !filters.getMandatorySkillIds().isEmpty()) {
            hql.append("JOIN j.mandatorySkills ms ");
        }
        if (filters.getPreferredSkillIds() != null && !filters.getPreferredSkillIds().isEmpty()) {
            hql.append("JOIN j.preferredSkills ps ");
        }
        if (filters.getLanguageIds() != null && !filters.getLanguageIds().isEmpty()) {
            hql.append("JOIN j.languages l ");
        }

        // 1-to-1 Nested Joins (Trigger join if ANY field in that table is filtered)
        if (filters.getFoodProvided() != null || filters.getAccommodationProvided() != null) {
            hql.append("JOIN j.benefits b ");
        }

        // Add future nested joins here! Example:
        // if (filters.getToolsProvided() != null) {
        //     hql.append("JOIN j.siteDetails sd ");
        // }

        // ==========================================
        // 2. WHERE CLAUSE & CONDITIONS
        // ==========================================
        hql.append("WHERE j.deletedAt IS NULL "); // This MUST be the first condition

        // --- Spatial Coordinates ---
        if (filters.getLatitude() != null && filters.getLongitude() != null && filters.getRadiusInKm() != null) {
            hql.append("AND distance(j.location, :searchPoint) <= :radiusMeter ");
            parameters.put("radiusMeter", filters.getRadiusInKm() * 1000);

            org.locationtech.jts.geom.GeometryFactory gf = new org.locationtech.jts.geom.GeometryFactory();
            org.locationtech.jts.geom.Point point = gf.createPoint(
                    new org.locationtech.jts.geom.Coordinate(filters.getLongitude(), filters.getLatitude())
            );
            parameters.put("searchPoint", point);
        }

        // --- Standard Job Columns ---
        if (filters.getProviderId() != null) {
            hql.append("AND j.providerId = :providerId ");
            parameters.put("providerId", filters.getProviderId());
        }

        // Example of adding standard columns! Just add these to your DTO to use them:
        // if (filters.getCategory() != null) {
        //     hql.append("AND j.category = :category ");
        //     parameters.put("category", filters.getCategory());
        // }
        // if (filters.getMinSalary() != null) {
        //     hql.append("AND j.minSalary >= :minSal ");
        //     parameters.put("minSal", filters.getMinSalary());
        // }

        // --- Many-to-Many Master Data ---
        if (filters.getMandatorySkillIds() != null && !filters.getMandatorySkillIds().isEmpty()) {
            hql.append("AND ms.id IN (:mSkills) ");
            parameters.put("mSkills", filters.getMandatorySkillIds());
        }
        if (filters.getLanguageIds() != null && !filters.getLanguageIds().isEmpty()) {
            hql.append("AND l.id IN (:langs) ");
            parameters.put("langs", filters.getLanguageIds());
        }

        // --- Nested 1-to-1 Columns (Benefits, Site Details, etc.) ---
        if (filters.getFoodProvided() != null) {
            hql.append("AND b.foodProvided = :food ");
            parameters.put("food", filters.getFoodProvided());
        }

        if (filters.getAccommodationProvided() != null) {
            hql.append("AND b.accommodationProvided = :acc ");
            parameters.put("acc", filters.getAccommodationProvided());
        }

        // ==========================================
        // 3. COMPILE AND EXECUTE
        // ==========================================
        TypedQuery<Job> query = entityManager.createQuery(hql.toString(), Job.class);
        for (Map.Entry<String, Object> param : parameters.entrySet()) {
            query.setParameter(param.getKey(), param.getValue());
        }

        return query.getResultList();
    }
}