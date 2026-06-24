<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.example.model.User" %>
<%@ page import="com.example.model.Student" %>
<%@ page import="java.util.List" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || user.getUserType() != 2) {
        response.sendRedirect("login.jsp");
        return;
    }
    List<Student> students = (List<Student>) request.getAttribute("students");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>授课学生</title>
<style>
    body { font-family: Arial, sans-serif; margin: 0; padding: 0; background: #f0fff4; }
    .header { background: linear-gradient(135deg, #28a745, #1e7e34); color: white; padding: 15px 20px; box-shadow: 0 2px 10px rgba(40, 167, 69, 0.3); }
    .header h1 { margin: 0; }
    .content { padding: 20px; }
    .back { margin-bottom: 15px; }
    table { width: 100%; border-collapse: collapse; }
    table, th, td { border: 1px solid #ddd; }
    th, td { padding: 8px; text-align: left; }
    th { background: #28a745; color: white; }
</style>
</head>
<body>
    <div class="header">
        <h1>高校教学管理系统 - 授课学生</h1>
    </div>
    <div class="content">
        <div class="back"><a href="teacher.jsp">返回主界面</a></div>
        <h3><%= request.getAttribute("className") %></h3>
        <table>
            <tr><th>学号</th><th>姓名</th><th>性别</th></tr>
            <% for (Student s : students) { %>
            <tr>
                <td><%= s.getStudentId() %></td>
                <td><%= s.getName() %></td>
                <td><%= s.getGender() %></td>
            </tr>
            <% } %>
        </table>
    </div>
</body>
</html>