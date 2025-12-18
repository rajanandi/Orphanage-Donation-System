/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.orphanage.donation.system.dao;
import com.orphanage.donation.system.entities.Category;
import com.orphanage.donation.system.entities.Donate;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class DonateDao {
    Connection con;

    public DonateDao(Connection con) {
        this.con = con;
    }
    
    public ArrayList<Category> getAllCategories(){
        ArrayList<Category> list=new ArrayList<>();
        
        try{
            
            String q="select * from categories";
            Statement st=this.con.createStatement();
            ResultSet set=st.executeQuery(q);
            while(set.next())
            {
                int cid=set.getInt("cid");
                String name=set.getString("name");
                String description=set.getString("description");
                Category c=new Category(cid, name, description);
                list.add(c);
            }
            
        }catch(Exception e){
            e.printStackTrace();
        }
        return list;
    }
    
    public boolean saveDonate(Donate d){
        boolean f=false;
        try{
            
            String q = "insert into donate(dName,dEmail,dPhone,dLocation,dQuantity,dPic,catId,userId) values(?,?,?,?,?,?,?,?)";
            PreparedStatement pstmt=con.prepareStatement(q);
            pstmt.setString(1,d.getdName());
            pstmt.setString(2, d.getdEmail());
            pstmt.setString(3, d.getdPhone());
            pstmt.setString(4, d.getdLocation());
            pstmt.setString(5, d.getdQuantity());
            pstmt.setString(6, d.getdPic());
            pstmt.setInt(7, d.getcatId());
            pstmt.setInt(8, d.getUserId());
            pstmt.executeUpdate();
            f = true;
            
            
            
        }catch(Exception e){
            e.printStackTrace();
        }
        
        
        return f;
    }
    
    
  
    //get all the donates
    public List<Donate> getAllDonates()
    {
        List<Donate> list=new ArrayList<>();
        //fetch all the donate
        try{
            
            PreparedStatement p=con.prepareStatement("select * from donate order by did desc");
            
            ResultSet set=p.executeQuery();
            
            while(set.next())
            {
                int did=set.getInt("did");
                String dName=set.getString("dName");
                String dEmail=set.getString("dEmail");
                String dPhone=set.getString("dPhone");
                String dLocation=set.getString("dLocation");
                String dQuantity=set.getString("dQuantity");
                String dPic=set.getString("dPic");
                int catId=set.getInt("catId");
                int userId=set.getInt("userId");
                Donate donate=new Donate(did, dName, dEmail, dPhone, dLocation, dQuantity, dPic, catId, userId);
                
                
                list.add(donate);
            }
            
        }catch(Exception e){
            e.printStackTrace();
        }
        return list;
    }
    
    public List<Donate> getDonateByCatId(int catId)
    {
        List<Donate> list=new ArrayList<>();
        //fetch all donate by id
        //fetch aa the donate
        try{
            
            PreparedStatement p=con.prepareStatement("select * from donate where catId=?");
            p.setInt(1,catId);
            
            ResultSet set=p.executeQuery();
            
            while(set.next())
            {
                int did=set.getInt("did");
                String dName=set.getString("dName");
                String dEmail=set.getString("dEmail");
                String dPhone=set.getString("dPhone");
                String dLocation=set.getString("dLocation");
                String dQuantity=set.getString("dQuantity");
                String dPic=set.getString("dPic");
                
                int userId=set.getInt("userId");
                Donate donate=new Donate(did, dName, dEmail, dPhone, dLocation, dQuantity, dPic, catId, userId);
                
                
                list.add(donate);
            }
            
        }catch(Exception e){
            e.printStackTrace();
        }
        return list;
    }
    
    public Donate getDonateByDonateId(int donateId)
    {
        Donate donate=null;
        String q="select * from donate where did=?";
        try{
        PreparedStatement p=this.con.prepareStatement(q);
        p.setInt(1, donateId);
        ResultSet set=p.executeQuery();
        if(set.next())
        {
            int did=set.getInt("did");
                String dName=set.getString("dName");
                String dEmail=set.getString("dEmail");
                String dPhone=set.getString("dPhone");
                String dLocation=set.getString("dLocation");
                String dQuantity=set.getString("dQuantity");
                String dPic=set.getString("dPic");
                int cid=set.getInt("catId");
                
                int userId=set.getInt("userId");
                 donate=new Donate(did, dName, dEmail, dPhone, dLocation, dQuantity, dPic, cid, userId);
           
             
            
        }
        }catch(Exception e){
            e.printStackTrace();
        }
        return donate;
    }

    public int getAllCategories(Category category) {
        throw new UnsupportedOperationException("Not supported yet."); // Generated from nbfs://nbhost/SystemFileSystem/Templates/Classes/Code/GeneratedMethodBody
    }
}
