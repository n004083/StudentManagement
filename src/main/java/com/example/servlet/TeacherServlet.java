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

public class TeacherServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null || user.getUserType() != 2) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");
        String teacherId = user.getUsername();

        if ("schedule".equals(action)) {
            TeachingDAO teachingDAO = new TeachingDAO();
            SubjectDAO subjectDAO = new SubjectDAO();
            ClassesDAO classesDAO = new ClassesDAO();

            List<Teaching> teachings = teachingDAO.getTeachingByTeacher(teacherId);
            request.setAttribute("teachings", teachings);
            request.setAttribute("subjectDAO", subjectDAO);
            request.setAttribute("classesDAO", classesDAO);

            request.getRequestDispatcher("teacher_schedule.jsp").forward(request, response);

        } else if ("students".equals(action)) {
            String classId = request.getParameter("classId");
            StudentDAO studentDAO = new StudentDAO();
            ClassesDAO classesDAO = new ClassesDAO();

            request.setAttribute("students", studentDAO.getStudentsByClass(classId));
            request.setAttribute("className", classesDAO.getClassById(classId).getClassName());

            request.getRequestDispatcher("teacher_students.jsp").forward(request, response);

        } else if ("inputScore".equals(action)) {
            String subjectId = request.getParameter("subjectId");
            String classId = request.getParameter("classId");

            StudentDAO studentDAO = new StudentDAO();
            SubjectDAO subjectDAO = new SubjectDAO();
            ClassesDAO classesDAO = new ClassesDAO();

            request.setAttribute("students", studentDAO.getStudentsByClass(classId));
            request.setAttribute("subjectName", subjectDAO.getSubjectById(subjectId).getSubjectName());
            request.setAttribute("className", classesDAO.getClassById(classId).getClassName());
            request.setAttribute("subjectId", subjectId);

            request.getRequestDispatcher("teacher_input_score.jsp").forward(request, response);

        } else {
            response.sendRedirect("teacher.jsp");
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null || user.getUserType() != 2) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");

        if ("saveScore".equals(action)) {
            String subjectId = request.getParameter("subjectId");
            String[] studentIds = request.getParameterValues("studentId");
            String[] scores = request.getParameterValues("score");

            ScoreDAO scoreDAO = new ScoreDAO();

            for (int i = 0; i < studentIds.length; i++) {
                Score score = new Score();
                score.setStudentId(studentIds[i]);
                score.setSubjectId(subjectId);
                score.setScore(Double.parseDouble(scores[i]));
                score.setSemester("2023-2024第一学期");

                scoreDAO.addScore(score);
            }

            response.sendRedirect("teacher.jsp");
        } else {
            response.sendRedirect("teacher.jsp");
        }
    }
}