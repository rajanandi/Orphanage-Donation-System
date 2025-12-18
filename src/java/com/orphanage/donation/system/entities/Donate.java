/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.orphanage.donation.system.entities;
import java.sql.*;

public class Donate {
    private int did;
    private String dName;
    private String dEmail;
    private String dPhone;
    private String dLocation;
    private String dQuantity;
    private String dPic;
    private int catId;
    private int userId;

    public Donate() {
    }

    public Donate(int did, String dName, String dEmail, String dPhone, String dLocation, String dQuantity, String dPic, int catId, int userId) {
        this.did = did;
        this.dName = dName;
        this.dEmail = dEmail;
        this.dPhone = dPhone;
        this.dLocation = dLocation;
        this.dQuantity = dQuantity;
        this.dPic = dPic;
        this.catId = catId;
        this.userId = userId;
    }

    public Donate(String dName, String dEmail, String dPhone, String dLocation, String dQuantity, String dPic, int catId, int userId) {
        this.dName = dName;
        this.dEmail = dEmail;
        this.dPhone = dPhone;
        this.dLocation = dLocation;
        this.dQuantity = dQuantity;
        this.dPic = dPic;
        this.catId = catId;
        this.userId = userId;
    }

    

    public int getDid() {
        return did;
    }

    public void setDid(int did) {
        this.did = did;
    }

    public String getdName() {
        return dName;
    }

    public void setdName(String dName) {
        this.dName = dName;
    }

    public String getdEmail() {
        return dEmail;
    }

    public void setdEmail(String dEmail) {
        this.dEmail = dEmail;
    }

    public String getdPhone() {
        return dPhone;
    }

    public void setdPhone(String dPhone) {
        this.dPhone = dPhone;
    }

    public String getdLocation() {
        return dLocation;
    }

    public void setdLocation(String dLocation) {
        this.dLocation = dLocation;
    }
    
    public String getdQuantity() {
        return dQuantity;
    }

    public void setdQuantity(String dQuantity) {
        this.dQuantity = dQuantity;
    }

    public String getdPic() {
        return dPic;
    }

    public void setdPic(String dPic) {
        this.dPic = dPic;
    }

    public int getcatId() {
        return catId;
    }

    public void setcatId(int dcatId) {
        this.catId = dcatId;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }
    
    
    
}