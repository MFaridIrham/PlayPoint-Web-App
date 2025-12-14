<%@page import="com.playpoint.data.DatabaseAdmin"%>
<%
    String user = request.getParameter("username");
    String pass = request.getParameter("password");

    DatabaseAdmin db = new DatabaseAdmin();
    
    if(db.cekLogin(user, pass)) {
        // Login Sukses: Buat Sesi
        session.setAttribute("admin", user);
        
        // Pindah ke Dashboard
        response.sendRedirect("index.html");
    } else {
        // Login Gagal: Balik ke Login + Error
        response.sendRedirect("login.jsp?error=true");
    }
%>