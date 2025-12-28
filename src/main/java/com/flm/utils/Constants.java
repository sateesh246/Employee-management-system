package com.flm.utils;

public class Constants {
	public static final String URL="jdbc:mysql://localhost:3306/webprojects";
	public static final String USERNAME="root";
	public static final String PASSWORD="root";
	public static final String INSERT_USER="INSERT INTO USERS VALUES(?,?)";
	public static final String GET_USER="SELECT * FROM USERS WHERE email=?";
	public static final String GET_ALL_EMPLOYEES="SELECT * FROM employees";
	public static final String GET_EMPLOYEE = "Select * from employees where empId=?";
	public static final String SAVE_EMPLOYEE="INSERT INTO EMPLOYEES(name,age,email,phone_number,salary) values(?,?,?,?,?)";
	public static final String UPDATE_EMPLOYEE = "UPDATE EMPLOYEES SET name=? , age=? , email=? , phone_number=?, salary=? WHERE empId=?";
	public static final String DELETE_EMPLOYEE = "DELETE FROM EMPLOYEES WHERE empId=?";
}
