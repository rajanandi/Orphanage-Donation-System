
package com.orphanage.donation.system.entities;
import java.sql.*;

public class User {
    private int userid;
    private String name;
    private String phone;
    private String email;
    private String password;
    private String gender;
    private String address;
    private String profile;
    private String type;
    

    public User(int userid, String name, String phone, String email, String password, String gender, String address, String type) {
        this.userid = userid;
        this.name = name;
        this.phone = phone;
        this.email = email;
        this.password = password;
        this.gender = gender;
        this.address = address;
        this.type = type;
        
    }
    
    public User() {
    }

    /**
     *
     * @param name
     * @param phone
     * @param email
     * @param password
     * @param gender
     * @param address
     */
    public User(String name, String phone, String email, String password, String gender, String address, String type) {
        this.name = name;
        this.phone = phone;
        this.email = email;
        this.password = password;
        this.gender = gender;
        this.address = address;
        this.type = type;
    }

   

    
  //  getters and setters

    public int getUserid() {
        return userid;
    }

    public void setUserid(int userid) {
        this.userid = userid;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }
    
     public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getGender() {
        return gender;
    }

    public void setGender(String gender) {
        this.gender = gender;
    }

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }

    public String getProfile() {
        return profile;
    }

    public void setProfile(String profile) {
        this.profile = profile;
    }

    public String getType() {
        return type;
    }

    public void setType(String type) {
        this.type = type;
    }

    

   
    
    

   
   

   
    
    
    
}
