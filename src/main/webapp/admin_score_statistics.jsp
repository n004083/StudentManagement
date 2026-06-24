<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.example.model.User" %>
<%@ page import="com.example.model.Subject" %>
<%@ page import="com.example.model.Classes" %>
<%@ page import="java.util.List" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || user.getUserType() != 1) {
        response.sendRedirect("login.jsp");
        return;
    }
    List<Subject> subjects = (List<Subject>) request.getAttribute("subjects");
    List<Classes> classes = (List<Classes>) request.getAttribute("classes");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>成绩统计</title>
<style>
    body { font-family: Arial, sans-serif; margin: 0; padding: 0; background: #fff5f5; }
    .header { background: linear-gradient(135deg, #dc3545, #b02a37); color: white; padding: 15px 20px; box-shadow: 0 2px 10px rgba(220, 53, 69, 0.3); }
    .header h1 { margin: 0; }
    .content { padding: 20px; }
    .form-group { margin-bottom: 15px; }
    .form-group label { display: block; margin-bottom: 5px; }
    .form-group select { width: 300px; padding: 8px; border: 1px solid #ddd; border-radius: 4px; }
    .btn { padding: 8px 20px; background: #dc3545; color: white; border: none; border-radius: 4px; cursor: pointer; }
    .btn:hover { background: #b02a37; }
    .back { margin-bottom: 15px; }
</style>
</head>
<body>
    <div class="header">
        <h1>高校教学管理系统 - 成绩统计</h1>
    </div>
    <div class="content">
        <div class="back"><a href="admin.jsp">返回主界面</a></div>
        <h2>成绩统计查询</h2>
        <form action="AdminServlet?action=calculateStatistics" method="post">
            <div class="form-group"><label>选择课程</label>
                <select name="subjectId">
                    <% for (Subject s : subjects) { %>
                    <option value="<%= s.getSubjectId() %>"><%= s.getSubjectName() %></option>
                    <% } %>
                </select>
            </div>
            <div class="form-group"><label>选择班级</label>
                <select name="classId">
                    <% for (Classes c : classes) { %>
                    <option value="<%= c.getClassId() %>"><%= c.getClassName() %></option>
                    <% } %>
                </select>
            </div>
            <button type="submit" class="btn">统计</button>
        </form>
    </div>
</body>
</html>