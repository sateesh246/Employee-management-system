package com.flm.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.flm.model.User;
import com.flm.utils.Constants;
import com.flm.utils.DBConnection;

public class UserDao {
	public void saveUser(User user){
		Connection connection;
		try {
			connection = DBConnection.getConnection();
		    PreparedStatement statement = connection.prepareStatement(Constants.INSERT_USER);
		    statement.setString(1, user.getEmail());
		    statement.setString(2, user.getPassword());
		    statement.executeUpdate();
		}catch (ClassNotFoundException | SQLException e) {
			e.printStackTrace();
		}
	}
	public boolean validateUser(User user) {
		try {
			Connection connection = DBConnection.getConnection();
			PreparedStatement statement = connection.prepareStatement(Constants.GET_USER);
			statement.setString(1, user.getEmail());
			ResultSet set = statement.executeQuery();
			String email=null;
			String password=null;
			while(set.next()) {
				email=set.getString(1);
				password=set.getString(2);
			}
		  return (user.getEmail().equals(email) && user.getPassword().equals(password));
		} catch (ClassNotFoundException | SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return false;
	}
	
}
