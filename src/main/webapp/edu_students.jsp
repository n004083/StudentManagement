<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.example.model.User" %>
<%@ page import="com.example.model.Student" %>
<%@ page import="com.example.model.Classes" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || user.getUserType() != 4) {
        response.sendRedirect("login.jsp");
        return;
    }
    List<Student> students = (List<Student>) request.getAttribute("students");
    List<Classes> classes = (List<Classes>) request.getAttribute("classes");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>学生管理 - 教务员</title>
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
    .back { margin-bottom: 10px; }
</style>
</head>
<body>
    <div class="header">
        <h1>高校教学管理系统 - 教务员</h1>
        <div class="logout"><a href="login.jsp">退出登录</a></div>
    </div>
    <div class="content">
        <div class="back"><a href="edu.jsp" class="btn">返回首页</a></div>
        <h2>学生管理</h2>
        <a href="EduServlet?action=addStudent" class="btn">添加学生</a>
        <table>
            <tr><th>学号</th><th>姓名</th><th>性别</th><th>生日</th><th>班级</th></tr>
            <% for (Student s : students) { %>
            <tr>
                <td><%= s.getStudentId() %></td>
                <td><%= s.getName() %></td>
                <td><%= s.getGender() %></td>
                <td><%= s.getBirthday() != null ? new SimpleDateFormat("yyyy-MM-dd").format(s.getBirthday()) : "" %></td>
                <td><%= s.getClassId() %></td>
            </tr>
            <% } %>
        </table>
    </div>
</body>
</html>