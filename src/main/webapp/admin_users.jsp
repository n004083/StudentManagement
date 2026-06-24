<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.example.model.User" %>
<%@ page import="java.util.List" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || user.getUserType() != 1) {
        response.sendRedirect("login.jsp");
        return;
    }
    List<User> users = (List<User>) request.getAttribute("users");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>用户管理 - 管理员</title>
<style>
    body { font-family: Arial, sans-serif; margin: 0; padding: 0; background: #fff5f5; }
    .header { background: linear-gradient(135deg, #dc3545, #b02a37); color: white; padding: 15px 20px; box-shadow: 0 2px 10px rgba(220, 53, 69, 0.3); }
    .header h1 { margin: 0; }
    .header .logout { float: right; margin-top: 5px; }
    .header .logout a { color: white; text-decoration: none; padding: 6px 12px; background: rgba(255,255,255,0.2); border-radius: 4px; }
    .content { padding: 20px; }
    .btn { background: #dc3545; color: white; border: none; padding: 8px 16px; border-radius: 4px; cursor: pointer; text-decoration: none; display: inline-block; }
    .btn:hover { background: #b02a37; }
    table { width: 100%; border-collapse: collapse; margin-top: 20px; }
    th, td { border: 1px solid #ddd; padding: 12px; text-align: left; }
    th { background: #fff5f5; color: #dc3545; }
    tr:hover { background: #fff5f5; }
    h2 { color: #dc3545; }
</style>
</head>
<body>
    <div class="header">
        <h1>高校教学管理系统 - 管理员</h1>
        <div class="logout"><a href="login.jsp">退出登录</a></div>
    </div>
    <div class="content">
        <a href="admin.jsp" class="btn">返回首页</a>
        <h2>用户管理</h2>
        <a href="AdminServlet?action=addUser" class="btn">添加用户</a>
        <table>
            <tr><th>用户名</th><th>用户类型</th><th>操作</th></tr>
            <% for (User u : users) { %>
            <tr>
                <td><%= u.getUsername() %></td>
                <td><%= u.getUserType() == 1 ? "管理员" : u.getUserType() == 2 ? "教师" : u.getUserType() == 3 ? "学生" : "教务员" %></td>
                <td><a href="AdminServlet?action=editUser&userId=<%= u.getUsername() %>" class="btn">编辑</a> <a href="AdminServlet?action=deleteUser&userId=<%= u.getUsername() %>" class="btn" onclick="return confirm('确定删除该用户?')">删除</a></td>
            </tr>
            <% } %>
        </table>
    </div>
</body>
</html>