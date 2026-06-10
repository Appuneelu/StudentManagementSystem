package com.nit.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.nit.dto.Student;
import com.nit.util.DBUtil;

public class StudentDao 
{
    // 1. Save
    public void addStudent(Student s) throws ClassNotFoundException, SQLException
    {
        String query = "INSERT INTO STUDENT(NAME,EMAIL,BRANCH) VALUES(?,?,?)";
        Connection con = DBUtil.getconnection();
        PreparedStatement ps = con.prepareStatement(query);
        ps.setString(1, s.getName());
        ps.setString(2, s.getEmail());
        ps.setString(3, s.getBranch());
        ps.executeUpdate();
    }

    // 2. Update
    public void UpdateStudent(Student s) throws ClassNotFoundException, SQLException
    {
        String query = "UPDATE STUDENT SET NAME=?,EMAIL=?,BRANCH=? WHERE ID=?";
        Connection con = DBUtil.getconnection();
        PreparedStatement ps = con.prepareStatement(query);
        ps.setString(1, s.getName());
        ps.setString(2, s.getEmail());
        ps.setString(3, s.getBranch());
        ps.setInt(4, s.getId());
        ps.executeUpdate();
    }

    // 3. Delete
    public void DeleteStudent(int id) throws ClassNotFoundException, SQLException
    {
        String query = "DELETE FROM STUDENT WHERE ID = ?";
        Connection con = DBUtil.getconnection();
        PreparedStatement ps = con.prepareStatement(query);
        ps.setInt(1, id);
        ps.executeUpdate();
    }

    // 4. All Students
    public List<Student> getAllStudents() throws ClassNotFoundException, SQLException
    {
        ArrayList<Student> list = new ArrayList<Student>();
        String query = "SELECT * FROM STUDENT";
        Connection con = DBUtil.getconnection();
        PreparedStatement ps = con.prepareStatement(query);
        ResultSet rs = ps.executeQuery();
        while(rs.next())
        {
            Student s = new Student();
            s.setId(rs.getInt(1));      
            s.setName(rs.getString(2));
            s.setEmail(rs.getString(3));
            s.setBranch(rs.getString(4));
            list.add(s);
        }
        return list;
    }

    // 5. Get Student By Id
    public Student GetStudentById(int id) throws ClassNotFoundException, SQLException
    {
        String query = "SELECT * FROM STUDENT WHERE ID=?";
        Connection con = DBUtil.getconnection();
        PreparedStatement ps = con.prepareStatement(query);
        ps.setInt(1, id);
        ResultSet rs = ps.executeQuery();
        Student s = null;
        while(rs.next())
        {
            s = new Student();
            s.setId(rs.getInt(1));
            s.setName(rs.getString(2));
            s.setEmail(rs.getString(3));
            s.setBranch(rs.getString(4));
        }
        return s;  
    }
}