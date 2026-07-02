package com.job.service;

import java.util.List;

import com.job.dao.JobSpecializationDAO;
import com.job.model.JobSpecialization;

public class JobSpecializationService {

    private JobSpecializationDAO jobSpecializationDAO;

    public JobSpecializationService() {
        jobSpecializationDAO = new JobSpecializationDAO();
    }

    // Add Job Specialization
    public boolean addJobSpecialization(JobSpecialization jobSpecialization) {
        return jobSpecializationDAO.addJobSpecialization(jobSpecialization);
    }

    // Get All Job Specializations
    public List<JobSpecialization> getAllJobSpecializations() {
        return jobSpecializationDAO.getAllJobSpecializations();
    }

    // Get Job Specialization By ID
    public JobSpecialization getJobSpecializationById(int id) {
        return jobSpecializationDAO.getJobSpecializationById(id);
    }

    // Update Job Specialization
    public boolean updateJobSpecialization(JobSpecialization jobSpecialization) {
        return jobSpecializationDAO.updateJobSpecialization(jobSpecialization);
    }

    // Delete Job Specialization
    public boolean deleteJobSpecialization(int id) {
        return jobSpecializationDAO.deleteJobSpecialization(id);
    }

}