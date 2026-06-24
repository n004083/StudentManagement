<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.example.model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || user.getUserType() != 1) {
        response.sendRedirect("login.jsp");
        return;
    }
    User editUser = (User) request.getAttribute("editUser");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>编辑用户 - 管理员</title>
<style>
    body { font-family: Arial, sans-serif; margin: 0; padding: 0; background: #fff5f5; }
    .header { background: linear-gradient(135deg, #dc3545, #b02a37); color: white; padding: 15px 20px; }
    .header h1 { margin: 0; }
    .content { padding: 20px; }
    .form-container { max-width: 400px; margin: 0 auto; background: white; padding: 30px; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
    label { display: block; margin-bottom: 8px; color: #333; }
    input, select { width: 100%; padding: 10px; margin-bottom: 15px; border: 1px solid #ddd; border-radius: 4px; }
    .btn { background: #dc3545; color: white; border: none; padding: 10px 20px; border-radius: 4px; cursor: pointer; width: 100%; }
    .btn:hover { background: #b02a37; }
    h2 { color: #dc3545; text-align: center; }
</style>
</head>
<body>
    <div class="header">
        <h1>高校教学管理系统 - 管理员</h1>
    </div>
    <div class="content">
        <div class="form-container">
            <h2>编辑用户</h2>
            <form action="AdminServlet?action=updateUser" method="post">
                <label>用户名:</label><input type="text" name="userId" value="<%= editUser.getUsername() %>" readonly>
                <label>密码:</label><input type="password" name="password" value="<%= editUser.getPassword() %>" required>
                <label>用户类型:</label>
                <select name="userType">
                    <option value="1" <%= editUser.getUserType() == 1 ? "selected" : "" %>>管理员</option>
                    <option value="2" <%= editUser.getUserType() == 2 ? "selected" : "" %>>教师</option>
                    <option value="3" <%= editUser.getUserType() == 3 ? "selected" : "" %>>学生</option>
                    <option value="4" <%= editUser.getUserType() == 4 ? "selected" : "" %>>教务员</option>
                </select>
                <input type="submit" value="保存" class="btn">
            </form>
        </div>
    </div>
</body>
</html>