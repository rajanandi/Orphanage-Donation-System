/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.orphanage.donation.system.dao;
import com.orphanage.donation.system.entities.Donate;
import com.orphanage.donation.system.entities.User;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;


public class UserDao {
    private Connection con;

    public UserDao(Connection con) {
        this.con = con;
    }
    //get all the users
    public List<User> getAllUsers()
    {
        List<User> list=new ArrayList<>();
        //fetch all the donate
        try{
            
            PreparedStatement p=con.prepareStatement("select * from user");
            
            ResultSet set=p.executeQuery();
            
            while(set.next())
            {
                int userid=set.getInt("userid");
                String name=set.getString("name");
                String phone=set.getString("phone");
                String email=set.getString("email");
                String password=set.getString("password");
                String gender=set.getString("gender");
                String address=set.getString("address");
                String profile=set.getString("profile");
                int userId=set.getInt("userId");
                User user=new User(userid, name, phone, email, password, gender, address, profile);
                
                
                list.add(user);
            }
            
        }catch(Exception e){
            e.printStackTrace();
        }
        return list;
    }
    
    
    //method to insert user to data base:
    
    public boolean saveUser(User user)
    {
        boolean f=false;
        try
        {
            //user --> database
            
            String query="insert into user(name,phone,email,password,gender,address,type) values (?,?,?,?,?,?,?)";
            PreparedStatement pstmt=this.con.prepareStatement(query);
            pstmt.setString(1, user.getName());
            pstmt.setString(2, user.getPhone());
            pstmt.setString(3, user.getEmail());
            pstmt.setString(4, user.getPassword());
            pstmt.setString(5, user.getGender());
            pstmt.setString(6, user.getAddress());
            pstmt.setString(7, user.getType());
            
            
            pstmt.executeUpdate();
            f=true;
            
        }catch(Exception e)
        {
            e.printStackTrace();
        }
        return f;
        
    }
    
    //get user by useremail and userpassword;
    
    public User getUserByEmailAndPassword(String email, String password){
        User user = null;
        
        try{
            
            String query="select * from user where email =? and password=?";
            PreparedStatement pstmt=con.prepareStatement(query);
            pstmt.setString(1, email);
            pstmt.setString(2, password);
            
            ResultSet set=pstmt.executeQuery();
            
            if(set.next())
            {
                user=new User();
                // data from db
                String name=set.getString("name");
                // set to user object
                user.setName(name);
                
                
              
                user.setUserid(set.getInt("userid"));
                user.setEmail(set.getString("email"));
                user.setPassword(set.getString("password"));
                user.setPhone(set.getString("phone"));
                user.setGender(set.getString("gender"));
                user.setAddress(set.getString("address"));
                user.setProfile(set.getString("profile"));
                user.setType(set.getString("type"));
                
                
            }
                    
            
        }catch(Exception e){
            e.printStackTrace();
        }
        
        
        return user;
        
    }
    
    public boolean updateUser(User user){
        boolean f=false;
        try{
            
            String query="update user set name=? , email=? , password=? , gender=? ,address=? , profile=? , type=? where userid=?";
            PreparedStatement p=con.prepareStatement(query);
            p.setString(1, user.getName());
            p.setString(2, user.getEmail());
            p.setString(3, user.getPassword());
            p.setString(4, user.getGender());
            p.setString(5, user.getAddress());
            p.setString(6, user.getProfile());
            p.setString(7, user.getType());
            p.setInt(8, user.getUserid());
            
            p.executeUpdate();
            f=true;
            
        }catch(Exception e){
            e.printStackTrace();
            
        }
        return f;
    }
    
    public User getUserByUserId(int userid) throws SQLException
    {
        User user=null;
        try{
            String q="select * from user where userid=?";
        PreparedStatement ps=this.con.prepareStatement(q);
        ps.setInt(1, userid);
        ResultSet set=ps.executeQuery();
        if(set.next())
        {
             user=new User();
                // data from db
                String name=set.getString("name");
                // set to user object
                user.setName(name);
                
                
              
                user.setUserid(set.getInt("userid"));
                user.setEmail(set.getString("email"));
                user.setPassword(set.getString("password"));
                user.setPhone(set.getString("phone"));
                user.setGender(set.getString("gender"));
                user.setAddress(set.getString("address"));
                user.setProfile(set.getString("profile"));
                user.setType(set.getString("type"));
        }
        }catch(Exception e)
        {
            e.printStackTrace();
        }
        
        
        
        
        return user;
    }
}
