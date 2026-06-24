<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.example.model.User" %>
<%@ page import="com.example.model.Teaching" %>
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
    List<Teaching> teachings = (List<Teaching>) request.getAttribute("teachings");
    List<Teacher> teachers = (List<Teacher>) request.getAttribute("teachers");
    List<Subject> subjects = (List<Subject>) request.getAttribute("subjects");
    List<Classes> classes = (List<Classes>) request.getAttribute("classes");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>排课管理 - 教务员</title>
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
    .form-container { background: white; padding: 20px; border-radius: 10px; margin-bottom: 20px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
    label { display: inline-block; width: 80px; margin-right: 10px; }
    select, input { padding: 6px; margin-right: 15px; }
</style>
</head>
<body>
    <div class="header">
        <h1>高校教学管理系统 - 教务员</h1>
        <div class="logout"><a href="login.jsp">退出登录</a></div>
    </div>
    <div class="content">
        <a href="edu.jsp" class="btn">返回首页</a>
        <h2>排课管理</h2>
        <div class="form-container">
            <form action="EduServlet?action=saveTeaching" method="post">
                <label>教师:</label>
                <select name="teacherId">
                    <% for (Teacher t : teachers) { %>
                    <option value="<%= t.getTeacherId() %>"><%= t.getName() %></option>
                    <% } %>
                </select>
                <label>课程:</label>
                <select name="subjectId">
                    <% for (Subject s : subjects) { %>
                    <option value="<%= s.getSubjectId() %>"><%= s.getSubjectName() %></option>
                    <% } %>
                </select>
                <label>班级:</label>
                <select name="classId">
                    <% for (Classes c : classes) { %>
                    <option value="<%= c.getClassId() %>"><%= c.getClassName() %></option>
                    <% } %>
                </select>
                <label>学期:</label>
                <input type="text" name="semester" placeholder="2024-2025第一学期" required>
                <input type="submit" value="添加排课" class="btn">
            </form>
        </div>
        <table>
            <tr><th>授课ID</th><th>教师</th><th>课程</th><th>班级</th><th>学期</th></tr>
            <% for (Teaching t : teachings) { %>
            <tr>
                <td><%= t.getTeachingId() %></td>
                <td><%= t.getTeacherId() %></td>
                <td><%= t.getSubjectId() %></td>
                <td><%= t.getClassId() %></td>
                <td><%= t.getSemester() %></td>
            </tr>
            <% } %>
        </table>
    </div>
</body>
</html>