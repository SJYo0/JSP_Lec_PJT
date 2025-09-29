<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.ArrayList" %>
<%@ page import="dto.Lecture" %>
<%@ page import="dao.LectureRepository" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>

<html>

<head>
<link rel="stylesheet" href="./resources/css/bootstrap.min.css">

<meta charset="UTF-8">
<title>장바구니</title>
</head>
<body>
<%@ include file="dbconn.jsp" %>
<%@ include file="menu.jsp" %>
<div style="width:85%; height:85vh; float:left; padding:20px;">
<div class="alert alert-dismissible alert-light" style="width:100%; height:100%; overflow-y:auto; overflow:scroll">
  <h2 style="text-align:center;">장바구니</h2>


<div>
	
	
	<%
        String id = (String) login_user.get("id");  // 로그인된 사용자 ID

        PreparedStatement pstmt = null;
        ResultSet rs = null;
        int totalScore = 0;

        String sql = "SELECT l.* FROM SHIPPING JOIN lecture l ON SHIPPING.l_id = l.l_id WHERE SHIPPING.id = ?";
        pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, id);
        rs = pstmt.executeQuery();
    %>
		<div class="row">
			<table width="100%">
			</table>
		</div>
		<div style="padding-top : 50px">
		<table class="table table-hover">
		<tr>
			<th>강의</th>
			<th>강의시간</th>
			<th>제한인원</th>
			<th>학점</th>
			<th>이수구분</th>
			<th>교수명</th>
			<th>비고</th>
		</tr>
		<%
        while (rs.next()) {
		%>
		<tr class="table-active">
		<td><%=rs.getString("l_id")%>-<%=rs.getString("l_name") %></td>
		<td><%=rs.getString("l_time") %></td>
		<td><%=rs.getString("l_count") %> / <%=rs.getString("l_capacity") %></td>
		<td><%=rs.getString("l_score") %></td>
		<td><%=rs.getString("l_classification") %></td>
		<td><%=rs.getString("l_prof") %></td>
		<td><a href="./removeCart.jsp?id=<%=rs.getString("l_id")%>" class="btn btn-danger">삭제</a></td>
		<td><a href="./addApply.jsp?id=<%=rs.getString("l_id") %>" class="btn btn-success">신청</a></td>
		</tr>
		<%
  		}
		%>
		<tr>
			<th></th>
			<th></th>
			<th>총학점</th>
			<th></th>
		</tr>
		</table>
		</div>
	
	
	  
	
	<h2 style="text-align:center;">신청 완료</h2>
	<%
        id = (String) login_user.get("id");  // 로그인된 사용자 ID

        pstmt = null;
        rs = null;
        

        sql = "SELECT l.* FROM apply JOIN lecture l ON apply.l_id = l.l_id WHERE apply.id = ?";
        pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, id);
        rs = pstmt.executeQuery();
    %>
		<div class="row">
			<table width="100%">
			</table>
		</div>
		<div style="padding-top : 50px">
		<table class="table table-hover">
		<tr>
			<th>강의</th>
			<th>강의시간</th>
			<th>제한인원</th>
			<th>학점</th>
			<th>이수구분</th>
			<th>교수명</th>
			<th>비고</th>
		</tr>
		<%
        while (rs.next()) {
		%>
		<tr class="table-active">
		<td><%=rs.getString("l_id")%>-<%=rs.getString("l_name") %></td>
		<td><%=rs.getString("l_time") %></td>
		<td><%=rs.getString("l_count") %> / <%=rs.getString("l_capacity") %></td>
		<td><%=rs.getString("l_score") %></td>
		<td><%=rs.getString("l_classification") %></td>
		<td><%=rs.getString("l_prof") %></td>
		<td><a href="./removeApply.jsp?id=<%=rs.getString("l_id")%>" class="badge text-bg-danger">삭제</a></td>
		</tr>
		<%
  		}
		%>
		<tr>
			<th></th>
			<th></th>
			<th>총학점</th>
			<th></th>
		</tr>
		</table>
		<a href="./lectures.jsp" class="btn btn-secondary">&laquo; 수강 계속하기</a>
		<td><a href="./shippingInfo.jsp" class="btn btn-success">교재구매</a></td>
		</div>
	
	
	
</div>
 
</div>
</div>

<jsp:include page="footer.jsp"/>
</body>
</html>