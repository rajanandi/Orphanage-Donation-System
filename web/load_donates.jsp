<%@page import="java.util.List"%>
<%@page import="com.orphanage.donation.system.entities.Donate"%>
<%@page import="com.orphanage.donation.system.dao.DonateDao"%>
<%@page import="com.orphanage.donation.system.helper.ConnectionProvider"%>

<div class="row">

<%
Thread.sleep(1000);    
DonateDao d=new DonateDao(ConnectionProvider.getConnection());

int cid=Integer.parseInt(request.getParameter("cid"));
List<Donate> donates = null;
if(cid==0){
   donates = d.getAllDonates();
}else{
    donates=d.getDonateByCatId(cid);
}

if(donates.size()==0)
{
    out.println("<h3 class='display-3 text-center text-white'>No Donations in this category...</h3>");
    return;
}


for(Donate dd:donates){
%>
   
<div class="col-md-6 mt-2">
    <div class="card">
        <img class="card-img-top" src="blog_pics/<%= dd.getdPic() %>" alt="Card image cap">
        <div class="card-body">
            <b><%= dd.getdName() %></b>
            <p><%= dd.getdEmail() %></p>
            <pre>Phone No: <%= dd.getdPhone() %></pre>
            <p>Address: <%= dd.getdLocation() %></p>
            <p><%= dd.getdQuantity() %></p>
                
        </div>
        <div class="card-footer primary-backgound text-center">
            <a href="show_blog_page.jsp?donate_id=<%= dd.getDid() %>" class="btn btn-outline-light btn-sm">Receive</a>
        </div>
        
    </div>
    
</div>
   
<%
}

%>

</div>