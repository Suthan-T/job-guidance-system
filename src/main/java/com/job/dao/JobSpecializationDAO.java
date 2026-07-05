package com.job.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.job.model.JobSpecialization;
import com.job.util.DBConnection;

public class JobSpecializationDAO{

    //To add/insert job Specifications
    public boolean addJobSpecialization(JobSpecialization jobspecial){

        String sql="INSERT INTO job_specifications(job_id,experience_level,responsibilities,salary_range) VALUES(?,?,?,?)";

        try (
            Connection con=DBConnection.getConnection();
            PreparedStatement ps=con.prepareStatement(sql)){

            ps.setInt(1,jobspecial.getJid());
            ps.setString(2, jobspecial.getExperience());
            ps.setString(3, jobspecial.getResponsibilities());
            ps.setString(4, jobspecial.getSalary());

            int row=ps.executeUpdate();
            return row>0;
            //System.out.print("Job Specifications Added");
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    //To read all Job Specifications
     public List<JobSpecialization> getAllJobSpecializations(){
        String sql="SELECT\r\n"
        		+ "js.id,\r\n"
        		+ "js.job_id,\r\n"
        		+ "jr.title AS job_title,\r\n"
        		+ "js.experience_level,\r\n"
        		+ "js.responsibilities,\r\n"
        		+ "js.salary_range\r\n"
        		+ "FROM job_specifications js\r\n"
        		+ "INNER JOIN job_roles jr\r\n"
        		+ "ON js.job_id = jr.id\r\n"
        		+ "ORDER BY js.id DESC;";

        try (
            Connection con=DBConnection.getConnection();
            PreparedStatement ps=con.prepareStatement(sql);
            ResultSet rs=ps.executeQuery()){
            //System.out.println("|ID|JOB_ID|Experience_Level|Responsibilities|Salary_Range|");
            //System.out.println("-------------------------------------------------------");
        	List<JobSpecialization> jobspecializationList=new ArrayList<>();
            while(rs.next()){
            	JobSpecialization jobspecial=new JobSpecialization();
            	
                jobspecial.setId(rs.getInt("id"));
                jobspecial.setJid(rs.getInt("job_id"));
                jobspecial.setExperience(rs.getString("experience_level"));
                jobspecial.setResponsibilities(rs.getString("responsibilities"));
                jobspecial.setSalary(rs.getString("salary_range"));
                
                jobspecializationList.add(jobspecial);
                jobspecial.setJobTitle(rs.getString("job_title"));
               // System.out.println("|"+id+"|"+j_id+"|"+exp+"|"+resp+"|"+sala+"|");
            }
            return jobspecializationList;
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        return new ArrayList<>();
    }

    //To read job specification by ID
    public JobSpecialization getJobSpecializationById(int id){
        String sql="SELECT js.id, js.job_id, jr.title AS job_title, js.experience_level, js.responsibilities,js.salary_range FROM job_specifications js INNER JOIN job_roles jr ON js.job_id =jr.id WHERE js.id=?";
//        		+ "js.id,\r\n"
//        		+ "js.job_id,\r\n"
//        		+ "jr.title AS job_title,\r\n"
//        		+ "js.experience_level,\r\n"
//        		+ "js.responsibilities,\r\n"
//        		+ "js.salary_range\r\n"
//        		+ "FROM job_specifications js\r\n"
//        		+ "INNER JOIN job_roles jr\r\n"
//        		+ "ON js.job_id = jr.id\r\n"
//        		+ "WHERE js.id = ?";

        try(Connection con=DBConnection.getConnection();
            PreparedStatement ps=con.prepareStatement(sql)){
               ps.setInt(1,id);
               try(ResultSet rs=ps.executeQuery()){
                    if(rs.next()){
                    	JobSpecialization jobspecial=new JobSpecialization();
                    	 jobspecial.setId(rs.getInt("id"));
                         jobspecial.setJid(rs.getInt("job_id"));
                         jobspecial.setExperience(rs.getString("experience_level"));
                         jobspecial.setResponsibilities(rs.getString("responsibilities"));
                         jobspecial.setSalary(rs.getString("salary_range"));
                         jobspecial.setJobTitle(rs.getString("job_title"));
                       // System.out.println("Record Found!");
                       // System.out.println("|"+id+"|"+j_id+"|"+exp+"|"+resp+"|"+sala+"|");
                         return jobspecial;
                    }
               }
               catch(SQLException e) {
            	   e.printStackTrace();
               }
            }
            catch(Exception e){
                e.printStackTrace();
            }
        return null;
    }

    //To update job specificaion description
    public boolean updateJobSpecialization(JobSpecialization jobspecial){

        String sql =
            "UPDATE job_specifications SET job_id=?, experience_level=?, responsibilities=?, salary_range=? WHERE id=?";

        try(
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)){

            ps.setInt(1, jobspecial.getJid());
            ps.setString(2, jobspecial.getExperience());
            ps.setString(3, jobspecial.getResponsibilities());
            ps.setString(4, jobspecial.getSalary());
            ps.setInt(5, jobspecial.getId());

            int rows = ps.executeUpdate();

            return rows > 0;

        }catch(Exception e){
            e.printStackTrace();
        }

        return false;
    }

    //To delete job specification by their ID
    public boolean deleteJobSpecialization(int id){
        String sql="DELETE FROM job_specifications WHERE id=?";
        try (
            Connection con=DBConnection.getConnection();
            PreparedStatement ps=con.prepareStatement(sql)){

            ps.setInt(1, id);
            int affected=ps.executeUpdate();
            return affected>0;

        } catch (Exception e) {
            e.printStackTrace();
        }
		return false;
    }
}
