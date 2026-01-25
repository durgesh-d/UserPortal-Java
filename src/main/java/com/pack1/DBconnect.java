
package com.pack1;

	import java.sql.Connection;
	import java.sql.DriverManager;

	public class DBconnect
	{
		public static Connection con = null;
		
		private DBconnect()
		{
			
		}
		
		static
		{
			try
			{
				Class.forName("oracle.jdbc.OracleDriver");
				con = DriverManager.getConnection(DBinfo.Dburl, DBinfo.Dbname, DBinfo.Dbpass);
				
			} 
			catch (Exception e)
			{
				e.printStackTrace();
			}
		}
		
		public static Connection connect()
		{
			return con;
		}

	}


