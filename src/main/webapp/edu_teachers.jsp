<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.example.model.User" %>
<%@ page import="com.example.model.Teacher" %>
<%@ page import="java.util.List" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || user.getUserType() != 4) {
        response.sendRedirect("login.jsp");
        return;
    }
    List<Teacher> teachers = (List<Teacher>) request.getAttribute("teachers");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>教师管理 - 教务员</title>
<style>
    body { font-family: Arial, sans-serif; margin: 0; padding: 0; background: #fffaf0; }
    .header { background: linear-gradient(135deg, #fd7e14, #e67211); color: white; padding: 15px 20px; box-shadow: 0 2px 10px rgba(253, 126, 20, 0.3); }
    .header h1 { margin: 0; }
    .header .logout { float: right; margin-top: 5px; }
    .header .logout a { color: white; text-decoration: none; padding: 6px 12px; background: rgba(255,255,255,0.2); border-radius: 4px; }
    .content { padding: 20px; }
    .btn { background: #fd7e14; color: white; border: none; padding: 8px 16px; border-radius: 4px; cursor: pointer; text-decoration: none; display: inline-block; }
    .btn:hover { background: #e67211; }
    table { width: 100%; border-collapse: collapse; margin-top: 20px; }
    th, td { border: 1px solid #ddd; padding: 12px; text-align: left; }
    th { background: #fffaf0; color: #fd7e14; }
    tr:hover { background: #fffaf0; }
    h2 { color: #fd7e14; }
</style>
</head>
<body>
    <div class="header">
        <h1>高校教学管理系统 - 教务员</h1>
        <div class="logout"><a href="login.jsp">退出登录</a></div>
    </div>
    <div class="content">
        <a href="edu.jsp" class="btn">返回首页</a>
        <h2>教师管理</h2>
        <a href="EduServlet?action=addTeacher" class="btn">添加教师</a>
        <table>
            <tr><th>教师号</th><th>姓名</th><th>性别</th><th>职称</th></tr>
            <% for (Teacher t : teachers) { %>
            <tr>
                <td><%= t.getTeacherId() %></td>
                <td><%= t.getName() %></td>
                <td><%= t.getGender() %></td>
                <td><%= t.getTitle() %></td>
            </tr>
            <% } %>
        </table>
    </div>
</body>
</html>