<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.example.model.User" %>
<%@ page import="com.example.model.Teaching" %>
<%@ page import="com.example.model.Subject" %>
<%@ page import="com.example.model.Teacher" %>
<%@ page import="com.example.dao.SubjectDAO" %>
<%@ page import="com.example.dao.TeacherDAO" %>
<%@ page import="com.example.dao.TeachingDAO" %>
<%@ page import="java.util.List" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || user.getUserType() != 3) {
        response.sendRedirect("login.jsp");
        return;
    }
    String classId = (String) request.getAttribute("classId");
    TeachingDAO teachingDAO = (TeachingDAO) request.getAttribute("teachingDAO");
    SubjectDAO subjectDAO = (SubjectDAO) request.getAttribute("subjectDAO");
    TeacherDAO teacherDAO = (TeacherDAO) request.getAttribute("teacherDAO");
    
    List<Teaching> teachings = teachingDAO.getTeachingByTeacher("");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>我的课程</title>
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
        <h1>高校教学管理系统 - 我的课程</h1>
    </div>
    <div class="content">
        <div class="back"><a href="student.jsp">返回主界面</a></div>
        <table>
            <tr><th>课程名称</th><th>学分</th><th>授课教师</th><th>学期</th></tr>
            <% 
                SubjectDAO sDAO = new SubjectDAO();
                TeacherDAO tDAO = new TeacherDAO();
                TeachingDAO teachDAO = new TeachingDAO();
                List<Teaching> allTeachings = teachDAO.getTeachingByTeacher("");
                for (Teaching t : allTeachings) {
                    if (t.getClassId().equals(classId)) {
                        Subject subject = sDAO.getSubjectById(t.getSubjectId());
                        Teacher teacher = tDAO.getTeacherById(t.getTeacherId());
            %>
            <tr>
                <td><%= subject != null ? subject.getSubjectName() : "" %></td>
                <td><%= subject != null ? subject.getCredits() : "" %></td>
                <td><%= teacher != null ? teacher.getName() : "" %></td>
                <td><%= t.getTerm() %></td>
            </tr>
            <% } } %>
        </table>
    </div>
</body>
</html>