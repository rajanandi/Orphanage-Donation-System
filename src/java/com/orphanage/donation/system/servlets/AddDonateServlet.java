/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.orphanage.donation.system.servlets;

import com.orphanage.donation.system.dao.DonateDao;
import com.orphanage.donation.system.entities.Donate;
import com.orphanage.donation.system.entities.User;
import com.orphanage.donation.system.helper.ConnectionProvider;
import com.orphanage.donation.system.helper.Helper;
import java.io.File;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

/**
 *
 * @author nandi
 */
@MultipartConfig
public class AddDonateServlet extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            
            int cid=Integer.parseInt(request.getParameter("cid"));
            String dName=request.getParameter("dName");
            String dEmail=request.getParameter("dEmail");
            String dPhone=request.getParameter("dPhone");
            String dLocation=request.getParameter("dLocation");
            String dQuantity=request.getParameter("dQuantity");
            Part part=request.getPart("pic");
//            getting current user id
            HttpSession session = request.getSession();
            User user =(User) session.getAttribute("currentUser");
            
            
//            out.println("your name is " + dName);
//            out.println(part.getSubmittedFileName());
            
            Donate d=new Donate(dName, dEmail, dPhone, dLocation, dQuantity, part.getSubmittedFileName(), cid, user.getUserid());
            DonateDao dao=new DonateDao(ConnectionProvider.getConnection());
            if(dao.saveDonate(d))
            {
                out.println("done");
                String path=request.getRealPath("/") + "blog_pics" + File.separator + part.getSubmittedFileName();
                Helper.saveFile(part.getInputStream(), path);

            }else
            {
                out.println("error");
            }
            
           
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
