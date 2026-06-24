package com.example.servlet;

import com.example.dao.*;
import com.example.model.*;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class AdminServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null || user.getUserType() != 1) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");

        if ("students".equals(action)) {
            StudentDAO studentDAO = new StudentDAO();
            request.setAttribute("students", studentDAO.getAllStudents());
            request.getRequestDispatcher("admin_students.jsp").forward(request, response);

        } else if ("teachers".equals(action)) {
            TeacherDAO teacherDAO = new TeacherDAO();
            request.setAttribute("teachers", teacherDAO.getAllTeachers());
            request.getRequestDispatcher("admin_teachers.jsp").forward(request, response);

        } else if ("subjects".equals(action)) {
            SubjectDAO subjectDAO = new SubjectDAO();
            request.setAttribute("subjects", subjectDAO.getAllSubjects());
            request.getRequestDispatcher("admin_subjects.jsp").forward(request, response);

        } else if ("classes".equals(action)) {
            ClassesDAO classesDAO = new ClassesDAO();
            MajorDAO majorDAO = new MajorDAO();
            request.setAttribute("classes", classesDAO.getAllClasses());
            request.setAttribute("majors", majorDAO.getAllMajors());
            request.getRequestDispatcher("admin_classes.jsp").forward(request, response);

        } else if ("majors".equals(action)) {
            MajorDAO majorDAO = new MajorDAO();
            request.setAttribute("majors", majorDAO.getAllMajors());
            request.getRequestDispatcher("admin_majors.jsp").forward(request, response);

        } else if ("addStudent".equals(action)) {
            ClassesDAO classesDAO = new ClassesDAO();
            request.setAttribute("classes", classesDAO.getAllClasses());
            request.getRequestDispatcher("admin_add_student.jsp").forward(request, response);

        } else if ("addTeacher".equals(action)) {
            request.getRequestDispatcher("admin_add_teacher.jsp").forward(request, response);

        } else if ("addSubject".equals(action)) {
            request.getRequestDispatcher("admin_add_subject.jsp").forward(request, response);

        } else if ("scoreStatistics".equals(action)) {
            SubjectDAO subjectDAO = new SubjectDAO();
            ClassesDAO classesDAO = new ClassesDAO();
            request.setAttribute("subjects", subjectDAO.getAllSubjects());
            request.setAttribute("classes", classesDAO.getAllClasses());
            request.getRequestDispatcher("admin_score_statistics.jsp").forward(request, response);

        } else {
            response.sendRedirect("admin.jsp");
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null || user.getUserType() != 1) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");

        if ("saveStudent".equals(action)) {
            Student student = new Student();
            student.setStudentId(request.getParameter("studentId"));
            student.setName(request.getParameter("name"));
            student.setGender(request.getParameter("gender"));
            student.setClassId(request.getParameter("classId"));

            try {
                String birthdayStr = request.getParameter("birthday");
                Date birthday = new SimpleDateFormat("yyyy-MM-dd").parse(birthdayStr);
                student.setBirthday(birthday);
            } catch (Exception e) {
                e.printStackTrace();
            }

            StudentDAO studentDAO = new StudentDAO();
            studentDAO.addStudent(student);

            UserDAO userDAO = new UserDAO();

            response.sendRedirect("AdminServlet?action=students");

        } else if ("saveTeacher".equals(action)) {
            Teacher teacher = new Teacher();
            teacher.setTeacherId(request.getParameter("teacherId"));
            teacher.setName(request.getParameter("name"));
            teacher.setGender(request.getParameter("gender"));
            teacher.setTitle(request.getParameter("title"));

            TeacherDAO teacherDAO = new TeacherDAO();
            teacherDAO.addTeacher(teacher);

            response.sendRedirect("AdminServlet?action=teachers");

        } else if ("saveSubject".equals(action)) {
            Subject subject = new Subject();
            subject.setSubjectId(request.getParameter("subjectId"));
            subject.setSubjectName(request.getParameter("subjectName"));
            subject.setCredit(Integer.parseInt(request.getParameter("credit")));
            subject.setHours(Integer.parseInt(request.getParameter("hours")));

            SubjectDAO subjectDAO = new SubjectDAO();
            subjectDAO.addSubject(subject);

            response.sendRedirect("AdminServlet?action=subjects");

        } else if ("saveMajor".equals(action)) {
            Major major = new Major();
            major.setMajorId(request.getParameter("majorId"));
            major.setMajorName(request.getParameter("majorName"));

            MajorDAO majorDAO = new MajorDAO();
            majorDAO.addMajor(major);

            response.sendRedirect("AdminServlet?action=majors");

        } else if ("saveClass".equals(action)) {
            Classes classes = new Classes();
            classes.setClassId(request.getParameter("classId"));
            classes.setClassName(request.getParameter("className"));
            classes.setMajorId(request.getParameter("majorId"));

            ClassesDAO classesDAO = new ClassesDAO();
            classesDAO.addClass(classes);

            response.sendRedirect("AdminServlet?action=classes");

        } else if ("calculateStatistics".equals(action)) {
            String subjectId = request.getParameter("subjectId");
            String classId = request.getParameter("classId");

            ScoreDAO scoreDAO = new ScoreDAO();
            double average = scoreDAO.getAverageScore(subjectId, classId);

            int excellent = scoreDAO.getScoreCountInRange(subjectId, classId, 90, 101);
            int good = scoreDAO.getScoreCountInRange(subjectId, classId, 80, 90);
            int medium = scoreDAO.getScoreCountInRange(subjectId, classId, 70, 80);
            int pass = scoreDAO.getScoreCountInRange(subjectId, classId, 60, 70);
            int fail = scoreDAO.getScoreCountInRange(subjectId, classId, 0, 60);

            SubjectDAO subjectDAO = new SubjectDAO();
            ClassesDAO classesDAO = new ClassesDAO();

            request.setAttribute("subjectName", subjectDAO.getSubjectById(subjectId).getSubjectName());
            request.setAttribute("className", classesDAO.getClassById(classId).getClassName());
            request.setAttribute("average", String.format("%.2f", average));
            request.setAttribute("excellent", excellent);
            request.setAttribute("good", good);
            request.setAttribute("medium", medium);
            request.setAttribute("pass", pass);
            request.setAttribute("fail", fail);

            request.getRequestDispatcher("admin_score_result.jsp").forward(request, response);

        } else {
            response.sendRedirect("admin.jsp");
        }
    }
}