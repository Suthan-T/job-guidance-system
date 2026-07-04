package com.job.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.job.model.JobRoles;
import com.job.util.DBConnection;

public class JobRolesDAO {

    //To Add/Insert Job Roles records
    public boolean addJobRoles(JobRoles jobrole){
        //Companies companies=new Companies();
        String sql="INSERT INTO job_roles(company_id,title,description,industry,location) VALUES(?,?,?,?,?)";

        try (
            Connection con = DBConnection.getConnection();
            PreparedStatement ps=con.prepareStatement(sql)){

            ps.setInt(1,jobrole.getCid());
            ps.setString(2,jobrole.getTitle());
            ps.setString(3,jobrole.getDescription());
            ps.setString(4,jobrole.getIndustry());
            ps.setString(5,jobrole.getLocation());

            int row=ps.executeUpdate();

           return row>0;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;

    }

    //To read all Job Roles Records
    public List<JobRoles> getAllJobRoles(){
        String sql="SELECT\r\n"
        		+ "jr.id,\r\n"
        		+ "jr.company_id,\r\n"
        		+ "c.name AS company_name,\r\n"
        		+ "jr.title,\r\n"
        		+ "jr.description,\r\n"
        		+ "jr.industry,\r\n"
        		+ "jr.location\r\n"
        		+ "FROM job_roles jr\r\n"
        		+ "INNER JOIN companies c\r\n"
        		+ "ON jr.company_id = c.id\r\n"
        		+ "ORDER BY jr.id DESC;";
        try (
            Connection con=DBConnection.getConnection();
            PreparedStatement ps=con.prepareStatement(sql);
            ResultSet rs=ps.executeQuery()){
           // System.out.println("|ID|C_ID|Title|Description|Industry|Location|");
           // System.out.println("-------------------------------------------------------");

            List<JobRoles> jobrolesList= new ArrayList<>(); 
            while(rs.next()){
                JobRoles jobrole = new JobRoles();
                
            	jobrole.setId(rs.getInt("id"));
                jobrole.setCid(rs.getInt("company_id"));
                jobrole.setTitle(rs.getString("title"));
                jobrole.setDescription(rs.getString("description"));
                jobrole.setIndustry(rs.getString("industry"));
                jobrole.setLocation(rs.getString("location"));

                jobrole.setCompanyName(rs.getString("company_name"));
                jobrolesList.add(jobrole);
               // System.out.println("|"+id+"|"+c_id+"|"+title+"|"+desc+"|"+inds+"|"+loc+"|");
            }
            return jobrolesList;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return new ArrayList<>();
    }
    
    //To Read Job Roles By specific ID
    public JobRoles getJobRoleByID(int id){
    	String sql =
    	        "SELECT " +
    	        "jr.id, " +
    	        "jr.company_id, " +
    	        "c.name AS company_name, " +
    	        "jr.title, " +
    	        "jr.description, " +
    	        "jr.industry, " +
    	        "jr.location " +
    	        "FROM job_roles jr " +
    	        "INNER JOIN companies c " +
    	        "ON jr.company_id = c.id " +
    	        "WHERE jr.id = ?";
        try(Connection con=DBConnection.getConnection();
            PreparedStatement ps=con.prepareStatement(sql)){
               ps.setInt(1,id);
               try(ResultSet rs=ps.executeQuery()){
                    if(rs.next()){
                    	JobRoles jobrole = new JobRoles();
                    	jobrole.setId(rs.getInt("id"));
                        jobrole.setCid(rs.getInt("company_id"));
                        jobrole.setTitle(rs.getString("title"));
                        jobrole.setDescription(rs.getString("description"));
                        jobrole.setIndustry(rs.getString("industry"));
                        jobrole.setLocation(rs.getString("location"));
                        jobrole.setCompanyName(rs.getString("company_name"));
                       // System.out.println("|"+id+"|"+c_id+"|"+title+"|"+desc+"|"+inds+"|"+loc+"|");
                        return jobrole;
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
    
    //To update Job Roles
    public boolean updateJobRole(JobRoles jobrole) {

        String sql = "UPDATE job_roles SET company_id=?, title=?, description=?, industry=?, location=? WHERE id=?";

        try (	Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, jobrole.getCid());
            ps.setString(2, jobrole.getTitle());
            ps.setString(3, jobrole.getDescription());
            ps.setString(4, jobrole.getIndustry());
            ps.setString(5, jobrole.getLocation());
            ps.setInt(6, jobrole.getId());

            int rows = ps.executeUpdate();

            return rows > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }
    //To delete job roles by their ID
    public boolean deleteJobRole(int id){
        String sql="DELETE FROM job_roles WHERE id=?";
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
