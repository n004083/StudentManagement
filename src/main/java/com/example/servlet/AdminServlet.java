package com.example.servlet;

import com.example.dao.UserDAO;
import com.example.model.User;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

public class AdminServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null || user.getUserType() != 1) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");

        if ("users".equals(action)) {
            UserDAO userDAO = new UserDAO();
            request.setAttribute("users", userDAO.getAllUsers());
            request.getRequestDispatcher("admin_users.jsp").forward(request, response);

        } else if ("addUser".equals(action)) {
            request.getRequestDispatcher("admin_add_user.jsp").forward(request, response);

        } else if ("editUser".equals(action)) {
            String userId = request.getParameter("userId");
            UserDAO userDAO = new UserDAO();
            List<User> users = userDAO.getAllUsers();
            User editUser = null;
            for (User u : users) {
                if (u.getUsername().equals(userId)) {
                    editUser = u;
                    break;
                }
            }
            request.setAttribute("editUser", editUser);
            request.getRequestDispatcher("admin_edit_user.jsp").forward(request, response);

        } else if ("deleteUser".equals(action)) {
            String userId = request.getParameter("userId");
            UserDAO userDAO = new UserDAO();
            userDAO.deleteUser(userId);
            response.sendRedirect("AdminServlet?action=users");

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

        if ("saveUser".equals(action)) {
            String userId = request.getParameter("userId");
            String password = request.getParameter("password");
            int userType = Integer.parseInt(request.getParameter("userType"));

            UserDAO userDAO = new UserDAO();
            userDAO.addUser(userId, password, userType);

            response.sendRedirect("AdminServlet?action=users");

        } else if ("updateUser".equals(action)) {
            String userId = request.getParameter("userId");
            String password = request.getParameter("password");
            int userType = Integer.parseInt(request.getParameter("userType"));

            User u = new User(userId, password, userType);
            UserDAO userDAO = new UserDAO();
            userDAO.updateUser(u);

            response.sendRedirect("AdminServlet?action=users");

        } else {
            response.sendRedirect("admin.jsp");
        }
    }
}