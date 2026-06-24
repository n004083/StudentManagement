package com.example.dao;

import com.example.model.Teaching;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class TeachingDAO {
    public List<Teaching> getTeachingByTeacher(String teacherId) {
        List<Teaching> teachings = new ArrayList<>();
        String sql = "SELECT * FROM teaching WHERE teacher_id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, teacherId);
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    Teaching teaching = new Teaching();
                    teaching.setTeachingId(rs.getInt("teaching_id"));
                    teaching.setTeacherId(rs.getString("teacher_id"));
                    teaching.setSubjectId(rs.getString("subject_id"));
                    teaching.setClassId(rs.getString("class_id"));
                    teaching.setSemester(rs.getString("semester"));
                    teachings.add(teaching);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return teachings;
    }

    public List<Teaching> getTeachingByClass(String classId) {
        List<Teaching> teachings = new ArrayList<>();
        String sql = "SELECT * FROM teaching WHERE class_id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, classId);
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    Teaching teaching = new Teaching();
                    teaching.setTeachingId(rs.getInt("teaching_id"));
                    teaching.setTeacherId(rs.getString("teacher_id"));
                    teaching.setSubjectId(rs.getString("subject_id"));
                    teaching.setClassId(rs.getString("class_id"));
                    teaching.setSemester(rs.getString("semester"));
                    teachings.add(teaching);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return teachings;
    }
}