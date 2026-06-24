<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.example.model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || user.getUserType() != 4) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>高校教学管理系统 - 教务员</title>
<style>
    body { font-family: Arial, sans-serif; margin: 0; padding: 0; background: #fffaf0; }
    .header { background: linear-gradient(135deg, #fd7e14, #e67211); color: white; padding: 15px 20px; box-shadow: 0 2px 10px rgba(253, 126, 20, 0.3); }
    .header h1 { margin: 0; }
    .header .logout { float: right; margin-top: 5px; }
    .header .logout a { color: white; text-decoration: none; padding: 6px 12px; background: rgba(255,255,255,0.2); border-radius: 4px; }
    .header .logout a:hover { background: rgba(255,255,255,0.3); }
    .content { padding: 20px; }
    .menu { display: grid; grid-template-columns: repeat(4, 1fr); gap: 20px; }
    .menu-item { background: white; padding: 25px; border-radius: 10px; text-align: center; cursor: pointer; border-left: 4px solid #fd7e14; box-shadow: 0 2px 8px rgba(0,0,0,0.08); transition: all 0.3s; }
    .menu-item:hover { transform: translateY(-3px); box-shadow: 0 5px 15px rgba(253, 126, 20, 0.2); background: #fffaf0; }
    .menu-item a { text-decoration: none; color: #333; }
    .menu-item h3 { margin-top: 0; color: #fd7e14; }
    h2 { color: #fd7e14; }
</style>
</head>
<body>
    <div class="header">
        <h1>高校教学管理系统 - 教务员</h1>
        <div class="logout"><a href="login.jsp">退出登录</a></div>
    </div>
    <div class="content">
        <h2>欢迎, <%= user.getUsername() %></h2>
        <div class="menu">
            <div class="menu-item"><a href="EduServlet?action=students"><h3>学生管理</h3><p>录入和管理学生信息</p></a></div>
            <div class="menu-item"><a href="EduServlet?action=teachers"><h3>教师管理</h3><p>录入和管理教师信息</p></a></div>
            <div class="menu-item"><a href="EduServlet?action=subjects"><h3>课程管理</h3><p>录入和管理课程信息</p></a></div>
            <div class="menu-item"><a href="EduServlet?action=majors"><h3>专业管理</h3><p>修改和管理专业信息</p></a></div>
            <div class="menu-item"><a href="EduServlet?action=classes"><h3>班级管理</h3><p>修改和管理班级信息</p></a></div>
            <div class="menu-item"><a href="EduServlet?action=teaching"><h3>排课管理</h3><p>各班级课程安排</p></a></div>
            <div class="menu-item"><a href="EduServlet?action=scoreStatistics"><h3>成绩统计</h3><p>统计各门课程成绩</p></a></div>
            <div class="menu-item"><a href="EduServlet?action=statistics"><h3>教学统计报表</h3><p>生成教学统计报表</p></a></div>
        </div>
    </div>
</body>
</html>