package com.example.model;

public class Teaching {
    private int teachingId;
    private String teacherId;
    private String subjectId;
    private String classId;
    private String semester;

    public Teaching() {}

    public int getTeachingId() { return teachingId; }
    public void setTeachingId(int teachingId) { this.teachingId = teachingId; }
    public String getTeacherId() { return teacherId; }
    public void setTeacherId(String teacherId) { this.teacherId = teacherId; }
    public String getSubjectId() { return subjectId; }
    public void setSubjectId(String subjectId) { this.subjectId = subjectId; }
    public String getClassId() { return classId; }
    public void setClassId(String classId) { this.classId = classId; }
    public String getSemester() { return semester; }
    public void setSemester(String semester) { this.semester = semester; }
}