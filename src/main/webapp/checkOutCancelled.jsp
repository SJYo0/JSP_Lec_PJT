<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<link rel="stylesheet" href="./resources/css/bootstrap.min.css" />
<title>수강 취소</title>
</head>
<body>

<div class="container py-4">

	<%@ include file="menu.jsp" %>
	<div style="width:80%; height:85vh; float:right; padding:20px 20px 20px 0px;">
	<div class="p-5 mb-4 bg-body-tertiary rounded-3">
	<div class="container-fluid py-5">
    	<h1 class="display-5 fw-bold">주문 취소</h1>
    	<p class="col-md-8 fs-4">Order Cancellation</p>
	</div>
</div>
<div class="row align-items-md-stretch">
    <h2 class="alert alert-danger">교재주문이 취소되었습니다.</h2>
</div>
<div class="container">
    <p> <a href="./cart.jsp" class="btn btn-secondary"> &laquo; 수강신청</a>
</div>

<%@ include file="footer.jsp" %>
</div>
</div>
</body>
</html>