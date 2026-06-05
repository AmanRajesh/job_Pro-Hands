package com.ProHands.job_Pro_Hands.core.service;

import com.ProHands.job_Pro_Hands.common.JobStatus;
import com.ProHands.job_Pro_Hands.core.dto.JobCreationRequestDTO;
import com.ProHands.job_Pro_Hands.core.dto.JobResponseDTO;
import com.ProHands.job_Pro_Hands.core.entity.*;
import com.ProHands.job_Pro_Hands.core.repository.JobRepository;
import com.ProHands.job_Pro_Hands.masterdata.entity.SkillSpecialization;
import com.ProHands.job_Pro_Hands.masterdata.repository.SkillSpecializationRepository;
import com.ProHands.job_Pro_Hands.masterdata.repository.SkillRepository;
import com.ProHands.job_Pro_Hands.masterdata.repository.LanguageRepository;
import com.ProHands.job_Pro_Hands.core.dto.JobSearchFilterDTO;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import org.locationtech.jts.geom.Coordinate;
import org.locationtech.jts.geom.GeometryFactory;
import org.locationtech.jts.geom.Point;
import org.locationtech.jts.geom.PrecisionModel;

import java.time.OffsetDateTime;
import java.util.HashSet;
import java.util.List;
import java.util.UUID;

@Service
@RequiredArgsConstructor
public class JobService {

    private final JobRepository jobRepository;
    private final SkillSpecializationRepository specializationRepository;
    private final SkillRepository skillRepository;
    private final LanguageRepository languageRepository;

    @Transactional
    public UUID createJob(JobCreationRequestDTO dto) {
        OffsetDateTime now = OffsetDateTime.now();
        UUID generatedJobId = UUID.randomUUID();

        Job job = new Job();
        job.setJobId(generatedJobId);
        job.setProviderId(dto.getProviderId());
        job.setProviderType(dto.getProviderType());
        job.setTitle(dto.getTitle());
        job.setCategory(dto.getCategory());
        job.setSubCategory(dto.getSubCategory());
        job.setDescription(dto.getDescription());
        job.setShortDescription(dto.getShortDescription());

        // Coordinates mapping via PostGIS Point
        GeometryFactory geometryFactory = new GeometryFactory(new PrecisionModel(), 4326);
        Point geometryPoint = geometryFactory.createPoint(
                new Coordinate(dto.getLongitude(), dto.getLatitude())
        );
        job.setLocation(geometryPoint);

        job.setSalaryType(dto.getSalaryType());
        job.setMinSalary(dto.getMinSalary());
        job.setMaxSalary(dto.getMaxSalary());
        job.setOvertimeAvailable(dto.getOvertimeAvailable());
        job.setOvertimeRate(dto.getOvertimeRate());
        job.setEmploymentType(dto.getEmploymentType());
        job.setOpenings(dto.getOpenings());
        job.setExperienceRequiredMonths(dto.getExperienceRequiredMonths());
        job.setShiftType(dto.getShiftType());
        job.setApplicationDeadline(dto.getApplicationDeadline());

        job.setStatus(JobStatus.ACTIVE);
        job.setCreatedAt(now);
        job.setUpdatedAt(now);
        job.setCreatedBy(dto.getCreatedBy());

        JobRequirements req = new JobRequirements();
        req.setMinAge(dto.getRequirements().getMinAge());
        req.setMaxAge(dto.getRequirements().getMaxAge());
        req.setEducationRequired(dto.getRequirements().getEducationRequired());
        req.setGenderPreference(dto.getRequirements().getGenderPreference());
        req.setPhysicallyFitRequired(dto.getRequirements().getPhysicallyFitRequired());
        req.setCreatedAt(now);
        req.setUpdatedAt(now);
        job.setRequirements(req);

        JobWorkDetails wd = new JobWorkDetails();
        wd.setWorkingHoursPerDay(dto.getWorkDetails().getWorkingHoursPerDay());
        wd.setWeeklyOffs(dto.getWorkDetails().getWeeklyOffs());
        wd.setImmediateJoining(dto.getWorkDetails().getImmediateJoining());
        wd.setJoiningDate(dto.getWorkDetails().getJoiningDate());
        wd.setCreatedAt(now);
        wd.setUpdatedAt(now);
        job.setWorkDetails(wd);

        JobBenefits ben = new JobBenefits();
        ben.setAccommodationProvided(dto.getBenefits().getAccommodationProvided());
        ben.setFoodProvided(dto.getBenefits().getFoodProvided());
        ben.setTransportProvided(dto.getBenefits().getTransportProvided());
        ben.setUniformProvided(dto.getBenefits().getUniformProvided());
        ben.setInsuranceProvided(dto.getBenefits().getInsuranceProvided());
        ben.setPfProvided(dto.getBenefits().getPfProvided());
        ben.setEsiProvided(dto.getBenefits().getEsiProvided());
        ben.setCreatedAt(now);
        ben.setUpdatedAt(now);
        job.setBenefits(ben);

        JobSiteDetails sd = new JobSiteDetails();
        sd.setToolsProvided(dto.getSiteDetails().getToolsProvided());
        sd.setOwnToolsRequired(dto.getSiteDetails().getOwnToolsRequired());
        sd.setFieldWork(dto.getSiteDetails().getFieldWork());
        sd.setSiteWork(dto.getSiteDetails().getSiteWork());
        sd.setHeavyLiftingRequired(dto.getSiteDetails().getHeavyLiftingRequired());
        sd.setTravelRequired(dto.getSiteDetails().getTravelRequired());
        sd.setSafetyEquipmentProvided(dto.getSiteDetails().getSafetyEquipmentProvided());
        sd.setCreatedAt(now);
        sd.setUpdatedAt(now);
        job.setSiteDetails(sd);

        // FIX 1: Changed requestDTO to dto
        if (dto.getMandatorySpecializationIds() != null && !dto.getMandatorySpecializationIds().isEmpty()) {
            List<SkillSpecialization> mandatorySpecs = specializationRepository.findAllById(dto.getMandatorySpecializationIds());
            job.setMandatorySpecializations(new HashSet<>(mandatorySpecs));
        }

        // FIX 2: Changed requestDTO to dto AND added the missing closing brace
        if (dto.getPreferredSpecializationIds() != null && !dto.getPreferredSpecializationIds().isEmpty()) {
            List<SkillSpecialization> preferredSpecs = specializationRepository.findAllById(dto.getPreferredSpecializationIds());
            job.setPreferredSpecializations(new HashSet<>(preferredSpecs));
        } // <--- This brace was missing!

        // 3. Map Languages
        if (dto.getLanguageIds() != null && !dto.getLanguageIds().isEmpty()) {
            job.setLanguages(new HashSet<>(languageRepository.findAllById(dto.getLanguageIds())));
        }

        // Now save the fully populated job object
        Job savedJob = jobRepository.save(job);
        return savedJob.getJobId();
    }

    @Transactional
    public Job updateJob(UUID jobId, JobCreationRequestDTO dto) {
        // 1. Fetch the existing job
        Job job = jobRepository.findById(jobId)
                .orElseThrow(() -> new RuntimeException("Job not found with ID: " + jobId));

        // 2. Update basic fields
        job.setTitle(dto.getTitle());
        job.setDescription(dto.getDescription());
        job.setShortDescription(dto.getShortDescription());
        job.setMinSalary(dto.getMinSalary());
        job.setMaxSalary(dto.getMaxSalary());
        job.setOpenings(dto.getOpenings());
        job.setApplicationDeadline(dto.getApplicationDeadline());

        // 3. Update spatial location
        GeometryFactory geometryFactory = new GeometryFactory();
        Point geometryPoint = geometryFactory.createPoint(
                new Coordinate(dto.getLongitude(), dto.getLatitude())
        );
        job.setLocation(geometryPoint);

        // 4. Update Many-to-Many Master Data Relationships

        // FIX 3: Upgraded update logic to use V2 Specializations instead of V1 Skills
        job.getMandatorySpecializations().clear();
        if (dto.getMandatorySpecializationIds() != null && !dto.getMandatorySpecializationIds().isEmpty()) {
            job.getMandatorySpecializations().addAll(new HashSet<>(specializationRepository.findAllById(dto.getMandatorySpecializationIds())));
        }

        job.getPreferredSpecializations().clear();
        if (dto.getPreferredSpecializationIds() != null && !dto.getPreferredSpecializationIds().isEmpty()) {
            job.getPreferredSpecializations().addAll(new HashSet<>(specializationRepository.findAllById(dto.getPreferredSpecializationIds())));
        }

        // Clear old languages and add new ones
        job.getLanguages().clear();
        if (dto.getLanguageIds() != null && !dto.getLanguageIds().isEmpty()) {
            job.getLanguages().addAll(new HashSet<>(languageRepository.findAllById(dto.getLanguageIds())));
        }

        // 5. Save and return
        return jobRepository.save(job);
    }

    @Transactional(readOnly = true)
    public Page<JobResponseDTO> searchJobsNearby(Double lat, Double lng, Double radiusInKm, int page, int size) {
        Pageable pageable = PageRequest.of(page, size);
        Page<Job> jobsPage = jobRepository.findJobsNearby(lat, lng, radiusInKm, pageable);

        return jobsPage.map(job -> {
            JobResponseDTO dto = new JobResponseDTO();
            dto.setJobId(job.getJobId());
            dto.setTitle(job.getTitle());
            dto.setCategory(job.getCategory());
            dto.setSubCategory(job.getSubCategory());
            dto.setShortDescription(job.getShortDescription());
            dto.setSalaryType(job.getSalaryType());
            dto.setMinSalary(job.getMinSalary());
            dto.setMaxSalary(job.getMaxSalary());
            dto.setEmploymentType(job.getEmploymentType());
            dto.setShiftType(job.getShiftType());
            dto.setOpenings(job.getOpenings());

            // Unpack PostGIS Geography point back to flat values for frontend
            if (job.getLocation() != null) {
                dto.setLatitude(job.getLocation().getY());  // Y coordinate is Latitude
                dto.setLongitude(job.getLocation().getX()); // X coordinate is Longitude
            }

            return dto;
        });
    }

    @Transactional(readOnly = true)
    public List<JobResponseDTO> searchJobs(JobSearchFilterDTO filter) {
        // 1. Get the raw jobs from the dynamic engine
        List<Job> rawJobs = jobRepository.searchJobsDynamically(filter);

        // 2. Map them safely to DTOs so the PostGIS Point is flattened
        return rawJobs.stream().map(job -> {
            JobResponseDTO dto = new JobResponseDTO();
            dto.setJobId(job.getJobId());
            dto.setTitle(job.getTitle());
            dto.setCategory(job.getCategory());
            dto.setSubCategory(job.getSubCategory());
            dto.setShortDescription(job.getShortDescription());
            dto.setSalaryType(job.getSalaryType());
            dto.setMinSalary(job.getMinSalary());
            dto.setMaxSalary(job.getMaxSalary());
            dto.setEmploymentType(job.getEmploymentType());
            dto.setShiftType(job.getShiftType());
            dto.setOpenings(job.getOpenings());

            // Unpack PostGIS Geography point back to plain numbers!
            if (job.getLocation() != null) {
                dto.setLatitude(job.getLocation().getY());  // Y is Lat
                dto.setLongitude(job.getLocation().getX()); // X is Lng
            }

            return dto;
        }).toList();
    }
}