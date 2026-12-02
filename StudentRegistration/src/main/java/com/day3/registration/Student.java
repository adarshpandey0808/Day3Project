package com.day3.registration;
public class Student {
 private final String name, rollNumber, email, course, phone;
 public Student(String name,String rollNumber,String email,String course,String phone){
  this.name=name;this.rollNumber=rollNumber;this.email=email;this.course=course;this.phone=phone;
 }
 public String getName(){return name;} public String getRollNumber(){return rollNumber;}
 public String getEmail(){return email;} public String getCourse(){return course;} public String getPhone(){return phone;}
}
