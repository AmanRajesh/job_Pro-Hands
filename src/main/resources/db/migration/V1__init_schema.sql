CREATE EXTENSION IF NOT EXISTS postgis;
CREATE TABLE jobs (
                      job_id UUID PRIMARY KEY,
                      provider_id UUID NOT NULL,
                      provider_type VARCHAR(20) NOT NULL CHECK (provider_type IN ('INDIVIDUAL', 'COMPANY', 'ORGANIZATION')),
                      title VARCHAR(150) NOT NULL,
                      category VARCHAR(100) NOT NULL,
                      sub_category VARCHAR(100),
                      description TEXT NOT NULL,
                      short_description VARCHAR(500),
                      location GEOGRAPHY(Point, 4326) NOT NULL,
                      salary_type VARCHAR(20) NOT NULL CHECK (salary_type IN ('HOURLY', 'DAILY', 'WEEKLY', 'MONTHLY')),
                      min_salary NUMERIC(12,2) NOT NULL,
                      max_salary NUMERIC(12,2),
                      overtime_available BOOLEAN NOT NULL DEFAULT FALSE,
                      overtime_rate NUMERIC(12,2),
                      employment_type VARCHAR(30) NOT NULL CHECK (employment_type IN ('FULL_TIME', 'PART_TIME', 'CONTRACT', 'TEMPORARY', 'FREELANCE', 'APPRENTICESHIP')),
                      openings INTEGER NOT NULL CHECK (openings > 0),
                      experience_required_months INTEGER NOT NULL CHECK (experience_required_months >= 0),
                      shift_type VARCHAR(20) NOT NULL CHECK (shift_type IN ('DAY', 'NIGHT', 'ROTATIONAL', 'FLEXIBLE')),
                      application_deadline DATE NOT NULL,
                      status VARCHAR(20) NOT NULL CHECK (status IN ('DRAFT', 'ACTIVE', 'PAUSED', 'FILLED', 'CLOSED', 'EXPIRED')),
                      expires_at TIMESTAMPTZ,
                      version BIGINT NOT NULL DEFAULT 0,
                      created_at TIMESTAMPTZ NOT NULL,
                      updated_at TIMESTAMPTZ NOT NULL,
                      created_by UUID,
                      updated_by UUID
);

CREATE TABLE skills (
                        skill_id BIGSERIAL PRIMARY KEY,
                        skill_name VARCHAR(100) NOT NULL UNIQUE,
                        created_at TIMESTAMPTZ NOT NULL
);
CREATE UNIQUE INDEX uq_skills_name_lower ON skills(LOWER(skill_name));

CREATE TABLE languages (
                           language_id BIGSERIAL PRIMARY KEY,
                           language_name VARCHAR(50) NOT NULL UNIQUE
);
CREATE UNIQUE INDEX uq_languages_name_lower ON languages(LOWER(language_name));

CREATE TABLE job_skills (
                            id BIGSERIAL PRIMARY KEY,
                            job_id UUID NOT NULL REFERENCES jobs(job_id) ON DELETE CASCADE,
                            skill_id BIGINT NOT NULL REFERENCES skills(skill_id),
                            mandatory BOOLEAN NOT NULL DEFAULT TRUE,
                            created_at TIMESTAMPTZ NOT NULL,
                            updated_at TIMESTAMPTZ NOT NULL,
                            UNIQUE(job_id, skill_id)
);

CREATE TABLE job_preferred_skills (
                                      id BIGSERIAL PRIMARY KEY,
                                      job_id UUID NOT NULL REFERENCES jobs(job_id) ON DELETE CASCADE,
                                      skill_id BIGINT NOT NULL REFERENCES skills(skill_id),
                                      created_at TIMESTAMPTZ NOT NULL,
                                      updated_at TIMESTAMPTZ NOT NULL,
                                      UNIQUE(job_id, skill_id)
);

CREATE TABLE job_languages (
                               job_id UUID NOT NULL REFERENCES jobs(job_id) ON DELETE CASCADE,
                               language_id BIGINT NOT NULL REFERENCES languages(language_id),
                               created_at TIMESTAMPTZ NOT NULL,
                               updated_at TIMESTAMPTZ NOT NULL,
                               PRIMARY KEY(job_id, language_id)
);

CREATE TABLE job_requirements (
                                  job_id UUID PRIMARY KEY REFERENCES jobs(job_id) ON DELETE CASCADE,
                                  min_age INTEGER,
                                  max_age INTEGER,
                                  education_required VARCHAR(100),
                                  gender_preference VARCHAR(20) CHECK (gender_preference IN ('MALE', 'FEMALE', 'ANY')),
                                  physically_fit_required BOOLEAN NOT NULL DEFAULT FALSE,
                                  created_at TIMESTAMPTZ NOT NULL,
                                  updated_at TIMESTAMPTZ NOT NULL
);

CREATE TABLE job_work_details (
                                  job_id UUID PRIMARY KEY REFERENCES jobs(job_id) ON DELETE CASCADE,
                                  working_hours_per_day INTEGER,
                                  weekly_offs INTEGER,
                                  immediate_joining BOOLEAN NOT NULL DEFAULT FALSE,
                                  joining_date DATE,
                                  created_at TIMESTAMPTZ NOT NULL,
                                  updated_at TIMESTAMPTZ NOT NULL
);

CREATE TABLE job_benefits (
                              job_id UUID PRIMARY KEY REFERENCES jobs(job_id) ON DELETE CASCADE,
                              accommodation_provided BOOLEAN NOT NULL DEFAULT FALSE,
                              food_provided BOOLEAN NOT NULL DEFAULT FALSE,
                              transport_provided BOOLEAN NOT NULL DEFAULT FALSE,
                              uniform_provided BOOLEAN NOT NULL DEFAULT FALSE,
                              insurance_provided BOOLEAN NOT NULL DEFAULT FALSE,
                              pf_provided BOOLEAN NOT NULL DEFAULT FALSE,
                              esi_provided BOOLEAN NOT NULL DEFAULT FALSE,
                              created_at TIMESTAMPTZ NOT NULL,
                              updated_at TIMESTAMPTZ NOT NULL
);

CREATE TABLE job_site_details (
                                  job_id UUID PRIMARY KEY REFERENCES jobs(job_id) ON DELETE CASCADE,
                                  tools_provided BOOLEAN NOT NULL DEFAULT FALSE,
                                  own_tools_required BOOLEAN NOT NULL DEFAULT FALSE,
                                  field_work BOOLEAN NOT NULL DEFAULT FALSE,
                                  site_work BOOLEAN NOT NULL DEFAULT FALSE,
                                  heavy_lifting_required BOOLEAN NOT NULL DEFAULT FALSE,
                                  travel_required BOOLEAN NOT NULL DEFAULT FALSE,
                                  safety_equipment_provided BOOLEAN NOT NULL DEFAULT FALSE,
                                  created_at TIMESTAMPTZ NOT NULL,
                                  updated_at TIMESTAMPTZ NOT NULL
);

-- Core Indexes
CREATE INDEX idx_jobs_provider ON jobs(provider_id);
CREATE INDEX idx_jobs_category ON jobs(category);
CREATE INDEX idx_jobs_sub_category ON jobs(sub_category);
CREATE INDEX idx_jobs_status ON jobs(status);
CREATE INDEX idx_jobs_employment_type ON jobs(employment_type);
CREATE INDEX idx_jobs_salary ON jobs(min_salary,max_salary);
CREATE INDEX idx_jobs_experience ON jobs(experience_required_months);
CREATE INDEX idx_jobs_deadline ON jobs(application_deadline);
CREATE INDEX idx_job_skills_skill ON job_skills(skill_id);
CREATE INDEX idx_job_languages_language ON job_languages(language_id);
CREATE INDEX idx_jobs_location ON jobs USING GIST (location);