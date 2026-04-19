package com.demo.bt2;

public class Student {
    private String name;
    private double score;
    private String FullName;

    public Student(String name, double score, String fullName) {
        this.name = name;
        this.score = score;
        FullName = fullName;
    }

    public String getName() { return name; }
    public double getScore() { return score; }

    public String getFullName() {return FullName;
    }
}
