<%
    session.removeAttribute("adminUser");
    session.invalidate();
    // Change this line from index.jsp to login.jsp
    response.sendRedirect("login.jsp"); 
%>
