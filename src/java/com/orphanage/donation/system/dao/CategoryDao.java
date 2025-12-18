/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.orphanage.donation.system.dao;

import com.orphanage.donation.system.entities.Category;
import com.orphanage.donation.system.entities.Donate;
import java.sql.Connection;
import java.sql.PreparedStatement;

/**
 *
 * @author nandi
 */
public class CategoryDao {
    private Connection con;

    public CategoryDao(Connection con) {
        this.con = con;
    }
    
    public boolean saveCategory(Category c){
        boolean f=false;
        try{
            
            String q = "insert into categories(name,description) values(?,?)";
            PreparedStatement pstmt=con.prepareStatement(q);
            pstmt.setString(1,c.getName());
            pstmt.setString(2, c.getDescription());
            
            pstmt.executeUpdate();
            f = true;
            
            
            
        }catch(Exception e){
            e.printStackTrace();
        }
        
        
        return f;
    }
    
    
    
}
