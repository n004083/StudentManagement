<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.example.model.User" %>
<%@ page import="com.example.model.Classes" %>
<%@ page import="java.util.List" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || user.getUserType() != 4) {
        response.sendRedirect("login.jsp");
        return;
    }
    List<Classes> classes = (List<Classes>) request.getAttribute("classes");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>添加学生 - 教务员</title>
<style>
    body { font-family: Arial, sans-serif; margin: 0; padding: 0; background: #fffaf0; }
    .header { background: linear-gradient(135deg, #fd7e14, #e67211); color: white; padding: 15px 20px; }
    .header h1 { margin: 0; }
    .content { padding: 20px; }
    .form-container { max-width: 400px; margin: 0 auto; background: white; padding: 30px; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
    label { display: block; margin-bottom: 8px; color: #333; }
    input, select { width: 100%; padding: 10px; margin-bottom: 15px; border: 1px solid #ddd; border-radius: 4px; }
    .btn { background: #fd7e14; color: white; border: none; padding: 10px 20px; border-radius: 4px; cursor: pointer; width: 100%; }
    .btn:hover { background: #e67211; }
    h2 { color: #fd7e14; text-align: center; }
</style>
</head>
<body>
    <div class="header">
        <h1>高校教学管理系统 - 教务员</h1>
    </div>
    <div class="content">
        <div class="form-container">
            <h2>添加学生</h2>
            <form action="EduServlet?action=saveStudent" method="post">
                <label>学号:</label><input type="text" name="studentId" required>
                <label>姓名:</label><input type="text" name="name" required>
                <label>性别:</label>
                <select name="gender">
                    <option value="男">男</option>
                    <option value="女">女</option>
                </select>
                <label>生日:</label><input type="date" name="birthday">
                <label>班级:</label>
                <select name="classId">
                    <% for (Classes c : classes) { %>
                    <option value="<%= c.getClassId() %>"><%= c.getClassName() %></option>
                    <% } %>
                </select>
                <input type="submit" value="保存" class="btn">
            </form>
        </div>
    </div>
</body>
</html>