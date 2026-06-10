package com.nit.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBUtil
{
	private final static String url="jdbc:mysql://localhost:3306/sm_db_pb";
	private final static String user_name="root";
	private final static String paswd="root";
	
	public static Connection getconnection( )throws  SQLException, ClassNotFoundException
	{
		
		 Class.forName("com.mysql.cj.jdbc.Driver");
	     Connection con = DriverManager.getConnection(url, user_name, paswd);
		   return con;
		
	}


}
