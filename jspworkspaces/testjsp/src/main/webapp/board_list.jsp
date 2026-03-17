<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>게시판 목록</title></head>
<body>
    <h1>게시판 목록</h1>
    <button onClick="location.href='board_new.jsp'">새 글 쓰기</button>
    <table border="1" style="width:100%; margin-top:10px; border-collapse: collapse;">
        <tr style="background:#eee; text-align: center;">
            <td style="width: 10%;">번호</td>
            <td>제목</td>
            <td style="width: 20%;">작성일</td>
        </tr>
        <%
            Connection conn = null;
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/file_board", "root", "12345");
                
                // 최신글이 위로 오게 조회
                String sql = "SELECT * FROM post ORDER BY num DESC";
                ResultSet rs = conn.prepareStatement(sql).executeQuery();
                
                while(rs.next()) {
        %>
            <tr style="text-align: center;">
                <td><%=rs.getInt("num")%></td>
                <td style="text-align: left; padding-left: 10px;">
                    <a href="board_read.jsp?num=<%=rs.getInt("num")%>">
                        <%=rs.getString("title")%>
                    </a>
                </td>
                <td><%=rs.getTimestamp("date")%></td>
            </tr>
        <%      }
            } catch(Exception e) { out.print("목록 오류: " + e.getMessage()); } 
            finally { if(conn!=null) conn.close(); }
        %>
    </table>
</body>
</html>