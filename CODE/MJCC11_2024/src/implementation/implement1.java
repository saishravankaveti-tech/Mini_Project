package implementation;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import dbconnection.DBConnect;

import bean.FileInfo;
import bean.Ownreg1;
import interfaces.inter1;

public class implement1 implements inter1 {
	
	
	
	Connection con=null;
	PreparedStatement ps=null;
	

	public int fileupload(FileInfo bean) {
		// TODO Auto-generated method stub
		int i=1;
		try {
		    con=DBConnect.getConnect();
			ps=con.prepareStatement("insert into uploadfile values(?,?,?,?,?,?,?)");
			
			ps.setString(1, bean.getOnme());
			ps.setString(2, bean.getFilename());
			ps.setString(3, bean.getType());
			ps.setDouble(4, bean.getSize());
			ps.setString(5, bean.getFilecontent());
			ps.setString(6, bean.getEncryptedcontent());
			ps.setString(7, bean.getKey());
			
			i=ps.executeUpdate();
			
		} catch (Exception e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return i;
		
	}


	public int ownreginsert(Ownreg1 b) {
		// TODO Auto-generated method stub
		int i=0;
		try {
		    con=DBConnect.getConnect();
			ps=con.prepareStatement("insert into ownerreg values(?,?,?,?,?)");
			
			ps.setString(1, b.getOname());
			ps.setString(2, b.getPasswd());
			ps.setString(3, b.getConfirm());
			ps.setString(4, b.getGender());
			ps.setString(5, b.getAddress());
			
			
			i=ps.executeUpdate();
		
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		return i;
	}


	public int userreginsert(Ownreg1 b) {
		// TODO Auto-generated method stub
		int i=0;
		try {
		    con=DBConnect.getConnect();
			ps=con.prepareStatement("insert into userreg values(?,?,?,?,?,?,?,'invalid')");
			
			ps.setString(1, b.getUname());
			ps.setString(2, b.getPasswd());
			ps.setString(3, b.getConfirm());
			ps.setString(4, b.getGender());
			ps.setString(5, b.getAddress());
			ps.setString(6, b.getPkey());
			ps.setString(7, b.getSkey());
			
			i=ps.executeUpdate();
		
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		return i;
	}
	

}
