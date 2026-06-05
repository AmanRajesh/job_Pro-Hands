-- V5__add_job_specializations.sql

-- 1. Table for Mandatory Specializations
CREATE TABLE job_mandatory_specializations (
                                               job_id UUID NOT NULL REFERENCES jobs(job_id) ON DELETE CASCADE,
                                               specialization_id BIGINT NOT NULL REFERENCES skill_specializations(specialization_id) ON DELETE CASCADE,
                                               PRIMARY KEY (job_id, specialization_id)
);

-- 2. Table for Preferred Specializations
CREATE TABLE job_preferred_specializations (
                                               job_id UUID NOT NULL REFERENCES jobs(job_id) ON DELETE CASCADE,
                                               specialization_id BIGINT NOT NULL REFERENCES skill_specializations(specialization_id) ON DELETE CASCADE,
                                               PRIMARY KEY (job_id, specialization_id)
);