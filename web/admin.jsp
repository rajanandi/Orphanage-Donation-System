<%@page import="com.orphanage.donation.system.entities.Donate"%>
<%@page import="com.orphanage.donation.system.dao.UserDao"%>
<%@page import="com.orphanage.donation.system.dao.DonateDao"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.orphanage.donation.system.entities.Category"%>
<%@page import="java.util.List"%>
<%@page import="com.orphanage.donation.system.entities.User"%>
<%@page import="java.sql.*"%>

<%@page import="com.orphanage.donation.system.helper.ConnectionProvider" %>
<%
    User user = (User)session.getAttribute("currentUser");
    if(user==null)
    {
       
//        session.setAttribute("msg", "You are not logged in !! Login first");
        response.sendRedirect("login_page.jsp");
//        return;
    }
//    else
//    {
//        session.setAttribute("msg", "You are not admin ! Do not access this page");
//        response.sendRedirect("login_page.jsp");
//        return;
//    }
//    
    



%>
<%             DonateDao ddao=new DonateDao(ConnectionProvider.getConnection());
               List<Category>list=ddao.getAllCategories();
                %>
<%             DonateDao dddao=new DonateDao(ConnectionProvider.getConnection());
               List<Donate>list1=dddao.getAllDonates();
                %>
                <%             UserDao udao=new UserDao(ConnectionProvider.getConnection());
               List<User>list2=udao.getAllUsers();
                %>
                

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Admin Panel</title>
        
        
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.0.0/dist/css/bootstrap.min.css" integrity="sha384-Gn5384xqQ1aoWXA+058RXPxPg6fy4IWvTNh0E263XmFcJlSAwiGgFAW/dAiS6JXm" crossorigin="anonymous">
        <link href="css/mystyle.css" rel="stylesheet" type="text/css"/>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
        <style>
/*            body{
               clip-path: polygon(30% 0%, 70% 0%, 100% 0, 100% 90%, 66% 99%, 33% 93%, 0 100%, 0 0);
            }*/
/*body{
    background:url(img/orphanage.jpg);
    background-size: cover;
    background-attachment: fixed;

}*/

body{
    background:url(img/admin.jpg);
    background-size: cover;
    background-attachment: fixed;
}

.admin .card{
    border: 1px solid #673ab7;
}

.admin .card:hover{
    background: #e2e2e2;
    cursor: pointer;
}

        </style>
    </head>
    <body>
        <!--navbar start-->
        
        <nav class="navbar navbar-expand-lg navbar-dark primary-backgound">
     <a class="navbar-brand" href="index.jsp"> <span class="fa fa-universal-access"></span>  Donation</a>
  <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
    <span class="navbar-toggler-icon"></span>
  </button>

  <div class="collapse navbar-collapse" id="navbarSupportedContent">
    <ul class="navbar-nav mr-auto">
      <li class="nav-item active">
          <a class="nav-link" href="index.jsp"><span class="fa fa-home"></span>  Home <span class="sr-only">(current)</span></a>
      </li>
      <li class="nav-item">
          <a class="nav-link" href="#"><span class="fa fa-address-card-o"></span>  About Us</a>
      </li>
      <li class="nav-item">
          <a class="nav-link" href="#"><span class="fa fa-address-book"></span> Contact Us</a>
      </li>
      <li class="nav-item">
          <a class="nav-link" href="#" data-toggle="modal" data-target="#add-donate-modal" ><span class="fa fa-globe"></span> Donate </a>
      </li>
      
      
    </ul>
      
      <ul class="navbar-nav mr-right">
           <li class="nav-item">
          <a class="nav-link" href="#!"><span class="fa fa-user-circle"></span> <%= user.getName() %> </a>
      </li>
          
           <li class="nav-item">
          <a class="nav-link" href="LogoutServlet"><span class="fa fa-power-off"></span> Logout </a>
      </li>
      </ul>
          
      </ul>
    
  </div>
</nav>

        
        
        <!--navbar end-->
        
        <div class="container admin">
            <div class="row mt-3">
                <!--first col-->
                <div class="col-md-4">
                    
                    <!--first box-->
                   <a href="users.jsp"> <div  class="card">
                        <div class="card-body text-center">
                            <div class="container">
                                <img style="max-width: 125px;" class="img-fluid rounded-circle" src="img/team.png" alt="user_icon">
                            </div>
                            
                            <h1><%= list2.size() %></h1>
                            <h1 class="text-uppercase text-muted">Users</h1>
                        </div>
                    </div></a>
                    
                </div>
                <!--second col-->
                
                
                
                <div class="col-md-4">
                    
                   <a href="categories.jsp">  <div class="card">
                        <div class="card-body text-center">
                            <div class="container">
                                <img style="max-width: 125px;" class="img-fluid" src="img/list.png" alt="user_icon">
                            </div>
                            
                             <h1><%= list.size() %> </h1>
                             <h1 class="text-uppercase text-muted">Categories</h1>
                        </div>
                    </div></a>
                    
                </div>
                <!--third col-->
                <div class="col-md-4">
                    
                    <a href="donations.jsp"><div class="card">
                        <div class="card-body text-center">
                            <div class="container">
                                <img style="max-width: 125px;" class="img-fluid rounded-circle" src="img/heart.png" alt="user_icon">
                            </div>
                            
                            <h1><%= list1.size() %></h1>
                            <h1 class="text-uppercase text-muted">Donations</h1>
                        </div>
                    </div></a>
                    
                </div>
                
            </div>
            
            <!--second row-->
            
            <div class="row mt-3 ">
                <div class="col-md-6 mx-auto">
                    
                    
                    <div class="card" data-toggle="modal" data-target="#add-category-modal">
                        <div class="card-body text-center">
                            <div class="container">
                                <img style="max-width: 125px;" class="img-fluid rounded-circle" src="img/plus.png" alt="user_icon">
                            </div>
                            
                            <p class="mt-2">Click here to add new category.</p>
                            <h1 class="text-uppercase text-muted">Add Category</h1>
                        </div>
                    </div>
                    
                </div>

                </div>
            </div>
    </div>
            
        
        
        <!--add category modal-->
        


<!-- Modal -->
<div class="modal fade" id="add-category-modal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true">
  <div class="modal-dialog modal-lg" role="document">
    <div class="modal-content">
      <div class="modal-header primary-backgound text-white">
        <h5 class="modal-title" id="exampleModalLabel">Fill Category details</h5>
        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
          <span aria-hidden="true">&times;</span>
        </button>
      </div>
      <div class="modal-body">
          
          <form action="AddCategoryServlet" method="post">
              
              
              
              <div class="form-group">
                  <input type="text" class="form-control" name="name" placeholder="Enter name of the category" required />
              </div>
              
              <div class="form-group">
                  <textarea style="height: 350px;" class="form-control" placeholder="Enter category description" name="description" required></textarea>
              </div>
              
              <div class="container text-center">
                  <button class="btn btn-outline-primary">Add Category</button>
                  <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
              </div>
              
          </form>
              
          
        
      </div>
     
    </div>
  </div>
</div>

        <!--End add category modal-->
        
        <script src="https://code.jquery.com/jquery-3.2.1.slim.min.js" integrity="sha384-KJ3o2DKtIkvYIK3UENzmM7KCkRr/rE9/Qpg6aAZGJwFDMVNA/GpGFF93hXpG5KkN" crossorigin="anonymous"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.12.3/umd/popper.min.js" integrity="sha384-vFJXuSJphROIrBnz7yo7oB41mKfc8JzQZiCq4NCceLEaO4IHwicKwpJf9c9IpFgh" crossorigin="anonymous"></script>
<script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0-beta.2/js/bootstrap.min.js" integrity="sha384-alpBpkh1PFOepccYVYDB4do5UnbKysX5WZXm3XxPqe5iKTfUKjNkCk9SaVuEZflJ" crossorigin="anonymous"></script>

    </body>
</html>
