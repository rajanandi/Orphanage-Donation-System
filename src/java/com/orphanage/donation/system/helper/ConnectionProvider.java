
package com.orphanage.donation.system.helper;
import com.mysql.cj.Session;
import java.sql.*;


public class ConnectionProvider {
    private static Connection con;
    public static Connection getConnection()
    {
        try
        {
            if(con == null)
            {
                  //driver class load
            
            Class.forName("com.mysql.jdbc.Driver");
            
            //create a connection..
            con=DriverManager.getConnection("jdbc:mysql://localhost:3306/ODS","root","Rajesh@123");
            
            }
          
        }catch(Exception e)
        {
            e.printStackTrace();
        }
        return con;
    }

    Session getSession() {
        throw new UnsupportedOperationException("Not supported yet."); // Generated from nbfs://nbhost/SystemFileSystem/Templates/Classes/Code/GeneratedMethodBody
    }

    void close() {
        throw new UnsupportedOperationException("Not supported yet."); // Generated from nbfs://nbhost/SystemFileSystem/Templates/Classes/Code/GeneratedMethodBody
    }
    
}
