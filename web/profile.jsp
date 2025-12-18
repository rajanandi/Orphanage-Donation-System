<%@page import="java.util.ArrayList"%>
<%@page import="com.orphanage.donation.system.entities.Category"%>
<%@page import="com.orphanage.donation.system.dao.DonateDao"%>
<%@page import="com.orphanage.donation.system.helper.ConnectionProvider"%>
<%@page import="com.orphanage.donation.system.entities.Message"%>
<%@page import="com.orphanage.donation.system.entities.User"%>
<%@page errorPage="error_page.jsp" %>
<% 

User user=(User)session.getAttribute("currentUser");
if(user==null)
{
 response.sendRedirect("login_page.jsp");
}


%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        
         <!--css-->
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.0.0/dist/css/bootstrap.min.css" integrity="sha384-Gn5384xqQ1aoWXA+058RXPxPg6fy4IWvTNh0E263XmFcJlSAwiGgFAW/dAiS6JXm" crossorigin="anonymous">
        <link href="css/mystyle.css" rel="stylesheet" type="text/css"/>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
        <style>
/*            body{
               clip-path: polygon(30% 0%, 70% 0%, 100% 0, 100% 90%, 66% 99%, 33% 93%, 0 100%, 0 0);
            }*/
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
          
      
    
  </div>
</nav>

<!--end of navbar-->

  <%
                            Message m=(Message)session.getAttribute("msg");
                            if(m!=null)
                            {
                                %>
                                <div class="alert <%= m.getCssClass() %>" role="alert">
                                    <%= m.getContent() %>
                                </div>
                                <%
                                    session.removeAttribute("msg");
                            }
                                
                            
                            %>
                            
<!--main body of the page-->      

<main>
    <div class="container">
        <div class="row mt-4">
            <!--first col-->
            <div class="col-md-4">
                <!--categories-->
                <div class="list-group">
                    <a href="#" onclick="getDonates(0, this)" class=" c-link list-group-item list-group-item-action active">
                      All Categories
                    </a>
                    <!--categories-->
                    
                    <%
                        DonateDao d=new DonateDao(ConnectionProvider.getConnection());
                        ArrayList<Category> list1=d.getAllCategories();
                        for(Category cc:list1)
                        {
                            %>
                            <a href="#" onclick="getDonates(<%= cc.getCid() %>,this)" class=" c-link list-group-item list-group-item-action"><%= cc.getName() %></a>
                            
                            <%
                        }
                    %>
                    
                    
                </div>
                
            </div>
            
            <!--second col-->
            <div class="col-md-8" >
                <!--donations-->
                <div class="container text-center" id="loader">
                    <i class="fa fa-refresh fa-4x fa-spin"></i>
                    <h3 class="mt-2">Loading...</h3>
                </div>
                
                <div class="container-fluid" id="donate-container">
                    
                </div>
                
            </div>
        </div>
        
    </div>
</main>



<!--end main body of the page-->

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
                  <textarea name="dLocation"  placeholder="Location" class="form-control"></textarea>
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

<!--loading donation using ajax-->
        <script> 
            
            function getDonates(catId,temp){
                $("#loader").show();
                $("#donate-container").hide()
                $(".c-link").removeClass('active')
                $.ajax({
                    url: "load_donates.jsp",
                    data:{cid:catId},
                    success: function (data, textStatus, jqXHR) {
                        console.log(data);
                        $("#loader").hide();
                        $("#donate-container").show();
                        $('#donate-container').html(data)
                        $(temp).addClass('active')
                    }
                })
                
                
            }
            
            $(document).ready(function (e){
                
                let allDonateRef=$('.c-link')[0]
                getDonates(0, allDonateRef)
                
            })
            
        </script>
        
    </body>
</html>
