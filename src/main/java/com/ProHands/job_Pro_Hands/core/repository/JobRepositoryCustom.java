package com.ProHands.job_Pro_Hands.core.repository;

import com.ProHands.job_Pro_Hands.core.entity.Job;
import com.ProHands.job_Pro_Hands.core.dto.JobSearchFilterDTO;
import java.util.List;

public interface JobRepositoryCustom {
    List<Job> searchJobsDynamically(JobSearchFilterDTO filters);
}