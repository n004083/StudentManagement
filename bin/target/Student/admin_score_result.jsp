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
<title>成绩统计结果</title>
<style>
    body { font-family: Arial, sans-serif; margin: 0; padding: 0; }
    .header { background: #333; color: white; padding: 15px 20px; }
    .header h1 { margin: 0; }
    .content { padding: 20px; }
    .back { margin-bottom: 15px; }
    .result { background: #f5f5f5; padding: 20px; border-radius: 8px; margin-bottom: 20px; }
    .chart-bar { height: 30px; background: #4CAF50; margin-bottom: 5px; color: white; padding-left: 10px; line-height: 30px; }
    .excellent { background: #f44336; }
    .good { background: #FF9800; }
    .medium { background: #FFC107; }
    .pass { background: #8BC34A; }
    .fail { background: #9E9E9E; }
</style>
</head>
<body>
    <div class="header">
        <h1>高校教学管理系统 - 成绩统计结果</h1>
    </div>
    <div class="content">
        <div class="back"><a href="AdminServlet?action=scoreStatistics">返回统计查询</a></div>
        <div class="result">
            <h3><%= request.getAttribute("subjectName") %> - <%= request.getAttribute("className") %></h3>
            <p><strong>平均分：</strong><%= request.getAttribute("average") %></p>
            <h4>分数段分布：</h4>
            <div class="chart-bar excellent">90-100分：<%= request.getAttribute("excellent") %>人</div>
            <div class="chart-bar good">80-89分：<%= request.getAttribute("good") %>人</div>
            <div class="chart-bar medium">70-79分：<%= request.getAttribute("medium") %>人</div>
            <div class="chart-bar pass">60-69分：<%= request.getAttribute("pass") %>人</div>
            <div class="chart-bar fail">0-59分：<%= request.getAttribute("fail") %>人</div>
        </div>
    </div>
</body>
</html>