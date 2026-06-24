package com.example.model;

public class Subject {
    private String subjectId;
    private String subjectName;
    private int credit;
    private int hours;

    public Subject() {}

    public String getSubjectId() { return subjectId; }
    public void setSubjectId(String subjectId) { this.subjectId = subjectId; }
    public String getSubjectName() { return subjectName; }
    public void setSubjectName(String subjectName) { this.subjectName = subjectName; }
    public int getCredit() { return credit; }
    public void setCredit(int credit) { this.credit = credit; }
    public int getHours() { return hours; }
    public void setHours(int hours) { this.hours = hours; }
}