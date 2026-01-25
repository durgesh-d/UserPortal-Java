package com.pack1;

import java.io.IOException;

import javax.servlet.ServletContext;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@SuppressWarnings("serial")
@WebServlet("/login")

public class UserLoginServlet extends HttpServlet
{
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException 
	{
		UserLoginDAO login = new UserLoginDAO();
		UserBean u = login.checkLogin(req.getParameter("username"), req.getParameter("pass"));
		
		if(u == null)
		{
			req.setAttribute("msg", "Invalid Login Credentials..");
			req.getRequestDispatcher("Register.jsp").forward(req, res);
			
		}
		else
		{
			ServletContext context = req.getServletContext();
			context.setAttribute("UserBean", u);
			Cookie c =  new Cookie("ck1",  u.getF_name());
			res.addCookie(c);
			req.getRequestDispatcher("Home.jsp").forward(req, res);
		}
		
	}
	
}
