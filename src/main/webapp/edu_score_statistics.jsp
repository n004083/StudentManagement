<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.example.model.User" %>
<%@ page import="com.example.model.Subject" %>
<%@ page import="com.example.model.Classes" %>
<%@ page import="java.util.List" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || user.getUserType() != 4) {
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
<title>成绩统计 - 教务员</title>
<style>
    body { font-family: Arial, sans-serif; margin: 0; padding: 0; background: #fffaf0; }
    .header { background: linear-gradient(135deg, #fd7e14, #e67211); color: white; padding: 15px 20px; box-shadow: 0 2px 10px rgba(253, 126, 20, 0.3); }
    .header h1 { margin: 0; }
    .header .logout { float: right; margin-top: 5px; }
    .header .logout a { color: white; text-decoration: none; padding: 6px 12px; background: rgba(255,255,255,0.2); border-radius: 4px; }
    .content { padding: 20px; }
    .btn { background: #fd7e14; color: white; border: none; padding: 8px 16px; border-radius: 4px; cursor: pointer; text-decoration: none; display: inline-block; }
    .btn:hover { background: #e67211; }
    .form-container { max-width: 500px; margin: 30px auto; background: white; padding: 30px; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
    label { display: block; margin-bottom: 8px; color: #333; font-weight: bold; }
    select { width: 100%; padding: 10px; margin-bottom: 20px; border: 1px solid #ddd; border-radius: 4px; }
    h2 { color: #fd7e14; text-align: center; }
</style>
</head>
<body>
    <div class="header">
        <h1>高校教学管理系统 - 教务员</h1>
        <div class="logout"><a href="login.jsp">退出登录</a></div>
    </div>
    <div class="content">
        <div class="form-container">
            <h2>成绩统计分析</h2>
            <form action="EduServlet?action=calculateScoreStatistics" method="post">
                <label>选择课程:</label>
                <select name="subjectId" required>
                    <% for (Subject s : subjects) { %>
                    <option value="<%= s.getSubjectId() %>"><%= s.getSubjectName() %></option>
                    <% } %>
                </select>
                <label>选择班级:</label>
                <select name="classId" required>
                    <% for (Classes c : classes) { %>
                    <option value="<%= c.getClassId() %>"><%= c.getClassName() %></option>
                    <% } %>
                </select>
                <input type="submit" value="开始统计" class="btn" style="width:100%;padding:12px;">
            </form>
        </div>
    </div>
</body>
</html>