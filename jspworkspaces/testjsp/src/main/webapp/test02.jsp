<%@ page 	language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@import = java.util.* %>
    <%
    	String str = "Hello JSP!";
    %>
    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>제목</title>
</head>
<body>
	<div>
		내용 : <% out.println(str); %><br>
		내용 : <%=str %><br>
	</div>
	<div>
		시작페이지 <br>
		여기가 문서의 첫 페이지<br>
		내용을 꾸미는곳<br>
		<hr>
		다시 내용 꾸미기<br>
	</div>

</body>
</html>