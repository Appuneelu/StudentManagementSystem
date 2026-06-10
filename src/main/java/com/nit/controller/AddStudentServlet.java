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
@WebServlet("/add")
public class AddStudentServlet extends HttpServlet
{
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException 
	{
		String name = req.getParameter("name");
		String email = req.getParameter("email");
		String Branch = req.getParameter("branch");
		
		Student s = new Student();
		 s.setName(name);
		s.setEmail(email);
		s.setBranch(Branch);
		
		StudentDao dao = new StudentDao();
		try
		{
			dao.addStudent(s);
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
