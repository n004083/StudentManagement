<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.example.model.User" %>
<%@ page import="com.example.model.Teaching" %>
<%@ page import="com.example.model.Subject" %>
<%@ page import="com.example.model.Classes" %>
<%@ page import="com.example.dao.SubjectDAO" %>
<%@ page import="com.example.dao.ClassesDAO" %>
<%@ page import="com.example.dao.TeachingDAO" %>
<%@ page import="java.util.List" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || user.getUserType() != 2) {
        response.sendRedirect("login.jsp");
        return;
    }
    TeachingDAO teachingDAO = new TeachingDAO();
    List<Teaching> teachings = teachingDAO.getTeachingByTeacher(user.getUsername());
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>我的课表</title>
<style>
    body { font-family: Arial, sans-serif; margin: 0; padding: 0; background: #f0fff4; }
    .header { background: linear-gradient(135deg, #28a745, #1e7e34); color: white; padding: 15px 20px; box-shadow: 0 2px 10px rgba(40, 167, 69, 0.3); }
    .header h1 { margin: 0; }
    .content { padding: 20px; }
    .back { margin-bottom: 15px; }
    table { width: 100%; border-collapse: collapse; }
    table, th, td { border: 1px solid #ddd; }
    th, td { padding: 8px; text-align: left; }
    th { background: #28a745; color: white; }
</style>
</head>
<body>
    <div class="header">
        <h1>高校教学管理系统 - 我的课表</h1>
    </div>
    <div class="content">
        <div class="back"><a href="teacher.jsp">返回主界面</a></div>
        <table>
            <tr><th>课程名称</th><th>授课班级</th><th>学期</th></tr>
            <% 
                SubjectDAO subjectDAO = new SubjectDAO();
                ClassesDAO classesDAO = new ClassesDAO();
                for (Teaching t : teachings) {
                    Subject subject = subjectDAO.getSubjectById(t.getSubjectId());
                    Classes cls = classesDAO.getClassById(t.getClassId());
            %>
            <tr>
                <td><%= subject != null ? subject.getSubjectName() : "" %></td>
                <td><%= cls != null ? cls.getClassName() : "" %></td>
                <td><%= t.getSemester() %></td>
            </tr>
            <% } %>
        </table>
    </div>
</body>
</html>