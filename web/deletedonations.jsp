<<%@page import="java.sql.*"%>

<%@page import="com.orphanage.donation.system.helper.ConnectionProvider" %>

<%
String id=request.getParameter("did");
try
{
  Connection con=ConnectionProvider.getConnection();
	Statement st=con.createStatement();
   st.executeUpdate("delete from donate where did='"+id+"'");
	response.sendRedirect("donations.jsp?msg=Deleted");
}
catch(Exception e)
{
	response.sendRedirect("donations.jsp?msg=invalid");
	
}
%>

