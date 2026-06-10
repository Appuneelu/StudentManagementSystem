package com.nit.controller;

import java.io.IOException;
import java.sql.SQLException;

import com.nit.dao.StudentDao;
import com.nit.dto.Student;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@SuppressWarnings("serial")
@WebServlet("/update")
public class UpdateStudentServlet extends HttpServlet
{
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException 
	{
		int id = Integer.parseInt(req.getParameter("id"));
		String name = req.getParameter("name");
		String email = req.getParameter("email");
		String branch = req.getParameter("branch");
		
		Student s = new Student();
		s.setId(id);  
		s.setName(name);
		s.setEmail(email);
		s.setBranch(branch);
		
		StudentDao dao = new StudentDao();
		try
		{
			dao.UpdateStudent(s);
			resp.sendRedirect("list");
		}
		catch(ClassNotFoundException e)
		{
			e.printStackTrace();
		}
		catch(SQLException e)
		{
			e.printStackTrace();
		}
		
	}

}
