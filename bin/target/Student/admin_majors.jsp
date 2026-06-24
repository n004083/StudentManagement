<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.example.model.User" %>
<%@ page import="com.example.model.Major" %>
<%@ page import="java.util.List" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || user.getUserType() != 1) {
        response.sendRedirect("login.jsp");
        return;
    }
    List<Major> majors = (List<Major>) request.getAttribute("majors");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>专业管理</title>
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
</style>
</head>
<body>
    <div class="header">
        <h1>高校教学管理系统 - 专业管理</h1>
    </div>
    <div class="content">
        <div class="back"><a href="admin.jsp">返回主界面</a></div>
        <table>
            <tr><th>专业编号</th><th>专业名称</th></tr>
            <% for (Major m : majors) { %>
            <tr>
                <td><%= m.getMajorId() %></td>
                <td><%= m.getMajorName() %></td>
            </tr>
            <% } %>
        </table>
    </div>
</body>
</html>