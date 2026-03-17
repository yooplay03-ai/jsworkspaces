<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    // URL의 ?num=4 값을 읽어옴
    String num = request.getParameter("num");
    
    // 번호가 없으면 실행 중단 (디버깅용)
    if(num == null) {
        out.print("<script>alert('번호가 없습니다. 목록에서 다시 들어오세요.'); location.href='board_list.jsp';</script>");
        return;
    }

    Connection conn = null;
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/file_board", "root", "12345");
        PreparedStatement psmt = conn.prepareStatement("SELECT * FROM post WHERE num = ?");
        psmt.setString(1, num);
        ResultSet rs = psmt.executeQuery();

        if(rs.next()) {
%>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>게시글 수정</title></head>
<body>
    <h1>게시글 수정</h1>
    <form method="post" action="board_edit_send.jsp" enctype="multipart/form-data">
        <input type="hidden" name="num" value="<%=num%>">
        
        <table border="1">
            <tr>
                <td>제목</td>
                <td><input type="text" name="title" value="<%=rs.getString("title")%>"></td>
            </tr>
            <tr>
                <td>내용</td>
                <td><textarea name="content" rows="10" cols="50"><%=rs.getString("content")%></textarea></td>
            </tr>
            <tr>
                <td>기존파일</td>
                <td><%= (rs.getString("file_name")!=null)? rs.getString("file_name") : "없음" %></td>
            </tr>
            <tr>
                <td>파일교체</td>
                <td><input type="file" name="file"></td>
            </tr>
        </table>
        <input type="submit" value="수정완료">
        <button type="button" onclick="history.back()">취소</button>
    </form>
</body>
</html>
<%
        }
    } catch(Exception e) { out.print(e.getMessage()); }
    finally { if(conn!=null) conn.close(); }
%>