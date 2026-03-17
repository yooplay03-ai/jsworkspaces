<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.oreilly.servlet.MultipartRequest" %>
<%@ page import="com.oreilly.servlet.multipart.DefaultFileRenamePolicy" %>
<%@ page import="java.sql.*, java.io.*" %>

<%
    String savePath = application.getRealPath("/upload");
    File targetDir = new File(savePath);
    if(!targetDir.exists()) targetDir.mkdirs();

    int maxSize = 100 * 1024 * 1024;
    String encoding = "UTF-8";

    Connection conn = null;
    PreparedStatement psmt = null;

    try {
        MultipartRequest multi = new MultipartRequest(request, savePath, maxSize, encoding, new DefaultFileRenamePolicy());

        String title = multi.getParameter("title");
        String content = multi.getParameter("content");
        String fileName = multi.getOriginalFileName("file");
        String fileRealName = multi.getFilesystemName("file");

        Class.forName("com.mysql.cj.jdbc.Driver"); 
        // 비밀번호를 12345로 설정
        conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/file_board", "root", "12345");

        // [수정 핵심] num을 쿼리에서 빼고, DB가 자동으로 생성하게 합니다.
        String sqlInsert = "INSERT INTO post(title, content, date, file_name, file_realName, file_route) VALUES (?, ?, NOW(), ?, ?, ?)";
        psmt = conn.prepareStatement(sqlInsert);
        
        psmt.setString(1, title);
        psmt.setString(2, content);
        psmt.setString(3, fileName);
        psmt.setString(4, fileRealName);
        
        
        if(fileRealName != null) {
            psmt.setString(5, "/upload/" + fileRealName);
        } else {
            psmt.setString(5, null);
        }

        psmt.executeUpdate();
        response.sendRedirect("board_list.jsp");

    } catch (Exception e) {
        e.printStackTrace();
        out.println("에러 발생: " + e.getMessage());
    } finally {
        if(psmt != null) try { psmt.close(); } catch(Exception e) {}
        if(conn != null) try { conn.close(); } catch(Exception e) {}
    }
%>