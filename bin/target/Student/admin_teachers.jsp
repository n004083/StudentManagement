<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.example.model.User" %>
<%@ page import="com.example.model.Teacher" %>
<%@ page import="java.util.List" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || user.getUserType() != 1) {
        response.sendRedirect("login.jsp");
        return;
    }
    List<Teacher> teachers = (List<Teacher>) request.getAttribute("teachers");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>教师管理</title>
<style>
    body { font-family: Arial, sans-serif; margin: 0; padding: 0; }
    .header { background: #333; color: white; padding: 15px 20px; }
    .header h1 { margin: 0; }
    .content { padding: 20px; }
    .back { margin-bottom: 15px; }
    table { width: 100%; border-collapse: collapse; }
    table, th, td { border: 1px solid #ddd; }
    th, td { padding: 8px; text-align: left; }
    th { background: #f2f2f2; }
    .add-btn { margin-bottom: 15px; }
    .btn { padding: 8px 20px; background: #4CAF50; color: white; border: none; border-radius: 4px; cursor: pointer; text-decoration: none; }
</style>
</head>
<body>
    <div class="header">
        <h1>高校教学管理系统 - 教师管理</h1>
    </div>
    <div class="content">
        <div class="back"><a href="admin.jsp">返回主界面</a></div>
        <div class="add-btn"><a href="AdminServlet?action=addTeacher" class="btn">添加教师</a></div>
        <table>
            <tr><th>工号</th><th>姓名</th><th>性别</th><th>出生日期</th><th>职称</th></tr>
            <% for (Teacher t : teachers) { %>
            <tr>
                <td><%= t.getTeacherId() %></td>
                <td><%= t.getName() %></td>
                <td><%= t.getGender() %></td>
                <td><%= t.getBirthday() != null ? t.getBirthday().toString() : "" %></td>
                <td><%= t.getTitle() %></td>
            </tr>
            <% } %>
        </table>
    </div>
</body>
</html>