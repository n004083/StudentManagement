<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.example.model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || user.getUserType() != 1) {
        response.sendRedirect("login.jsp");
        return;
    }
    String subjectName = (String) request.getAttribute("subjectName");
    String className = (String) request.getAttribute("className");
    String average = (String) request.getAttribute("average");
    int excellent = Integer.parseInt(request.getAttribute("excellent").toString());
    int good = Integer.parseInt(request.getAttribute("good").toString());
    int medium = Integer.parseInt(request.getAttribute("medium").toString());
    int pass = Integer.parseInt(request.getAttribute("pass").toString());
    int fail = Integer.parseInt(request.getAttribute("fail").toString());
    int total = excellent + good + medium + pass + fail;
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>成绩统计结果</title>
<script src="https://cdn.jsdelivr.net/npm/chart.js@3.9.1/dist/chart.min.js"></script>
<style>
    body { font-family: Arial, sans-serif; margin: 0; padding: 0; background: #fff5f5; }
    .header { background: linear-gradient(135deg, #dc3545, #b02a37); color: white; padding: 15px 20px; box-shadow: 0 2px 10px rgba(220, 53, 69, 0.3); }
    .header h1 { margin: 0; }
    .content { padding: 20px; }
    .back { margin-bottom: 15px; }
    .result { background: white; padding: 20px; border-radius: 10px; margin-bottom: 20px; box-shadow: 0 2px 8px rgba(0,0,0,0.08); }
    .stats-grid { display: grid; grid-template-columns: repeat(2, 1fr); gap: 20px; margin-bottom: 20px; }
    .stat-card { background: #fff5f5; padding: 15px; border-radius: 8px; text-align: center; }
    .stat-card strong { font-size: 24px; color: #dc3545; }
    .charts-grid { display: grid; grid-template-columns: repeat(2, 1fr); gap: 30px; }
    .chart-container { background: white; padding: 20px; border-radius: 10px; box-shadow: 0 2px 8px rgba(0,0,0,0.08); height: 350px; }
    .chart-container h4 { margin-top: 0; color: #dc3545; }
    .chart-canvas { width: 100% !important; height: 280px !important; }
    table { width: 100%; border-collapse: collapse; margin-top: 15px; }
    table, th, td { border: 1px solid #ddd; }
    th, td { padding: 10px; text-align: center; }
    th { background: #dc3545; color: white; }
    .excellent-row { background: #fee2e2; }
    .good-row { background: #ffedd5; }
    .medium-row { background: #fef3c7; }
    .pass-row { background: #dcfce7; }
    .fail-row { background: #e5e7eb; }
</style>
</head>
<body>
    <div class="header">
        <h1>高校教学管理系统 - 成绩统计结果</h1>
    </div>
    <div class="content">
        <div class="back"><a href="AdminServlet?action=scoreStatistics">返回统计查询</a></div>
        <div class="result">
            <h3><%= subjectName %> - <%= className %></h3>
            <div class="stats-grid">
                <div class="stat-card">
                    <div>总人数</div>
                    <strong><%= total %></strong>
                </div>
                <div class="stat-card">
                    <div>平均分</div>
                    <strong><%= average %></strong>
                </div>
                <div class="stat-card">
                    <div>及格率</div>
                    <strong><%= total > 0 ? String.format("%.1f", (excellent + good + medium + pass) * 100.0 / total) : "0" %>%</strong>
                </div>
                <div class="stat-card">
                    <div>优秀率</div>
                    <strong><%= total > 0 ? String.format("%.1f", excellent * 100.0 / total) : "0" %>%</strong>
                </div>
            </div>
        </div>
        <div class="charts-grid">
            <div class="chart-container">
                <h4>分数段分布（扇形图）</h4>
                <canvas id="pieChart" class="chart-canvas"></canvas>
            </div>
            <div class="chart-container">
                <h4>分数段人数（柱状图）</h4>
                <canvas id="barChart" class="chart-canvas"></canvas>
            </div>
        </div>
        <div class="result">
            <h4>分数段详细统计</h4>
            <table>
                <tr><th>分数段</th><th>人数</th><th>占比</th></tr>
                <tr class="excellent-row"><td>90-100分（优秀）</td><td><%= excellent %></td><td><%= total > 0 ? String.format("%.1f", excellent * 100.0 / total) : "0" %>%</td></tr>
                <tr class="good-row"><td>80-89分（良好）</td><td><%= good %></td><td><%= total > 0 ? String.format("%.1f", good * 100.0 / total) : "0" %>%</td></tr>
                <tr class="medium-row"><td>70-79分（中等）</td><td><%= medium %></td><td><%= total > 0 ? String.format("%.1f", medium * 100.0 / total) : "0" %>%</td></tr>
                <tr class="pass-row"><td>60-69分（及格）</td><td><%= pass %></td><td><%= total > 0 ? String.format("%.1f", pass * 100.0 / total) : "0" %>%</td></tr>
                <tr class="fail-row"><td>0-59分（不及格）</td><td><%= fail %></td><td><%= total > 0 ? String.format("%.1f", fail * 100.0 / total) : "0" %>%</td></tr>
            </table>
        </div>
    </div>
    <script type="text/javascript">
        window.onload = function() {
            try {
                var pieCtx = document.getElementById('pieChart');
                if (pieCtx) {
                    var pieChart = new Chart(pieCtx.getContext('2d'), {
                        type: 'pie',
                        data: {
                            labels: ['90-100分（优秀）', '80-89分（良好）', '70-79分（中等）', '60-69分（及格）', '0-59分（不及格）'],
                            datasets: [{
                                data: [<%= excellent %>, <%= good %>, <%= medium %>, <%= pass %>, <%= fail %>],
                                backgroundColor: ['#dc3545', '#fd7e14', '#ffc107', '#28a745', '#6c757d'],
                                borderColor: ['#b02a37', '#e67700', '#e6b800', '#1e7e34', '#5a6268'],
                                borderWidth: 2
                            }]
                        },
                        options: {
                            responsive: true,
                            maintainAspectRatio: false,
                            plugins: {
                                legend: {
                                    position: 'bottom',
                                    labels: {
                                        padding: 10,
                                        font: { size: 11 }
                                    }
                                },
                                tooltip: {
                                    callbacks: {
                                        label: function(context) {
                                            var total = context.dataset.data.reduce(function(a, b) { return a + b; }, 0);
                                            var percentage = total > 0 ? Math.round((context.raw / total) * 100) : 0;
                                            return context.label + ': ' + context.raw + '人 (' + percentage + '%)';
                                        }
                                    }
                                }
                            }
                        }
                    });
                }
            } catch(e) {
                console.error('Pie chart error:', e);
            }
            try {
                var barCtx = document.getElementById('barChart');
                if (barCtx) {
                    var barChart = new Chart(barCtx.getContext('2d'), {
                        type: 'bar',
                        data: {
                            labels: ['优秀', '良好', '中等', '及格', '不及格'],
                            datasets: [{
                                label: '人数',
                                data: [<%= excellent %>, <%= good %>, <%= medium %>, <%= pass %>, <%= fail %>],
                                backgroundColor: ['#dc3545', '#fd7e14', '#ffc107', '#28a745', '#6c757d'],
                                borderColor: ['#b02a37', '#e67700', '#e6b800', '#1e7e34', '#5a6268'],
                                borderWidth: 2,
                                borderRadius: 6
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
                                legend: { display: false },
                                tooltip: {
                                    callbacks: {
                                        label: function(context) {
                                            return '人数: ' + context.raw + '人';
                                        }
                                    }
                                }
                            }
                        }
                    });
                }
            } catch(e) {
                console.error('Bar chart error:', e);
            }
        };
    </script>
</body>
</html>