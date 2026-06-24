<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.example.model.User" %>
<%@ page import="com.example.model.Subject" %>
<%@ page import="java.util.List" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || user.getUserType() != 1) {
        response.sendRedirect("login.jsp");
        return;
    }
    List<Subject> subjects = (List<Subject>) request.getAttribute("subjects");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>课程管理</title>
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
        <h1>高校教学管理系统 - 课程管理</h1>
    </div>
    <div class="content">
        <div class="back"><a href="admin.jsp">返回主界面</a></div>
        <div class="add-btn"><a href="AdminServlet?action=addSubject" class="btn">添加课程</a></div>
        <table>
            <tr><th>课程编号</th><th>课程名称</th><th>学分</th></tr>
            <% for (Subject s : subjects) { %>
            <tr>
                <td><%= s.getSubjectId() %></td>
                <td><%= s.getSubjectName() %></td>
                <td><%= s.getCredits() %></td>
            </tr>
            <% } %>
        </table>
    </div>
</body>
</html>