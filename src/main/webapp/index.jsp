<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Management System</title>
</head>
<body style="margin: 0; padding: 0; min-height: 100vh; display: flex; align-items: center; justify-content: center; background-color: #f0f4f8; font-family: Arial, sans-serif;">

    <div style="background-color: #ffffff; padding: 50px 60px; border-radius: 12px; box-shadow: 0 4px 20px rgba(0,0,0,0.1); text-align: center; max-width: 450px; width: 100%;">

        <h2 style="color: #2d3748; font-size: 26px; margin-bottom: 12px;">Welcome to Student Management System</h2>

        <p style="color: #718096; font-size: 15px; margin-bottom: 30px;">Manage your student records easily.</p>

        <div style="display: flex; flex-direction: column; gap: 14px;">

            <a href="list" style="display: block; padding: 12px 20px; background-color: #4f46e5; color: #ffffff; text-decoration: none; border-radius: 8px; font-size: 15px; font-weight: bold; letter-spacing: 0.4px;">
                📋 View All Students
            </a>

            <a href="add-student.jsp" style="display: block; padding: 12px 20px; background-color: #059669; color: #ffffff; text-decoration: none; border-radius: 8px; font-size: 15px; font-weight: bold; letter-spacing: 0.4px;">
                ➕ Add New Student
            </a>

        </div>

    </div>

</body>
</html>