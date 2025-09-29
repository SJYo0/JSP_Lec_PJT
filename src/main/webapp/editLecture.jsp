<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="utf-8">
<link href="./resources/css/bootstrap.min.css" rel="stylesheet"/>
<title>강의 편집</title>
<script type="text/javascript">
	function deleteConfirm(id) {
		if(confirm("해당강의를 삭제합니다!!")==true)
			location.href="./deleteLecture.jsp?id="+id;
		else
			return;
	}
</script>
</head>
<%
	String edit=request.getParameter("edit");
%>
<body>
<fmt:setLocale value='<%=request.getParameter("language") %>' />
<fmt:bundle basename="bundle.message" >
	<%@ include file="menu.jsp" %>
	
	<!-- 삭제 -->
	<%@ include file="dbconn.jsp" %>
	<div style="width:85%; height:85vh; float:left; padding:20px 20px 20px 0px;">
	<div class="alert alert-dismissible alert-light" style="width:100%; height:100%; overflow-y:auto; overflow:scroll; padding:20px">
	 <h2 style="text-align:center;"><fmt:message key="lecture_edit" /></h2>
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
      <th scope="col" style="text-align:center"><fmt:message key="edit/delete" /></th>
    </tr>
  </thead>
  <tbody>
	<%
		PreparedStatement pstmt=null;
		ResultSet rs=null;
		String sql="SELECT * FROM lecture";
		pstmt =conn.prepareStatement(sql);
		rs=pstmt.executeQuery();
		while (rs.next()){
	%>
  	<tr class="table-active" style="text-align:center;">
    	<th scope="row" style="vertical-align:middle;"><img src="./resources/images/<%=rs.getString("l_fileName") %>" style="width:80px; height:117px"></th>
    	<td style="vertical-align:middle;"><%=rs.getString("l_name") %></td>
    	<td style="vertical-align:middle;"><%=rs.getString("l_id") %></td>
    	<td style="vertical-align:middle;"><%=rs.getString("l_classification") %></td>
    	<td style="vertical-align:middle;"><%=rs.getString("l_score") %></td>
    	<td style="vertical-align:middle;"><%=rs.getString("l_capacity") %></td>
    	<td style="vertical-align:middle;"><%=rs.getString("l_prof") %></td>
    	<td style="vertical-align:middle;"><%=rs.getString("l_room") %></td>
    	<td style="text-align: center; vertical-align: middle;">
		<%
			if(edit.equals("update")){
		%>
    		<a href="./updateLecture.jsp?id=<%=rs.getString("l_id")%> " class="btn btn-success" role="button">  수 정 &raquo;  </a>
		</td>
		<td>
		<%
			}else if(edit.equals("delete")){
		%>
			<a href="#" class="btn btn-danger" onclick="deleteConfirm('<%=rs.getString("l_id")%>')" role="button">  삭 제 &raquo;  </a>
		</td>
		<%
			}
		%>
    </tr>
		<%
		}
		if(rs!=null)
			rs.close();
		if(pstmt!=null)
			pstmt.close();
		if(conn!=null)
			conn.close();
		%>
		</tbody>
	</table>
	</div>
	<%@include file="footer.jsp" %>
</div>
</fmt:bundle>
</body>
</html>