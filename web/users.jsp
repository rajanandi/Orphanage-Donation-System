<%@page import="java.sql.*"%>

<%@page import="com.orphanage.donation.system.helper.ConnectionProvider" %>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.0.0/dist/css/bootstrap.min.css" integrity="sha384-Gn5384xqQ1aoWXA+058RXPxPg6fy4IWvTNh0E263XmFcJlSAwiGgFAW/dAiS6JXm" crossorigin="anonymous">
        <link href="css/mystyle.css" rel="stylesheet" type="text/css"/>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
        <style>
            
            body{
    background:url(img/admin.jpg);
    background-size: cover;
    background-attachment: fixed;
}

            
        #customers {
  font-family: "Trebuchet MS", Arial, Helvetica, sans-serif;
  border-collapse: collapse;
  width: 95%;
}

#customers td, #customers th {
  border: 1px solid #ddd;
  padding: 8px;
}

#customers tr{background-color: #f2f2f2;}

#customers tr:hover {background-color: #ddd;}

#customers th {
  padding-top: 12px;
  padding-bottom: 12px;
  text-align: left;
  background-color: #4CAF50;
  color: white;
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
          <a class="nav-link" href="#!"><span class="fa fa-user-circle"></span> Admin</a>
      </li>
          
           <li class="nav-item">
          <a class="nav-link" href="LogoutServlet"><span class="fa fa-power-off"></span> Logout </a>
      </li>
      </ul>
          
      
    
  </div>
</nav>

        
        
        <!--navbar end-->
        
        <%
String msg=request.getParameter("msg");
if("Deleted".equals(msg))
{%>
<center><font color="red" size="5">Successfully Deleted</font></center>
<%
}
%>
<%

if("invalid".equals(msg))
{%>
<center><font color="red" size="5">Something Went Wrong! Try Again</font></center>
<%
}
%>

<center>
<table id="customers">
<tr>
<th>ID</th>
<th>Name</th>

<th>Mobile Number</th>
<th>Email</th>
<th>Gender</th>


<th>Address</th>

<th>Delete</th>
</tr>
<tr>
<%
try
{
	Connection con=ConnectionProvider.getConnection();
	Statement st=con.createStatement();
	ResultSet rs=st.executeQuery("select *from user");
        while(rs.next())
	{
%>
<td><%=rs.getInt(1) %></td>
<td><%=rs.getString(2) %></td>
<td><%=rs.getString(3) %></td>
<td><%=rs.getString(4) %></td>
<td><%=rs.getString(5) %></td>
<td><%=rs.getString(6) %></td>


<td><a href="deleteUsers.jsp?userid=<%=rs.getString(1)%>">Delete</a></td>
</tr>
<%
    }
}
catch(Exception e){
System.out.println(e);
}%>
</table>
</center>
<br>
<br>
<br>
        
    </body>
</html>
