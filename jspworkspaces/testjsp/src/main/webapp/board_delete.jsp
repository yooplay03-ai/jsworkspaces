<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.io.File" %>
<%
    String num = request.getParameter("num");
    Connection conn = null;
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/file_board", "root", "12345");

        // 1. 파일 삭제
        PreparedStatement ps1 = conn.prepareStatement("SELECT file_realName FROM post WHERE num = ?");
        ps1.setString(1, num);
        ResultSet rs = ps1.executeQuery();
        if(rs.next() && rs.getString(1) != null) {
            String path = application.getRealPath("/upload");
            File f = new File(path + "/" + rs.getString(1));
            if(f.exists()) f.delete();
        }

        // 2. DB 삭제
        PreparedStatement ps2 = conn.prepareStatement("DELETE FROM post WHERE num = ?");
        ps2.setString(1, num);
        ps2.executeUpdate();

        response.sendRedirect("board_list.jsp");
    } catch(Exception e) { out.print("삭제 실패: " + e.getMessage()); } 
    finally { if(conn!=null) conn.close(); }
%>