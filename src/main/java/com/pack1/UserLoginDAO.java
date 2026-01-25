package com.pack1;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class UserLoginDAO 
{
	public UserBean checkLogin(String u_name, String pass)
	{
		UserBean u = null;
		
		try 
		{
			Connection con = DBconnect.connect();
			PreparedStatement pstate =  con.prepareStatement("SELECT * FROM REGISTRATION WHERE USERNAME = ? AND PASSWORD = ?");
			pstate.setString(1, u_name);
			pstate.setString(2, pass);
			
			ResultSet res = pstate.executeQuery();
			
			while(res.next())
			{
				u = new UserBean();
				
				u.setU_name(res.getString(1));
				u.setPass(res.getString(2));
				u.setF_name(res.getString(3));
				u.setl_name(res.getString(4));
				u.setMail(res.getString(5));
				u.setPhone(res.getString(6));
			}
		} 
		catch (Exception e)
		{
			e.printStackTrace();
		}
		
		return u;
		
	}

}
