<%@ page contentType="text/html; charset=utf-8" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!--삽입 --><%@ page import="java.sql.*" %>



<html>
<head>
<link href="./resources/css/bootstrap.min.css" rel="stylesheet" />
<script type="text/javascript" src="./resources/js/validation.js"></script>
<title>수강신청 홈페이지</title>
<script type="text/javascript">
	function addToCart(){
		if(confirm("강의를 장바구니에 추가하시겠습니까?")){
			document.addForm.submit();
		}else{
			document.addForm.reset();
		}
	}
</script>
</head>
<body>
<fmt:setLocale value='<%=request.getParameter("language") %>' />
<fmt:bundle basename="bundle.message" >
<!-- 내비게이션 바 -->
<%@ include file="menu.jsp" %>
<!-- 내비게이션 바 끝 -->



<!-- 오른쪽 메인화면 -->
<div style="width:85%; height:85vh; float:left; padding:20px 20px 20px 0px;">
<div class="alert alert-dismissible alert-light" style="width:100%; height:100%; overflow-y:auto; overflow:scroll; padding:20px">
  <h2 style="text-align:center;"><fmt:message key="lecture_list" /></h2>
 <!-- 변경 --> 
 	<!-- 삽입 --><%@ include file="dbconn.jsp" %>
	<%
		PreparedStatement pstmt=null;
		ResultSet rs=null;
		String sql="select * from lecture";
		pstmt=conn.prepareStatement(sql);
		rs=pstmt.executeQuery();
	%>
<!-- 변경 완 -->
  <table class="table table-hover" style="float:center; width:100%; padding:10px;">
  <thead>
    <tr>
      <th scope="col" style="text-align:center"><fmt:message key="image" /></th>
      <th scope="col" style="text-align:center"><fmt:message key="lecture" /></th>
      <th scope="col" style="text-align:center"><fmt:message key="lecture_Id" /></th>
      <th scope="col" style="text-align:center"><fmt:message key="classification" /></th>
      <th scope="col" style="text-align:center"><fmt:message key="score" /></th>
      <th scope="col" style="text-align:center"><fmt:message key="capacity" /></th>
      <th scope="col" style="text-align:center"><fmt:message key="prof" /></th>
      <th scope="col" style="text-align:center"><fmt:message key="room" /></th>
      <th scope="col" style="text-align:center"><fmt:message key="more" /></th>
      <th scope="col" style="text-align:center"><fmt:message key="shopping" /></th>
    </tr>
  </thead>
  <tbody>
  <!-- 변경 -->
  	<%
  		while(rs.next()){
  	%>
  	<tr class="table-active" style="text-align:center;">
    	<th scope="row" style="vertical-align:middle;"><img src="./resources/images/<%=rs.getString("l_fileName") %>" style="width:84px; height:117px"></th>
    	<td style="vertical-align:middle;"><%=rs.getString("l_name") %></td>
    	<td style="vertical-align:middle;"><%=rs.getString("l_id") %></td>
    	<td style="vertical-align:middle;"><%=rs.getString("l_classification") %></td>
    	<td style="vertical-align:middle;"><%=rs.getString("l_score") %></td>
    	<td style="vertical-align:middle;"><%=rs.getString("l_count") %> / <%=rs.getString("l_capacity") %></td>
    	<td style="vertical-align:middle;"><%=rs.getString("l_prof") %></td>
    	<td style="vertical-align:middle;"><%=rs.getString("l_room") %></td>
    	<td style="text-align: center; vertical-align: middle;">
    		<a href="./lecture.jsp?id=<%=rs.getString("l_id") %>">
 			<button type="button" class="btn btn-success"><fmt:message key="more" /> &raquo;</button>
 			</a>
		</td>
		<td style="text-align: center; vertical-align: middle;">
			<p> <form action="./addCart.jsp?id=<%=rs.getString("l_id") %>" name="addForm" method="post">
			<a href="#" class="btn btn-info" onclick="addToCart()"><fmt:message key="shopping" /> &raquo;</a>
		</form>
		</td>
    </tr>
    <%
  		}
    %>
  </tbody>
</table>
	<%
	if (rs!=null)
		rs.close();
	if (pstmt!=null)
		pstmt.close();
	if (conn!=null)
		conn.close();
	%>
  <!-- 변경완 -->
</div>
</div>
<!-- 오른쪽 메인화면 -->


<%@ include file="footer.jsp" %>

</fmt:bundle>
</body>
</html>