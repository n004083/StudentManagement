<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.example.model.User" %>
<%@ page import="com.example.model.Score" %>
<%@ page import="com.example.model.Subject" %>
<%@ page import="com.example.dao.SubjectDAO" %>
<%@ page import="java.util.List" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || user.getUserType() != 3) {
        response.sendRedirect("login.jsp");
        return;
    }
    List<Score> scores = (List<Score>) request.getAttribute("scores");
    SubjectDAO subjectDAO = (SubjectDAO) request.getAttribute("subjectDAO");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>我的成绩</title>
<style>
    body { font-family: Arial, sans-serif; margin: 0; padding: 0; background: #f0f8ff; }
    .header { background: linear-gradient(135deg, #007bff, #0056b3); color: white; padding: 15px 20px; box-shadow: 0 2px 10px rgba(0, 123, 255, 0.3); }
    .header h1 { margin: 0; }
    .content { padding: 20px; }
    .back { margin-bottom: 15px; }
    table { width: 100%; border-collapse: collapse; }
    table, th, td { border: 1px solid #ddd; }
    th, td { padding: 8px; text-align: left; }
    th { background: #007bff; color: white; }
</style>
</head>
<body>
    <div class="header">
        <h1>高校教学管理系统 - 我的成绩</h1>
    </div>
    <div class="content">
        <div class="back"><a href="student.jsp">返回主界面</a></div>
        <table>
            <tr><th>课程名称</th><th>成绩</th><th>学期</th></tr>
            <% 
                SubjectDAO sDAO = new SubjectDAO();
                for (Score score : scores) {
                    Subject subject = sDAO.getSubjectById(score.getSubjectId());
            %>
            <tr>
                <td><%= subject != null ? subject.getSubjectName() : "" %></td>
                <td><%= score.getScore() %></td>
                <td><%= score.getSemester() %></td>
            </tr>
            <% } %>
        </table>
    </div>
</body>
</html>