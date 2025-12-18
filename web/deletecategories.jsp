<%@page import="java.sql.*"%>

<%@page import="com.orphanage.donation.system.helper.ConnectionProvider" %>



<%
String id=request.getParameter("cid");
try
{
  Connection con=ConnectionProvider.getConnection();
	Statement st=con.createStatement();
   st.executeUpdate("delete from categories where cid='"+id+"'");
	response.sendRedirect("categories.jsp?msg=Deleted");
}
catch(Exception e)
{
	response.sendRedirect("categories.jsp?msg=invalid");
	
}
%>
