package com.day3.marks.model;
public class Student {
 private final String name,rollNumber; private final int javaMarks,dbmsMarks,webMarks;
 public Student(String name,String rollNumber,int javaMarks,int dbmsMarks,int webMarks){
  this.name=name;this.rollNumber=rollNumber;this.javaMarks=javaMarks;this.dbmsMarks=dbmsMarks;this.webMarks=webMarks;
 }
 public String getName(){return name;} public String getRollNumber(){return rollNumber;}
 public int getJavaMarks(){return javaMarks;} public int getDbmsMarks(){return dbmsMarks;} public int getWebMarks(){return webMarks;}
 public int getTotal(){return javaMarks+dbmsMarks+webMarks;} public double getPercentage(){return getTotal()/3.0;}
 public String getResult(){return javaMarks>=35&&dbmsMarks>=35&&webMarks>=35?"PASS":"FAIL";}
 public String getGrade(){if("FAIL".equals(getResult()))return "F";double p=getPercentage();if(p>=90)return "A+";if(p>=80)return "A";if(p>=70)return "B";if(p>=60)return "C";if(p>=50)return "D";return "E";}
}
