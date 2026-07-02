package com.job.service;

import java.util.List;

import com.job.dao.JobRolesDAO;
import com.job.model.JobRoles;

public class JobRolesService {

    private JobRolesDAO jobRolesDAO;

    public JobRolesService() {
        jobRolesDAO = new JobRolesDAO();
    }

    // Add Job Role
    public boolean addJobRole(JobRoles jobRole) {
        return jobRolesDAO.addJobRoles(jobRole);
    }

    // Get All Job Roles
    public List<JobRoles> getAllJobRoles() {
        return jobRolesDAO.getAllJobRoles();
    }

    // Get Job Role By ID
    public JobRoles getJobRoleById(int id) {
        return jobRolesDAO.getJobRoleByID(id);
    }

    // Update Job Role
    public boolean updateJobRole(JobRoles jobRole) {
        return jobRolesDAO.updateJobRole(jobRole);
    }

    // Delete Job Role
    public boolean deleteJobRole(int id) {
        return jobRolesDAO.deleteJobRole(id);
    }
}