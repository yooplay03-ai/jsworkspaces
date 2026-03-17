<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    String num = request.getParameter("num"); 
    Connection conn = null;
    PreparedStatement psmt = null;
    ResultSet rs = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/file_board", "root", "12345");
        
        psmt = conn.prepareStatement("SELECT * FROM post WHERE num = ?");
        psmt.setString(1, num);
        rs = psmt.executeQuery();

        if(rs.next()) {
%>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>상세보기</title></head>
<body>
    <h1>게시글 상세 보기</h1>
    <table border="1" style="width: 500px; border-collapse: collapse;">
        <tr>
            <td style="width: 100px; background: #f4f4f4;">제목</td>
            <td><%=rs.getString("title")%></td>
        </tr>
        <tr>
            <td style="background: #f4f4f4;">내용</td>
            <td style="height: 150px; vertical-align: top;"><%=rs.getString("content")%></td>
        </tr>
        <tr>
            <td style="background: #f4f4f4;">첨부파일</td>
            <td><%= (rs.getString("file_name")!=null)? rs.getString("file_name") : "없음" %></td>
        </tr>
    </table>
    
    <div style="margin-top: 20px;">
        <a href="board_list.jsp">[목록으로]</a>
        <a href="board_edit.jsp?num=<%=num%>" style="margin-left: 15px;">[수정하기]</a>
        
        <%-- 사용자의 요청대로 onclick(확인창)을 제거한 링크입니다 --%>
        <a href="board_delete.jsp?num=<%=num%>" style="color: red; margin-left: 15px;">[삭제하기]</a>
    </div>
    
</body>
</html>
<%
        }
    } catch(Exception e) { 
        out.print("상세보기 오류: " + e.getMessage()); 
    } finally { 
        if(rs != null) try { rs.close(); } catch(Exception e) {}
        if(psmt != null) try { psmt.close(); } catch(Exception e) {}
        if(conn != null) try { conn.close(); } catch(Exception e) {}
    }
%>