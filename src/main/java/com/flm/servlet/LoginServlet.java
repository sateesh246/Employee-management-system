package com.flm.servlet;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import com.flm.dao.UserDao;
import com.flm.model.User;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String email = request.getParameter("email");
		String password = request.getParameter("password");
		User user=new User(email,password);
		UserDao userDao=new UserDao();
		boolean isValid=userDao.validateUser(user);
		if(isValid) {
			HttpSession session = request.getSession();
			session.setAttribute("email", user.getEmail());
			RequestDispatcher requestDispatcher = request.getRequestDispatcher("employees");
			requestDispatcher.forward(request,response);
		}
		else {
		RequestDispatcher requestDispatcher = request.getRequestDispatcher("index.html");
		requestDispatcher.forward(request,response);
		}

}
}
