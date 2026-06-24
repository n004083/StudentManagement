<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.example.model.User" %>
<%@ page import="com.example.model.Student" %>
<%@ page import="com.example.model.Teacher" %>
<%@ page import="com.example.model.Subject" %>
<%@ page import="com.example.model.Classes" %>
<%@ page import="java.util.List" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || user.getUserType() != 4) {
        response.sendRedirect("login.jsp");
        return;
    }
    Integer studentCount = (Integer) request.getAttribute("studentCount");
    Integer teacherCount = (Integer) request.getAttribute("teacherCount");
    Integer subjectCount = (Integer) request.getAttribute("subjectCount");
    Integer classCount = (Integer) request.getAttribute("classCount");
    Integer teachingCount = (Integer) request.getAttribute("teachingCount");
    Integer scoreCount = (Integer) request.getAttribute("scoreCount");
    List<Student> students = (List<Student>) request.getAttribute("students");
    List<Teacher> teachers = (List<Teacher>) request.getAttribute("teachers");
    List<Subject> subjects = (List<Subject>) request.getAttribute("subjects");
    List<Classes> classes = (List<Classes>) request.getAttribute("classes");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>教学统计报表 - 教务员</title>
<style>
    body { font-family: Arial, sans-serif; margin: 0; padding: 0; background: #fffaf0; }
    .header { background: linear-gradient(135deg, #fd7e14, #e67211); color: white; padding: 15px 20px; box-shadow: 0 2px 10px rgba(253, 126, 20, 0.3); }
    .header h1 { margin: 0; }
    .header .logout { float: right; margin-top: 5px; }
    .header .logout a { color: white; text-decoration: none; padding: 6px 12px; background: rgba(255,255,255,0.2); border-radius: 4px; }
    .content { padding: 20px; }
    .btn { background: #fd7e14; color: white; border: none; padding: 8px 16px; border-radius: 4px; cursor: pointer; text-decoration: none; display: inline-block; }
    .btn:hover { background: #e67211; }
    .stats-grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 20px; margin-bottom: 30px; }
    .stat-card { background: white; padding: 25px; border-radius: 10px; text-align: center; box-shadow: 0 2px 10px rgba(0,0,0,0.1); border-left: 4px solid #fd7e14; }
    .stat-card .number { font-size: 36px; font-weight: bold; color: #fd7e14; }
    .stat-card .label { color: #666; margin-top: 5px; }
    h2 { color: #fd7e14; }
    table { width: 100%; border-collapse: collapse; margin-top: 15px; }
    th, td { border: 1px solid #ddd; padding: 10px; text-align: left; }
    th { background: #fffaf0; color: #fd7e14; }
    tr:hover { background: #fffaf0; }
    .section { background: white; padding: 20px; border-radius: 10px; margin-bottom: 20px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
</style>
</head>
<body>
    <div class="header">
        <h1>高校教学管理系统 - 教务员</h1>
        <div class="logout"><a href="login.jsp">退出登录</a></div>
    </div>
    <div class="content">
        <a href="edu.jsp" class="btn">返回首页</a>
        <h2>教学统计报表</h2>
        <div class="stats-grid">
            <div class="stat-card"><div class="number"><%= studentCount %></div><div class="label">学生总数</div></div>
            <div class="stat-card"><div class="number"><%= teacherCount %></div><div class="label">教师总数</div></div>
            <div class="stat-card"><div class="number"><%= subjectCount %></div><div class="label">课程总数</div></div>
            <div class="stat-card"><div class="number"><%= classCount %></div><div class="label">班级总数</div></div>
            <div class="stat-card"><div class="number"><%= teachingCount %></div><div class="label">授课安排数</div></div>
            <div class="stat-card"><div class="number"><%= scoreCount %></div><div class="label">成绩记录数</div></div>
        </div>
        <div class="section">
            <h3>学生列表</h3>
            <table>
                <tr><th>学号</th><th>姓名</th><th>班级</th></tr>
                <% for (Student s : students) { %>
                <tr><td><%= s.getStudentId() %></td><td><%= s.getName() %></td><td><%= s.getClassId() %></td></tr>
                <% } %>
            </table>
        </div>
        <div class="section">
            <h3>教师列表</h3>
            <table>
                <tr><th>教师号</th><th>姓名</th><th>职称</th></tr>
                <% for (Teacher t : teachers) { %>
                <tr><td><%= t.getTeacherId() %></td><td><%= t.getName() %></td><td><%= t.getTitle() %></td></tr>
                <% } %>
            </table>
        </div>
        <div class="section">
            <h3>课程列表</h3>
            <table>
                <tr><th>课程号</th><th>课程名</th><th>学分</th></tr>
                <% for (Subject s : subjects) { %>
                <tr><td><%= s.getSubjectId() %></td><td><%= s.getSubjectName() %></td><td><%= s.getCredit() %></td></tr>
                <% } %>
            </table>
        </div>
        <div class="section">
            <h3>班级列表</h3>
            <table>
                <tr><th>班级号</th><th>班级名</th><th>专业</th></tr>
                <% for (Classes c : classes) { %>
                <tr><td><%= c.getClassId() %></td><td><%= c.getClassName() %></td><td><%= c.getMajorId() %></td></tr>
                <% } %>
            </table>
        </div>
    </div>
</body>
</html>