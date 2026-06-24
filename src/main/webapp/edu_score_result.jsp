<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.example.model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || user.getUserType() != 4) {
        response.sendRedirect("login.jsp");
        return;
    }
    String subjectName = (String) request.getAttribute("subjectName");
    String className = (String) request.getAttribute("className");
    String average = (String) request.getAttribute("average");
    int excellent = (Integer) request.getAttribute("excellent");
    int good = (Integer) request.getAttribute("good");
    int medium = (Integer) request.getAttribute("medium");
    int pass = (Integer) request.getAttribute("pass");
    int fail = (Integer) request.getAttribute("fail");
    int total = excellent + good + medium + pass + fail;
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>成绩统计结果 - 教务员</title>
<script src="https://cdn.jsdelivr.net/npm/chart.js@3.9.1/dist/chart.min.js"></script>
<style>
    body { font-family: Arial, sans-serif; margin: 0; padding: 0; background: #fffaf0; }
    .header { background: linear-gradient(135deg, #fd7e14, #e67211); color: white; padding: 15px 20px; box-shadow: 0 2px 10px rgba(253, 126, 20, 0.3); }
    .header h1 { margin: 0; }
    .header .logout { float: right; margin-top: 5px; }
    .header .logout a { color: white; text-decoration: none; padding: 6px 12px; background: rgba(255,255,255,0.2); border-radius: 4px; }
    .content { padding: 20px; }
    .btn { background: #fd7e14; color: white; border: none; padding: 8px 16px; border-radius: 4px; cursor: pointer; text-decoration: none; display: inline-block; }
    .btn:hover { background: #e67211; }
    .stats-container { max-width: 900px; margin: 0 auto; }
    .info-card { background: white; padding: 20px; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); margin-bottom: 20px; }
    .info-card h2 { color: #fd7e14; margin-top: 0; }
    .info-row { display: flex; justify-content: space-between; padding: 10px 0; border-bottom: 1px solid #eee; }
    .info-row:last-child { border-bottom: none; }
    .info-label { color: #666; }
    .info-value { font-weight: bold; color: #333; }
    .average-value { font-size: 36px; color: #fd7e14; font-weight: bold; }
    .chart-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 20px; margin-bottom: 20px; }
    .chart-card { background: white; padding: 20px; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
    .chart-card h3 { color: #fd7e14; margin-top: 0; text-align: center; }
    .chart-container { height: 350px; position: relative; }
    table { width: 100%; border-collapse: collapse; margin-top: 15px; }
    th, td { border: 1px solid #ddd; padding: 12px; text-align: center; }
    th { background: #fffaf0; color: #fd7e14; }
    .excellent { color: #28a745; }
    .good { color: #17a2b8; }
    .medium { color: #ffc107; }
    .pass { color: #fd7e14; }
    .fail { color: #dc3545; }
</style>
</head>
<body>
    <div class="header">
        <h1>高校教学管理系统 - 教务员</h1>
        <div class="logout"><a href="login.jsp">退出登录</a></div>
    </div>
    <div class="content">
        <div class="stats-container">
            <a href="EduServlet?action=scoreStatistics" class="btn">返回统计选择</a>
            <a href="edu.jsp" class="btn">返回首页</a>
            
            <div class="info-card">
                <h2>成绩统计结果</h2>
                <div class="info-row">
                    <span class="info-label">课程名称:</span>
                    <span class="info-value"><%= subjectName %></span>
                </div>
                <div class="info-row">
                    <span class="info-label">班级名称:</span>
                    <span class="info-value"><%= className %></span>
                </div>
                <div class="info-row">
                    <span class="info-label">参加考试人数:</span>
                    <span class="info-value"><%= total %> 人</span>
                </div>
                <div class="info-row">
                    <span class="info-label">平均分:</span>
                    <span class="average-value"><%= average %></span>
                </div>
            </div>

            <div class="info-card">
                <h2>分数段统计</h2>
                <table>
                    <tr>
                        <th>分数段</th>
                        <th>人数</th>
                        <th>占比</th>
                        <th>等级</th>
                    </tr>
                    <tr>
                        <td class="excellent">90-100分</td>
                        <td><%= excellent %></td>
                        <td><%= total > 0 ? String.format("%.1f", (double)excellent/total*100) : "0.0" %>%</td>
                        <td class="excellent">优秀</td>
                    </tr>
                    <tr>
                        <td class="good">80-89分</td>
                        <td><%= good %></td>
                        <td><%= total > 0 ? String.format("%.1f", (double)good/total*100) : "0.0" %>%</td>
                        <td class="good">良好</td>
                    </tr>
                    <tr>
                        <td class="medium">70-79分</td>
                        <td><%= medium %></td>
                        <td><%= total > 0 ? String.format("%.1f", (double)medium/total*100) : "0.0" %>%</td>
                        <td class="medium">中等</td>
                    </tr>
                    <tr>
                        <td class="pass">60-69分</td>
                        <td><%= pass %></td>
                        <td><%= total > 0 ? String.format("%.1f", (double)pass/total*100) : "0.0" %>%</td>
                        <td class="pass">及格</td>
                    </tr>
                    <tr>
                        <td class="fail">0-59分</td>
                        <td><%= fail %></td>
                        <td><%= total > 0 ? String.format("%.1f", (double)fail/total*100) : "0.0" %>%</td>
                        <td class="fail">不及格</td>
                    </tr>
                </table>
            </div>

            <div class="chart-grid">
                <div class="chart-card">
                    <h3>成绩分布饼图</h3>
                    <div class="chart-container">
                        <canvas id="pieChart"></canvas>
                    </div>
                </div>
                <div class="chart-card">
                    <h3>成绩分布柱状图</h3>
                    <div class="chart-container">
                        <canvas id="barChart"></canvas>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script>
        window.onload = function() {
            try {
                var excellent = <%= excellent %>;
                var good = <%= good %>;
                var medium = <%= medium %>;
                var pass = <%= pass %>;
                var fail = <%= fail %>;

                var labels = ['优秀(90-100)', '良好(80-89)', '中等(70-79)', '及格(60-69)', '不及格(0-59)'];
                var data = [excellent, good, medium, pass, fail];
                var colors = ['#28a745', '#17a2b8', '#ffc107', '#fd7e14', '#dc3545'];

                // 饼图
                var pieCtx = document.getElementById('pieChart');
                if (pieCtx) {
                    new Chart(pieCtx, {
                        type: 'pie',
                        data: {
                            labels: labels,
                            datasets: [{
                                data: data,
                                backgroundColor: colors,
                                borderWidth: 2,
                                borderColor: '#fff'
                            }]
                        },
                        options: {
                            responsive: true,
                            maintainAspectRatio: false,
                            plugins: {
                                legend: {
                                    position: 'bottom',
                                    labels: { padding: 15 }
                                }
                            }
                        }
                    });
                }

                // 柱状图
                var barCtx = document.getElementById('barChart');
                if (barCtx) {
                    new Chart(barCtx, {
                        type: 'bar',
                        data: {
                            labels: labels,
                            datasets: [{
                                label: '人数',
                                data: data,
                                backgroundColor: colors,
                                borderWidth: 1
                            }]
                        },
                        options: {
                            responsive: true,
                            maintainAspectRatio: false,
                            scales: {
                                y: {
                                    beginAtZero: true,
                                    ticks: { stepSize: 1 }
                                }
                            },
                            plugins: {
                                legend: { display: false }
                            }
                        }
                    });
                }
            } catch (e) {
                console.error('图表初始化失败:', e);
            }
        };
    </script>
</body>
</html>