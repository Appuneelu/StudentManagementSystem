<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Student</title>
</head>
<body style="margin: 0; padding: 0; min-height: 100vh; display: flex; align-items: center; justify-content: center; background-color: #f0f4f8; font-family: Arial, sans-serif;">

<%@ page import="com.nit.dto.Student" %>
<%
Student s = (Student) request.getAttribute("student");
%>

    <form action="update" method="post" style="background-color: #ffffff; padding: 40px 50px; border-radius: 12px; box-shadow: 0 4px 20px rgba(0,0,0,0.1); width: 100%; max-width: 400px;">

        <h2 style="text-align: center; margin-bottom: 30px; color: #2d3748; font-size: 24px;">Update Student</h2>

        <input type="hidden" name="id" value="<%=s.getId()%>">

        <label style="display: block; margin-bottom: 6px; color: #4a5568; font-weight: bold; font-size: 14px;">Name</label>
        <input type="text" name="name" value="<%=s.getName()%>" style="width: 100%; padding: 10px 14px; margin-bottom: 20px; border: 1px solid #cbd5e0; border-radius: 8px; font-size: 14px; box-sizing: border-box; outline: none;"><br>

        <label style="display: block; margin-bottom: 6px; color: #4a5568; font-weight: bold; font-size: 14px;">Email</label>
        <input type="text" name="email" value="<%=s.getEmail()%>" style="width: 100%; padding: 10px 14px; margin-bottom: 20px; border: 1px solid #cbd5e0; border-radius: 8px; font-size: 14px; box-sizing: border-box; outline: none;"><br>

        <label style="display: block; margin-bottom: 6px; color: #4a5568; font-weight: bold; font-size: 14px;">Branch</label>
        <input type="text" name="branch" value="<%=s.getBranch()%>" style="width: 100%; padding: 10px 14px; margin-bottom: 28px; border: 1px solid #cbd5e0; border-radius: 8px; font-size: 14px; box-sizing: border-box; outline: none;"><br>

        <button type="submit" style="width: 100%; padding: 12px; background-color: #059669; color: #ffffff; border: none; border-radius: 8px; font-size: 16px; font-weight: bold; cursor: pointer; letter-spacing: 0.5px;">Update Student</button>

    </form>

</body>
</html>