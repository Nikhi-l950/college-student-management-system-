package com.univ.controller;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.univ.daoimpl.UserInfoDaoImpl;
import com.univ.pojo.UserInfo;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

		UserInfo u = new UserInfo();
		u.setUsername(request.getParameter("username"));
		u.setPassword(request.getParameter("password"));

		String target="";
		UserInfoDaoImpl daoimp = new UserInfoDaoImpl();
		if(daoimp.checkUserCredential(u))
		{
			HttpSession session = request.getSession(false);
			if(session!=null)
			{
				session.invalidate();
			}
			session = request.getSession(true);
			target = "/index.jsp";
			request.setAttribute("msg", "Welcome To Universal Informatics");
			session.setAttribute("username", u.getUsername());
			request.setAttribute("username", u.getUsername());
		}
		else
		{
			target = "/login.jsp";
			request.setAttribute("msg", "Invalid Username / Password");
		}
		
		RequestDispatcher rd = 
		getServletContext().getRequestDispatcher(target);
		rd.forward(request, response);

	}

}
