<%@page import="java.sql.*"%>

<%@page import="com.orphanage.donation.system.helper.ConnectionProvider" %>



<%
String id=request.getParameter("userid");
try
{
  Connection con=ConnectionProvider.getConnection();
	Statement st=con.createStatement();
   st.executeUpdate("delete from user where userid='"+id+"'");
	response.sendRedirect("users.jsp?msg=Deleted");
}
catch(Exception e)
{
	response.sendRedirect("users.jsp?msg=invalid");
	
}
%>
