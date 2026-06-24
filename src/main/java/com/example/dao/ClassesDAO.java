package com.example.dao;

import com.example.model.Classes;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ClassesDAO {
    public void addClass(Classes classes) {
        String sql = "INSERT INTO classes (class_id, class_name, major_id) VALUES (?, ?, ?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, classes.getClassId());
            pstmt.setString(2, classes.getClassName());
            pstmt.setString(3, classes.getMajorId());
            pstmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public List<Classes> getAllClasses() {
        List<Classes> classesList = new ArrayList<>();
        String sql = "SELECT * FROM classes";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            while (rs.next()) {
                Classes classes = new Classes();
                classes.setClassId(rs.getString("class_id"));
                classes.setClassName(rs.getString("class_name"));
                classes.setMajorId(rs.getString("major_id"));
                classesList.add(classes);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return classesList;
    }

    public Classes getClassById(String classId) {
        String sql = "SELECT * FROM classes WHERE class_id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, classId);
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    Classes classes = new Classes();
                    classes.setClassId(rs.getString("class_id"));
                    classes.setClassName(rs.getString("class_name"));
                    classes.setMajorId(rs.getString("major_id"));
                    return classes;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
}