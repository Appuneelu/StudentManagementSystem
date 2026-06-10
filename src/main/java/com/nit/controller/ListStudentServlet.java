package com.nit.controller;

import java.io.IOException;
import java.sql.SQLException;

import com.nit.dao.StudentDao;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/list")
public class ListStudentServlet extends HttpServlet
{
	protected void doGet(HttpServletRequest req,HttpServletResponse res) throws ServletException, IOException
	{
		StudentDao dao = new StudentDao();
		
		try
		{
			req.setAttribute("list", dao.getAllStudents());
			RequestDispatcher rd = req.getRequestDispatcher("list-student.jsp");
			rd.forward(req, res);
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
