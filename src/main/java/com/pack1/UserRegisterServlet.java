package com.pack1;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@SuppressWarnings("serial")
@WebServlet("/reg")

public class UserRegisterServlet extends HttpServlet
{
	protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException
	{
		UserBean u1 = new UserBean();
		
		u1.setU_name(req.getParameter("username"));
		u1.setPass(req.getParameter("pass"));
		u1.setF_name(req.getParameter("fname"));
		u1.setl_name(req.getParameter("lname"));
		u1.setMail(req.getParameter("mail"));
		u1.setPhone(req.getParameter("phone"));
		
		UserRegisterDAO dao_obj = new UserRegisterDAO();
		
		int rowCount = dao_obj.insertRecord(u1);
		if(rowCount == 0)
		{
			
			req.setAttribute("msg", "Record Not Inserted");
			RequestDispatcher rd = req.getRequestDispatcher("Register.jsp");
			rd.forward(req, res);
			
		}
		else
		{
			req.setAttribute("msg", "Record Inserted SuccessFully");
			RequestDispatcher rd = req.getRequestDispatcher("Register.jsp");
			rd.forward(req, res);
			
			
		}
		
	}
	
}
