<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<link rel="stylesheet" href="./resources/css/bootstrap.min.css"/>
<meta charset="UTF-8">
<title>페이지 오류</title>
</head>
<body>
	<jsp:include page="menu.jsp"/>
	<div class="jumbotron" style="width:60%;height:110%;float:left">
		<div class="container" style="width60%;height:80%">
			<h1 class="alert alert-danger">요청하신 페이지를 찾을 수 없습니다.</h1>
		</div>
	</div>
	<div class="container">
			<p><%=request.getRequestURL() %></p>
			<p> <a href="lectures.jsp" class="btn btn-secondary">강의목록 &raquo;</a>
	</div>
	<%@ include file="footer.jsp" %>
</body>
</html>