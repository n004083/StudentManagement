package com.example.dao;

import com.example.model.Score;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ScoreDAO {
    public void addScore(Score score) {
        String sql = "INSERT INTO score (student_id, subject_id, score, semester) VALUES (?, ?, ?, ?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, score.getStudentId());
            pstmt.setString(2, score.getSubjectId());
            pstmt.setDouble(3, score.getScore());
            pstmt.setString(4, score.getSemester());
            pstmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void updateScore(Score score) {
        String sql = "UPDATE score SET score = ? WHERE student_id = ? AND subject_id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setDouble(1, score.getScore());
            pstmt.setString(2, score.getStudentId());
            pstmt.setString(3, score.getSubjectId());
            pstmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public List<Score> getScoresByStudent(String studentId) {
        List<Score> scores = new ArrayList<>();
        String sql = "SELECT * FROM score WHERE student_id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, studentId);
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    Score score = new Score();
                    score.setScoreId(rs.getInt("score_id"));
                    score.setStudentId(rs.getString("student_id"));
                    score.setSubjectId(rs.getString("subject_id"));
                    score.setScore(rs.getDouble("score"));
                    score.setSemester(rs.getString("semester"));
                    scores.add(score);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return scores;
    }

    public List<Score> getScoresBySubjectAndClass(String subjectId, String classId) {
        List<Score> scores = new ArrayList<>();
        String sql = "SELECT s.* FROM score s JOIN student st ON s.student_id = st.student_id WHERE s.subject_id = ? AND st.class_id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, subjectId);
            pstmt.setString(2, classId);
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    Score score = new Score();
                    score.setScoreId(rs.getInt("score_id"));
                    score.setStudentId(rs.getString("student_id"));
                    score.setSubjectId(rs.getString("subject_id"));
                    score.setScore(rs.getDouble("score"));
                    score.setSemester(rs.getString("semester"));
                    scores.add(score);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return scores;
    }

    public Double getAverageScore(String subjectId, String classId) {
        String sql = "SELECT AVG(s.score) FROM score s JOIN student st ON s.student_id = st.student_id WHERE s.subject_id = ? AND st.class_id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, subjectId);
            pstmt.setString(2, classId);
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getDouble(1);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0.0;
    }

    public int getScoreCountInRange(String subjectId, String classId, double min, double max) {
        String sql = "SELECT COUNT(*) FROM score s JOIN student st ON s.student_id = st.student_id WHERE s.subject_id = ? AND st.class_id = ? AND s.score >= ? AND s.score < ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, subjectId);
            pstmt.setString(2, classId);
            pstmt.setDouble(3, min);
            pstmt.setDouble(4, max);
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public List<Score> getAllScores() {
        List<Score> scores = new ArrayList<>();
        String sql = "SELECT * FROM score";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            while (rs.next()) {
                Score score = new Score();
                score.setScoreId(rs.getInt("score_id"));
                score.setStudentId(rs.getString("student_id"));
                score.setSubjectId(rs.getString("subject_id"));
                score.setScore(rs.getDouble("score"));
                score.setSemester(rs.getString("semester"));
                scores.add(score);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return scores;
    }
}