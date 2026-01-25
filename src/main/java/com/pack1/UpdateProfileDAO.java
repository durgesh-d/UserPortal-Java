package com.pack1;

import java.sql.Connection;
import java.sql.PreparedStatement;

public class UpdateProfileDAO 
{
	public int updateData(UserBean u)
	{
		int rowCount = 0;
		
		try
		{
			Connection con = DBconnect.connect();
			PreparedStatement pstate = con.prepareStatement("UPDATE REGISTRATION SET FIRSTNAME = ?, LASTNAME =?, MAILID = ?, PHONE = ? WHERE USERNAME = ?");
			pstate.setString(1, u.getF_name());
			pstate.setString(2, u.getl_name());
			pstate.setString(3, u.getMail());
			pstate.setString(4, u.getPhone());
			pstate.setString(5, u.getU_name());
			
			rowCount = pstate.executeUpdate();
		}
		catch (Exception e)
		{
			e.printStackTrace();
		}
		return rowCount;
	}
}
