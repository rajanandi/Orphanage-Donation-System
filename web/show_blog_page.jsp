<%@page import="com.orphanage.donation.system.dao.UserDao"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.orphanage.donation.system.entities.Category"%>
<%@page import="com.orphanage.donation.system.entities.Donate"%>
<%@page import="com.orphanage.donation.system.dao.DonateDao"%>
<%@page import="com.orphanage.donation.system.helper.ConnectionProvider"%>
<%@page import="com.orphanage.donation.system.entities.User"%>
<%@page errorPage="error_page.jsp" %>

<% 

User user=(User)session.getAttribute("currentUser");
if(user==null)
{
 response.sendRedirect("login_page.jsp");
}


%>

<%
    int donateId=Integer.parseInt(request.getParameter("donate_id"));
    DonateDao dd=new DonateDao(ConnectionProvider.getConnection());
    Donate d=dd.getDonateByDonateId(donateId);


%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title><%= d.getdName() %> || Orphanage Donation System </title>
         <!--css-->
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.0.0/dist/css/bootstrap.min.css" integrity="sha384-Gn5384xqQ1aoWXA+058RXPxPg6fy4IWvTNh0E263XmFcJlSAwiGgFAW/dAiS6JXm" crossorigin="anonymous">
        <link href="css/mystyle.css" rel="stylesheet" type="text/css"/>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
        <style>
/*            body{
               clip-path: polygon(30% 0%, 70% 0%, 100% 0, 100% 90%, 66% 99%, 33% 93%, 0 100%, 0 0);
            }*/
.donate-title{
    font-weight: 100;
    font-size: 30px;
}
.donate-name{
    
    font-size: 23px;
}
.donate-email{
    font-weight: 100;
    font-size: 20px;
}
.donate-phone{
    font-weight: 100;
    font-size: 20px;
}
.donate-location{
    font-weight: 100;
    font-size: 20px;
}
.donate-quantity{
    font-style: italic;
    font-size: 23px;
    font-weight: bold;
}
.row-user{
    border: 1px solid #e2e2e2;
    padding-top: 16px;
}

body{
    background:url(img/orphanage.jpg);
    background-size: cover;
    background-attachment: fixed;
}
        </style>
        
    </head>
    <body>
        
        
        <!--navbar-->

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
          <a class="nav-link" href="#!" data-toggle="modal" data-target="#profile-modal" ><span class="fa fa-user-circle"></span> <%= user.getName() %> </a>
      </li>
          
           <li class="nav-item">
          <a class="nav-link" href="LogoutServlet"><span class="fa fa-power-off"></span> Logout </a>
      </li>
      </ul>
          
      </ul>
    
  </div>
</nav>

<!--end of navbar-->
        
        
<!--main content of body-->        


<div class="container">
    <div class="row my-4">
        <div class="col-md-6 offset-md-3">
            <div class="card">
                <div class="card-header primary-backgound text-white">
                    <h4 class="donate-title">Please contact to the donar by email or phone given below to receive the item. </h4>
                </div>
                <div class="card-body ">
                    
                    <img class="card-img-top my-2" src="blog_pics/<%= d.getdPic() %>" alt="Card image cap" >
                    
                    <div class="row my-3 row-user">
                        <div class="col-md-8">
                            <% UserDao ud=new UserDao(ConnectionProvider.getConnection()); %>
                            <p class="donate-name"><a href="#"><%= ud.getUserByUserId(d.getUserId()).getName() %></a> has donated : </p>
                        </div>
                        <div class="col-md-4">
                            <p class="donate-quantity"> <%= d.getdQuantity() %> </p>
                        </div>
                    </div>
                    <p class="donate-email">Email : <%= d.getdEmail() %></p>
                    
                    <br>
                    <p class="donate-phone">Phone No : <%= d.getdPhone() %></p>
                    <br>
                   
                    <div class="donate-location"
                    <pre>Address : <%= d.getdLocation() %></pre>
                    </div>
                    
                </div>
                <div class="card-footer primary-backgound">
<!--                       <a href="show_blog_page.jsp?donate_id=<%= d.getDid() %>" class="btn btn-outline-light btn-sm">Receive</a>-->
                </div>
            </div>
        </div>
    </div>
</div>


<!--end main content  of body-->
        
        
<!--profile modal-->



<!-- Modal -->
<div class="modal fade" id="profile-modal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true">
  <div class="modal-dialog" role="document">
    <div class="modal-content">
      <div class="modal-header primary-backgound text-white text-center">
        <h5 class="modal-title" id="exampleModalLabel"> Orphanage Donation</h5>
        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
          <span aria-hidden="true">&times;</span>
        </button>
      </div>
      <div class="modal-body">
          <div class="container text-center">
              <img src="pics/<%= user.getProfile() %>" class="img-fluid" style="border-radius:50%;max-width: 150px;">
              <br>
              <h5 class="modal-title mt-3" id="exampleModalLabel"> <%= user.getName() %></h5>
              
              <!--//details-->
              
              <div id="profile-details">
              <table class="table">
  
  <tbody>
    <tr>
      <th scope="row">ID :</th>
      <td> <%= user.getUserid() %></td>
     
    </tr>
    <tr>
      <th scope="row">Email :</th>
      <td> <%= user.getEmail() %></td>
     
    </tr>
    <tr>
      <th scope="row">Password :</th>
      <td> <%= user.getPassword()%></td>
      
    </tr>
    
    <tr>
      <th scope="row">Gender :</th>
      <td> <%= user.getGender() %></td>
      
    </tr>
     <tr>
      <th scope="row">Address :</th>
      <td> <%= user.getAddress()%></td>
      
    </tr>
  </tbody>
</table>
              </div>
      
      <!--profile edit-->
      
      <div id="profile-edit" style="display: none;">
          <h3 class="mt-2">Please Edit Carefully</h3>
          <form action="EditServlet" method="post" enctype="multipart/form-data">
              <table class="table">
                  <tr>
                      <td>ID :</td>
                      <td><%= user.getUserid() %></td>
                  </tr>
                   
                  <tr>
                      <td>Name :</td>
                      <td> <input type="text" class="form-control" name="user_name" value="<%= user.getName() %>"></td>
                  </tr>
                   <tr>
                      <td>Email :</td>
                      <td> <input type="email" class="form-control" name="user_email" value="<%= user.getEmail() %>"></td>
                   </tr>
                   <tr>
                      <td>Password :</td>
                      <td> <input type="password" class="form-control" name="user_password" value="<%= user.getPassword() %>"></td>
                   </tr>
                    <tr>
                      <td>Gender :</td>
                      <td> <%= user.getGender().toUpperCase() %></td>
                   </tr>
                    <tr>
                      <td>Address :</td>
                      <td>
                          <textarea rows="5" class="form-control" name="user_address" ><%= user.getAddress() %>
                          </textarea>
                      </td>
                   </tr>
                   <tr>
                      <td>New Profile:</td>
                      <td>
                          <input type="file" name="image" class="form-control">
                      </td>
                   </tr>
              </table>
                          
                          <div class="container">
                              <button type="submit" class="btn btn-outline-primary">Save</button>
                          </div>
              
          </form>
      </div>
              
          </div>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
        <button id="edit-profile-button" type="button" class="btn btn-primary">Edit</button>
      </div>
    </div>
  </div>
</div>

<!--end of profile modal-->

<!--add donate modal-->



<!-- Modal -->
<div class="modal fade" id="add-donate-modal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true">
  <div class="modal-dialog" role="document">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title" id="exampleModalLabel">Provide the donation details..</h5>
        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
          <span aria-hidden="true">&times;</span>
        </button>
      </div>
      <div class="modal-body">
        
          <form id="add-donate-form" action="AddDonateServlet" method="post">
              
              <div class="form-group">
                  <select class="form-group" name="cid">
                      <option selected disabled>---Select Category---</option>
                      
                      <%
                      DonateDao donated=new DonateDao(ConnectionProvider.getConnection());
                      ArrayList<Category> list=donated.getAllCategories();
                      for(Category c:list){
                      %>
                      <option value="<%= c.getCid() %>"><%= c.getName() %></option>
                      <%
                       }    
                      %>

                  </select>
                  
              </div>
              
              <div class="form-group">
                  <input name="dName" type="text" placeholder="Enter your name" class="form-control"/>
              </div>
              
              <div class="form-group">
                  <input name="dEmail" type="email" placeholder="Email" class="form-control"/>
              </div>
              
              <div class="form-group">
                  <input name="dPhone" type="text" placeholder="Phone" class="form-control"/>
              </div>
              
              <div class="form-group">
                  <textarea name="dLocation" type="text" placeholder="Location" class="form-control"></textarea>
              </div>
              
              <div class="form-group">
                  <input name="dQuantity" type="text" placeholder="Quantity of Donations" class="form-control"/>
              </div>
              
              <div class="form-group">
                  <label>Donation pics</label>
                  <br>
                  <input type="file" name="pic" >
              </div>
              
                      <div class="container text-center">
                          <button type="submit" class="btn btn-outline-primary">Done</button>
                          
                      </div>
          </form>
          
      </div>
     
    </div>
  </div>
</div>


<!--END add donate modal-->
       
 <!--javascripts-->
        <script
           src="https://code.jquery.com/jquery-3.6.3.min.js"
           integrity="sha256-pvPw+upLPUjgMXY0G+8O0xUf+/Im1MZjXxxgOcBQBXU="
        crossorigin="anonymous"></script>
        <script src="https://cdn.jsdelivr.net/npm/popper.js@1.12.9/dist/umd/popper.min.js" integrity="sha384-ApNbgh9B+Y1QKtv3Rn7W3mgPxhU9K/ScQsAP7hUibX39j7fakFPskvXusvfa0b4Q" crossorigin="anonymous"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.0.0/dist/js/bootstrap.min.js" integrity="sha384-JZR6Spejh4U02d8jOt6vLEHfe/JQGiRRSQQxSfFWpi1MquVdAyjUar5+76PVCmYl" crossorigin="anonymous"></script>
        <script src="https://cdnjs.cloudflare.com/ajax/libs/sweetalert/2.1.2/sweetalert.min.js"></script>
        <script src="js/myjs.js" type="text/javascript"></script>
        <script>
            $(document).ready(function(){
                let editStatus=false;
                
                $('#edit-profile-button').click(function()
                {
                 
                 if (editStatus == false)
                 {
                     $("#profile-details").hide()
                     
                     $("#profile-edit").show();
                     editStatus = true;
                     $(this).text("Back")
                 }else
                 {
                      $("#profile-details").show()
                     
                     $("#profile-edit").hide();
                     editStatus = false;
                     $(this).text("Edit")
                 }
                 
                })
            })
        </script>
        <!--now add donate js-->
        <script>
            $(document).ready(function(e){
               //
               $("#add-donate-form").on("submit",function(event){
                   //this code gets called when form is submitted....
                    event.preventDefault();
                   console.log("you have clicked on submit..")
                   
                   let form=new FormData(this);
                   
                   //now requesting to server
                   $.ajax({
                       url: "AddDonateServlet",
                       type: 'POST',
                       data: form,
                       success: function (data, textStatus, jqXHR){
                           //success ..
                           console.log(data);
                           if(data.trim()=='done')
                           {
                               swal("Good job!", "saved successfully", "success");
                           }else{
                               swal("Error!!", "Something went wrong try again...", "error");
                           }
                       },
                        error: function (jqXHR, textStatus, errorThrown){
                           //error..
                            swal("Error!!", "Something went wrong try again...", "error");
                       },
                       
                       processData: false,
                       contentType: false
                   })
               })
                  
            })
        </script>
    </body>
</html>
