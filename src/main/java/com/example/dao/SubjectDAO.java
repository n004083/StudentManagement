package com.example.dao;

import com.example.model.Subject;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class SubjectDAO {
    public void addSubject(Subject subject) {
        String sql = "INSERT INTO subject (subject_id, subject_name, credit, hours) VALUES (?, ?, ?, ?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, subject.getSubjectId());
            pstmt.setString(2, subject.getSubjectName());
            pstmt.setInt(3, subject.getCredit());
            pstmt.setInt(4, subject.getHours());
            pstmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public List<Subject> getAllSubjects() {
        List<Subject> subjects = new ArrayList<>();
        String sql = "SELECT * FROM subject";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            while (rs.next()) {
                Subject subject = new Subject();
                subject.setSubjectId(rs.getString("subject_id"));
                subject.setSubjectName(rs.getString("subject_name"));
                subject.setCredit(rs.getInt("credit"));
                subject.setHours(rs.getInt("hours"));
                subjects.add(subject);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return subjects;
    }

    public Subject getSubjectById(String subjectId) {
        String sql = "SELECT * FROM subject WHERE subject_id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, subjectId);
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    Subject subject = new Subject();
                    subject.setSubjectId(rs.getString("subject_id"));
                    subject.setSubjectName(rs.getString("subject_name"));
                    subject.setCredit(rs.getInt("credit"));
                    subject.setHours(rs.getInt("hours"));
                    return subject;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
}