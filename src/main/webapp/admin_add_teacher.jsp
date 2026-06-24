<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.example.model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || user.getUserType() != 1) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>添加教师</title>
<style>
    body { font-family: Arial, sans-serif; margin: 0; padding: 0; background: #fff5f5; }
    .header { background: linear-gradient(135deg, #dc3545, #b02a37); color: white; padding: 15px 20px; box-shadow: 0 2px 10px rgba(220, 53, 69, 0.3); }
    .header h1 { margin: 0; }
    .content { padding: 20px; }
    .back { margin-bottom: 15px; }
    .form-group { margin-bottom: 15px; }
    .form-group label { display: block; margin-bottom: 5px; }
    .form-group input, .form-group select { width: 300px; padding: 8px; border: 1px solid #ddd; border-radius: 4px; }
    .btn { padding: 8px 20px; background: #dc3545; color: white; border: none; border-radius: 4px; cursor: pointer; }
    .btn:hover { background: #b02a37; }
</style>
</head>
<body>
    <div class="header">
        <h1>高校教学管理系统 - 添加教师</h1>
    </div>
    <div class="content">
        <div class="back"><a href="AdminServlet?action=teachers">返回教师列表</a></div>
        <form action="AdminServlet?action=saveTeacher" method="post">
            <div class="form-group"><label>工号</label><input type="text" name="teacherId" required></div>
            <div class="form-group"><label>姓名</label><input type="text" name="name" required></div>
            <div class="form-group"><label>性别</label><select name="gender"><option value="男">男</option><option value="女">女</option></select></div>
            <div class="form-group"><label>职称</label><input type="text" name="title" required></div>
            <button type="submit" class="btn">保存</button>
        </form>
    </div>
</body>
</html>