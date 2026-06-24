<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.example.model.User" %>
<%@ page import="com.example.model.Student" %>
<%@ page import="java.util.List" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || user.getUserType() != 1) {
        response.sendRedirect("login.jsp");
        return;
    }
    List<Student> students = (List<Student>) request.getAttribute("students");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>学生管理</title>
<style>
    body { font-family: Arial, sans-serif; margin: 0; padding: 0; background: #fff5f5; }
    .header { background: linear-gradient(135deg, #dc3545, #b02a37); color: white; padding: 15px 20px; box-shadow: 0 2px 10px rgba(220, 53, 69, 0.3); }
    .header h1 { margin: 0; }
    .content { padding: 20px; }
    .back { margin-bottom: 15px; }
    table { width: 100%; border-collapse: collapse; }
    table, th, td { border: 1px solid #ddd; }
    th, td { padding: 8px; text-align: left; }
    th { background: #dc3545; color: white; }
    .add-btn { margin-bottom: 15px; }
    .btn { padding: 8px 20px; background: #dc3545; color: white; border: none; border-radius: 4px; cursor: pointer; text-decoration: none; }
    .btn:hover { background: #b02a37; }
</style>
</head>
<body>
    <div class="header">
        <h1>高校教学管理系统 - 学生管理</h1>
    </div>
    <div class="content">
        <div class="back"><a href="admin.jsp">返回主界面</a></div>
        <div class="add-btn"><a href="AdminServlet?action=addStudent" class="btn">添加学生</a></div>
        <table>
            <tr><th>学号</th><th>姓名</th><th>性别</th><th>出生日期</th><th>班级</th></tr>
            <% for (Student s : students) { %>
            <tr>
                <td><%= s.getStudentId() %></td>
                <td><%= s.getName() %></td>
                <td><%= s.getGender() %></td>
                <td><%= s.getBirthday() != null ? s.getBirthday().toString() : "" %></td>
                <td><%= s.getClassId() %></td>
            </tr>
            <% } %>
        </table>
    </div>
</body>
</html>