<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.oreilly.servlet.MultipartRequest, com.oreilly.servlet.multipart.DefaultFileRenamePolicy" %>
<%@ page import="java.sql.*, java.io.File" %>
<%
    String savePath = application.getRealPath("/upload");
    int maxSize = 100 * 1024 * 1024;
    
    Connection conn = null;
    try {
        // 1. 파일 업로드 객체 생성
        MultipartRequest multi = new MultipartRequest(request, savePath, maxSize, "UTF-8", new DefaultFileRenamePolicy());

        // 2. 반드시 multi에서 데이터를 꺼냄
        String num = multi.getParameter("num");
        String title = multi.getParameter("title");
        String content = multi.getParameter("content");
        String newFileRealName = multi.getFilesystemName("file");
        String newFileName = multi.getOriginalFileName("file");

        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/file_board", "root", "12345");

        if(newFileRealName != null) {
            // 새 파일이 있으면 기존 파일 삭제
            PreparedStatement ps1 = conn.prepareStatement("SELECT file_realName FROM post WHERE num = ?");
            ps1.setString(1, num);
            ResultSet rs = ps1.executeQuery();
            if(rs.next() && rs.getString(1) != null) {
                File f = new File(savePath + "/" + rs.getString(1));
                if(f.exists()) f.delete();
            }
            // 전체 업데이트
            String sql = "UPDATE post SET title=?, content=?, file_name=?, file_realName=?, file_route=? WHERE num=?";
            PreparedStatement ps2 = conn.prepareStatement(sql);
            ps2.setString(1, title); ps2.setString(2, content);
            ps2.setString(3, newFileName); ps2.setString(4, newFileRealName);
            ps2.setString(5, "/upload/" + newFileRealName); ps2.setString(6, num);
            ps2.executeUpdate();
        } else {
            // 제목과 내용만 업데이트
            String sql = "UPDATE post SET title=?, content=? WHERE num=?";
            PreparedStatement ps2 = conn.prepareStatement(sql);
            ps2.setString(1, title); ps2.setString(2, content); ps2.setString(3, num);
            ps2.executeUpdate();
        }
        // 수정 완료 후 다시 상세보기로
        response.sendRedirect("board_read.jsp?num=" + num);

    } catch(Exception e) { 
        out.print("<script>alert('실패: " + e.getMessage() + "'); history.back();</script>");
    } finally { if(conn!=null) conn.close(); }
%>