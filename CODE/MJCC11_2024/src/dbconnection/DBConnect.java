package dbconnection;

import java.sql.DriverManager;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;


public class DBConnect {
	public static Connection con;
	public static Connection getConnect()
	{
		try{
			Class.forName("com.mysql.jdbc.Driver");
			con=DriverManager.getConnection("jdbc:mysql://localhost:3306/MJCC03_2020","root","root");
			
		}catch(Exception e){
		
		e.printStackTrace();
		
		}
		return con;
		
	}
	
	public int updateS(String s) throws SQLException{
		int i=0;
		String invalid="valid";
		Connection	con=DBConnect.getConnect();
		Statement st=con.createStatement();
		String query="UPDATE  userreg  SET status='"+invalid+"' WHERE username='"+s+"'";
		System.out.println("catabbbbbbbbbbbbbbbbbbb");
		i=st.executeUpdate(query);	

	return i;
	}
	
	public ArrayList selectUser() throws SQLException{
		ArrayList al= new ArrayList();
		String valid="invalid";
		Connection	con=DBConnect.getConnect();
		Statement st=con.createStatement();
		String query="select * from userreg where status='"+valid+"'";
		System.out.println("catabbbbbbbbbbbbbbbbbbb");
		ResultSet rs=st.executeQuery(query);
		while(rs.next()){
			String name=rs.getString(1);
			String pwd=rs.getString(2);
			String uadd=rs.getString(5);
			String status=rs.getString(8);
			al.add(name);
			al.add(pwd);
			al.add(uadd);
			al.add(status);
		}
		
		
		return al;
		
	}

}
