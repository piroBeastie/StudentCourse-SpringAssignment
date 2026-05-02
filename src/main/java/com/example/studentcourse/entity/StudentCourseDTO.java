package com.example.studentcourse.entity;

public class StudentCourseDTO {
    private String studentName;
    private String email;
    private Integer age;
    private String courseName;
    private String courseCode;
    private String department;
    private Integer credits;

    public StudentCourseDTO(String studentName, String email, Integer age,
                             String courseName, String courseCode, String department, Integer credits) {
        this.studentName = studentName;
        this.email = email;
        this.age = age;
        this.courseName = courseName;
        this.courseCode = courseCode;
        this.department = department;
        this.credits = credits;
    }

    public String getStudentName() { return studentName; }
    public void setStudentName(String studentName) { this.studentName = studentName; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public Integer getAge() { return age; }
    public void setAge(Integer age) { this.age = age; }

    public String getCourseName() { return courseName; }
    public void setCourseName(String courseName) { this.courseName = courseName; }

    public String getCourseCode() { return courseCode; }
    public void setCourseCode(String courseCode) { this.courseCode = courseCode; }

    public String getDepartment() { return department; }
    public void setDepartment(String department) { this.department = department; }

    public Integer getCredits() { return credits; }
    public void setCredits(Integer credits) { this.credits = credits; }
}
