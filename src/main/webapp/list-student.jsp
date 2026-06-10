<%@ page import="java.util.*, com.nit.dto.Student" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student List</title>
</head>
<body style="margin: 0; padding: 40px; background-color: #f0f4f8; font-family: Arial, sans-serif; min-height: 100vh;">

    <div style="max-width: 900px; margin: 0 auto; background-color: #ffffff; border-radius: 12px; box-shadow: 0 4px 20px rgba(0,0,0,0.1); padding: 40px;">

        <h2 style="color: #2d3748; font-size: 24px; margin-bottom: 20px; text-align: center;">Student Management System</h2>

        <div style="text-align: right; margin-bottom: 20px;">
            <a href="add-student.jsp" style="display: inline-block; padding: 10px 20px; background-color: #059669; color: #ffffff; text-decoration: none; border-radius: 8px; font-size: 14px; font-weight: bold;">
                ➕ Add New Student
            </a>
        </div>

        <table style="width: 100%; border-collapse: collapse; font-size: 14px;">
            <tr style="background-color: #4f46e5; color: #ffffff;">
                <th style="padding: 12px 16px; text-align: left; border-radius: 8px 0 0 0;">ID</th>
                <th style="padding: 12px 16px; text-align: left;">Name</th>
                <th style="padding: 12px 16px; text-align: left;">Email</th>
                <th style="padding: 12px 16px; text-align: left;">Branch</th>
                <th style="padding: 12px 16px; text-align: left; border-radius: 0 8px 0 0;">Action</th>
            </tr>

            <%
            List<Student> list = (List<Student>) request.getAttribute("list");
            for(int i = 0; i < list.size(); i++) {
                Student e = list.get(i);
                String rowColor = (i % 2 == 0) ? "#f8fafc" : "#ffffff";
            %>
            <tr style="background-color: <%=rowColor%>;">
                <td style="padding: 12px 16px; color: #4a5568; border-bottom: 1px solid #e2e8f0;"><%=e.getId()%></td>
                <td style="padding: 12px 16px; color: #4a5568; border-bottom: 1px solid #e2e8f0;"><%=e.getName()%></td>
                <td style="padding: 12px 16px; color: #4a5568; border-bottom: 1px solid #e2e8f0;"><%=e.getEmail()%></td>
                <td style="padding: 12px 16px; color: #4a5568; border-bottom: 1px solid #e2e8f0;"><%=e.getBranch()%></td>
                <td style="padding: 12px 16px; border-bottom: 1px solid #e2e8f0;">
                    <a href="edit?id=<%=e.getId()%>" style="display: inline-block; padding: 6px 14px; background-color: #4f46e5; color: #ffffff; text-decoration: none; border-radius: 6px; font-size: 13px; font-weight: bold; margin-right: 6px;">
                        ✏️ Edit
                    </a>
                    <a href="delete?id=<%=e.getId()%>" style="display: inline-block; padding: 6px 14px; background-color: #e53e3e; color: #ffffff; text-decoration: none; border-radius: 6px; font-size: 13px; font-weight: bold;">
                        🗑️ Delete
                    </a>
                </td>
            </tr>
            <% } %>

        </table>

    </div>

</body>
</html>