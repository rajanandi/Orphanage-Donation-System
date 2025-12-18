

<%@page import="com.orphanage.donation.system.helper.ConnectionProvider"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*" %>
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
            body{
               clip-path: polygon(30% 0%, 70% 0%, 100% 0, 100% 90%, 66% 99%, 33% 93%, 0 100%, 0 0);
            }
        </style>
    </head>
    <body>
        
        <!-- navbar-->
        <%@include file="normal_navbar.jsp" %>
        
        <!-- banner-->
        
        <div class="container-fluid p-0 m-0">
            <div class="jumbotron primary-backgound text-white">
                <div class="container">
                <h3 class="display-3">Orphanage Donation System </h3>
                
                <p>An orphanage is a residential institution, total institution or group home, devoted to the care of orphans and children who, for various reasons, cannot be cared for by their biological families. The parents may be deceased, absent, or abusive. There may be substance abuse or mental illness in the biological home, or the parent may simply be unwilling to care for the child. The legal responsibility for the support of abandoned children differs from country to country, and within countries. Government-run orphanages have been phased out in most developed countries during the latter half of the 20th century but continue to operate in many other regions internationally. It is now generally accepted that orphanages are detrimental to the emotional wellbeing of children, and government support goes instead towards supporting the family unit.
                </p>
                <p>
                    World Vision India is a child-focused humanitarian organisation that has been serving the most vulnerable children and their families, for over 70 years. The non-profit organisation passionately serves in 200 districts, impacting around 26 lakh children and their families in over 6200 communities, spread across 24 states and 1 union territory. With over seven decades of experience at the grassroots, we employ proven, effective development, public engagement and relief practices empowering vulnerable children and communities living in contexts of poverty and injustice to become self-sufficient and bring lasting change.
                </p>
                <p>
                    With you, we can build a nation fit for children. Join us. Together for children. For change. For life.
                </p>
                
                <a href="register_page.jsp" class="btn btn-outline-light btn-lg"><span class="fa fa-user-plus"></span>  Register</a>
                <a href="login_page.jsp" class="btn btn-outline-light btn-lg"><span class="fa fa-user-circle fa-spin"></span>  Login</a>
                
                </div>
            </div>
            
        </div>
        
        <!--javascripts-->
        <script
           src="https://code.jquery.com/jquery-3.6.3.min.js"
           integrity="sha256-pvPw+upLPUjgMXY0G+8O0xUf+/Im1MZjXxxgOcBQBXU="
        crossorigin="anonymous"></script>
        <script src="https://cdn.jsdelivr.net/npm/popper.js@1.12.9/dist/umd/popper.min.js" integrity="sha384-ApNbgh9B+Y1QKtv3Rn7W3mgPxhU9K/ScQsAP7hUibX39j7fakFPskvXusvfa0b4Q" crossorigin="anonymous"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.0.0/dist/js/bootstrap.min.js" integrity="sha384-JZR6Spejh4U02d8jOt6vLEHfe/JQGiRRSQQxSfFWpi1MquVdAyjUar5+76PVCmYl" crossorigin="anonymous"></script>
        <script src="js/myjs.js" type="text/javascript"></script>
        
      
    </body>
</html>
