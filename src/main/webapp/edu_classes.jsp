<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.example.model.User" %>
<%@ page import="com.example.model.Classes" %>
<%@ page import="com.example.model.Major" %>
<%@ page import="java.util.List" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || user.getUserType() != 4) {
        response.sendRedirect("login.jsp");
        return;
    }
    List<Classes> classes = (List<Classes>) request.getAttribute("classes");
    List<Major> majors = (List<Major>) request.getAttribute("majors");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>班级管理 - 教务员</title>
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
    .form-inline { display: inline; margin-left: 20px; }
    .form-inline input, .form-inline select { padding: 6px; margin-right: 10px; }
</style>
</head>
<body>
    <div class="header">
        <h1>高校教学管理系统 - 教务员</h1>
        <div class="logout"><a href="login.jsp">退出登录</a></div>
    </div>
    <div class="content">
        <a href="edu.jsp" class="btn">返回首页</a>
        <h2>班级管理</h2>
        <form action="EduServlet?action=saveClass" method="post" class="form-inline">
            <input type="text" name="classId" placeholder="班级号" required>
            <input type="text" name="className" placeholder="班级名" required>
            <select name="majorId">
                <% for (Major m : majors) { %>
                <option value="<%= m.getMajorId() %>"><%= m.getMajorName() %></option>
                <% } %>
            </select>
            <input type="submit" value="添加班级" class="btn">
        </form>
        <table>
            <tr><th>班级号</th><th>班级名</th><th>所属专业</th></tr>
            <% for (Classes c : classes) { %>
            <tr>
                <td><%= c.getClassId() %></td>
                <td><%= c.getClassName() %></td>
                <td><%= c.getMajorId() %></td>
            </tr>
            <% } %>
        </table>
    </div>
</body>
</html>