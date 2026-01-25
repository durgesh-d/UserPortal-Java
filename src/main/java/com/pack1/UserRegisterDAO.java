package com.pack1;

import java.sql.Connection;
import java.sql.PreparedStatement;

public class UserRegisterDAO
{
	public int insertRecord(UserBean u)
	{
		int rowCount = 0;
		try
		{
			Connection con = DBconnect.connect();
			PreparedStatement pstate = con.prepareStatement("INSERT INTO REGISTRATION VALUES(?,?,?,?,?,?)");
			pstate.setString(1, u.getU_name());
			pstate.setString(2, u.getPass());
			pstate.setString(3, u.getF_name());
			pstate.setString(4, u.getl_name());
			pstate.setString(5, u.getMail());
			pstate.setString(6, u.getPhone());
			
			rowCount = pstate.executeUpdate();
			
			
		}
		catch (Exception e)
		{
			e.printStackTrace();
		}
		return rowCount;
	}
}
