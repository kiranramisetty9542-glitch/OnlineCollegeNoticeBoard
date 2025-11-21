package com.college.model;

public class Student {
    private String name;
    private String email;
    private String rollno;
    private String password;

    // No-argument constructor
    public Student() {
    }

    // Parameterized constructor
    public Student(String name, String email, String rollno, String password) {
        this.name = name;
        this.email = email;
        this.rollno = rollno;
        this.password = password;
    }

    // Getters and Setters
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getRollno() { return rollno; }
    public void setRollno(String rollno) { this.rollno = rollno; }

    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }
}
