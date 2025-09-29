<%@ page contentType="text/html; charset=utf-8" %>
<%@ page errorPage="exceptionNoLectureIdch10.jsp" %>
<%@ page import="java.sql.*" %>


<html>
<head>
<link href="./resources/css/bootstrap.min.css" rel="stylesheet" />

<title>강의 정보</title>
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
<%@ include file="dbconn.jsp" %>
<%@ include file="menu.jsp" %>

	<%
		String id=request.getParameter("id");	
	
		PreparedStatement pstmt=null;
		ResultSet rs=null;
		String sql="select * from lecture where l_id=?";
		pstmt=conn.prepareStatement(sql);
		pstmt.setString(1, id);
		rs=pstmt.executeQuery();
		
		rs.next();
	%>

<div style="width:85%; height:85vh; float:right; padding:20px 20px 20px 0px;">
	<div class="alert alert-dismissible alert-light" style="width:100%; height:100%; padding:20px;overflow-y:auto; overflow:scroll; ">
		<h2 style="text-align:center;">강의 정보</h2>
  		<div> <!-- 큰틀 -->
  			<div> <!-- 텍스트 틀 -->
  				<h3><b><%=rs.getString("l_name") %></b></h3>
  				<div> <!-- 이미지 div 틀 -->
  					<img src="./resources/images/<%=rs.getString("l_fileName") %>" style="width:250px; height:300px">
  				</div>
  				<p> <b>교수명 : </b><%=rs.getString("l_prof") %>
  				<p class="lead"> <%=rs.getString("l_description") %>
  				<p> <b>강의 시간 : </b><small class="text-body-secondary">
  				<%=rs.getString("l_time") %></small>
  				<p> <b>개설 학과 : </b><small class="text-body-secondary">
  				<%=rs.getString("l_major") %></small>
  				<p> <b>학 점 : </b><small class="text-body-secondary">
  				<%=rs.getString("l_score") %></small>
  				<p> <b>학 년 : </b><small class="text-body-secondary">
  				<%=rs.getString("l_grade") %></small>
  				<p> <b>이수 구분 : </b><small class="text-body-secondary">
  				<%=rs.getString("l_classification") %></small>
  				<p> <b>제한 인원 : </b><small class="text-body-secondary">
  				<%=rs.getString("l_capacity") %></small>
  				<p> <b>강의실 : </b><small class="text-body-secondary">
  				<%=rs.getString("l_room") %></small>
  				<p> <b>사용교재 : </b><small class="text-body-secondary">
  				<%=rs.getString("l_book") %></small>
  				<p> <b> &laquo;평가 방법&raquo; </b>
  				<p> <b>중간고사 : </b><small class="text-body-secondary">
  				<%=rs.getString("l_midExam") %></small>
  				<p> <b>기말고사 : </b><small class="text-body-secondary">
  				<%=rs.getString("l_finalExam") %></small>
  				<p> <b>과 제 : </b><small class="text-body-secondary">
  				<%=rs.getString("l_task") %></small>
  				<p> <b>출 석 : </b><small class="text-body-secondary">
  				<%=rs.getString("l_attendance") %></small>
  				<p> <b>기 타 : </b><small class="text-body-secondary">
  				<%=rs.getString("l_etc") %></small>
 <!-- 액션 링크 수정함 -->
 				<p> <form action="./new_addCart.jsp?id=<%=rs.getString("l_id") %>" name="addForm" method="post">
  				<a href="./lectures.jsp" class="btn btn-secondary">강의목록&raquo;</a>
 				<a href="#" class="btn btn-info" onclick="addToCart()">장바구니 &raquo;</a>
				</form>
  			</div>
  		</div>
	</div>
</div>
<%
	if (rs!=null)
		rs.close();
	if (pstmt!=null)
		pstmt.close();
	if (conn!=null)
		conn.close();
	%>
<%@ include file="footer.jsp" %>
</body>
</html>