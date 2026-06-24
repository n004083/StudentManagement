package com.example.servlet;

import com.example.dao.*;
import com.example.model.*;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

public class StudentServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null || user.getUserType() != 3) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");
        String studentId = user.getUsername();

        if ("courses".equals(action)) {
            StudentDAO studentDAO = new StudentDAO();
            Student student = studentDAO.getAllStudents().stream()
                    .filter(s -> s.getStudentId().equals(studentId))
                    .findFirst().orElse(null);

            if (student != null) {
                String classId = student.getClassId();
                TeachingDAO teachingDAO = new TeachingDAO();
                SubjectDAO subjectDAO = new SubjectDAO();
                TeacherDAO teacherDAO = new TeacherDAO();

                request.setAttribute("classId", classId);
                request.setAttribute("teachingDAO", teachingDAO);
                request.setAttribute("subjectDAO", subjectDAO);
                request.setAttribute("teacherDAO", teacherDAO);
            }

            request.getRequestDispatcher("student_courses.jsp").forward(request, response);

        } else if ("scores".equals(action)) {
            ScoreDAO scoreDAO = new ScoreDAO();
            SubjectDAO subjectDAO = new SubjectDAO();

            List<Score> scores = scoreDAO.getScoresByStudent(studentId);
            request.setAttribute("scores", scores);
            request.setAttribute("subjectDAO", subjectDAO);

            request.getRequestDispatcher("student_scores.jsp").forward(request, response);

        } else {
            response.sendRedirect("student.jsp");
        }
    }
}