<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<link rel="stylesheet" href="./resources/css/bootstrap.min.css" />
<title>시간 중복</title>
</head>
<body>

<div class="container py-4">

	<%@ include file="menu.jsp" %>
	<div style="width:80%; height:85vh; float:right; padding:20px 20px 20px 0px;">
	<div class="p-5 mb-4 bg-body-tertiary rounded-3">
	<div class="container-fluid py-5">
    	<h1 class="display-5 fw-bold">중복 신청</h1>
	</div>
</div>
<div class="row align-items-md-stretch">
    <h2 class="alert alert-danger">이미 신청된 강의와 시간이 동일합니다.</h2>
</div>
<div class="container">
    <p> <a href="./cart.jsp" class="btn btn-secondary"> &laquo; 돌아가기</a>
</div>

<%@ include file="footer.jsp" %>
</div>
</div>
</body>
</html>