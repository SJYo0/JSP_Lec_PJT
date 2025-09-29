<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="utf-8">
<link href="./resources/css/bootstrap.min.css" rel="stylesheet"/>
<script type="text/javascript" src="./resources/js/validationch08.js"></script>
<title>강의 수정</title>
</head>
<body>
	<%@ include file="menu.jsp" %>

	<div class="p-5 mb-4 bg-body-tertiary rounded-3">
		<div class="container-fluid py-5">
			<h1 class="display-5 fw-bold">강의 수정</h1>
			<p class="col-md-8 fs-4">Lecture Updating</p> 
		</div>
	</div>
	<%@ include file="dbconn.jsp" %>
	<%
		String lectureId=request.getParameter("id");
		PreparedStatement pstmt=null;
		ResultSet rs=null;
		String sql="SELECT * FROM lecture WHERE l_id=?";
		pstmt=conn.prepareStatement(sql);
		pstmt.setString(1, lectureId);
		rs=pstmt.executeQuery();
		if(rs.next()){
	%>
		<div class="row align-items-md-stretch"> <!-- css 적용 용도 div -->
			<form name="newLecture" action="./processUpdateLecture.jsp" method="post" enctype="multipart/form-data">
				
				<div class="row">
     				<label for="staticEmail" class="col-sm-2 col-form-label">학수번호</label>
      				<div class="col-sm-10">
      					<input type="text" class="form-control" name="lectureId" id="lectureId" value='<%=rs.getString("l_id") %>'>
      				</div>
    			</div>
    			<br>
    			
				<div class="row">
     				<label for="staticEmail" class="col-sm-2 col-form-label">강의명</label>
      				<div class="col-sm-10">
      					<input type="text" class="form-control" name="lectureName" id="lectureName" value='<%=rs.getString("l_name") %>'>
      				</div>
    			</div>
    			<br>
    			
				<div class="row">
     				<label for="staticEmail" class="col-sm-2 col-form-label">교수명</label>
      				<div class="col-sm-10">
      					<input type="text" class="form-control" name="prof" id="prof" value='<%=rs.getString("l_prof") %>'>
      				</div>
    			</div>
    			<br>
    			
				<div class="row">
     				<label for="staticEmail" class="col-sm-2 col-form-label">설명</label>
      				<div class="col-sm-10">
      					<textarea name="description" id="description"rows="2" cols="50"
      					class="form-control" placeholder="100자 이상 적어주세요." ><%=rs.getString("l_description") %></textarea>
      				</div>
    			</div>
    			<br>
    			
				<div class="row">
     				<div>
     	 				<label for="exampleSelect1" class="form-label mt-4">강의시간</label>
      					<select class="form-select" name="time" id="time">
        					<option value="월 09:00~11:45(21,22)"<%= rs.getString("l_time").equals("월 09:00~11:45(21,22)") ? "selected" : "" %>>월 09:00~11:45(21,22)</option>
        					<option value="월 12:00~14:45(23,24)"<%= rs.getString("l_time").equals("월 12:00~14:45(23,24)") ? "selected" : "" %>>월 12:00~14:45(23,24)</option>
        					<option value="월 15:00~17:45(25,26)"<%= rs.getString("l_time").equals("월 15:00~17:45(25,26)") ? "selected" : "" %>>월 15:00~17:45(25,26)</option>
        					<option value="화 09:00~11:45(21,22)"<%= rs.getString("l_time").equals("화 09:00~11:45(21,22)") ? "selected" : "" %>>화 09:00~11:45(21,22)</option>
        					<option value="화 12:00~14:45(23,24)"<%= rs.getString("l_time").equals("화 12:00~14:45(23,24)") ? "selected" : "" %>>화 12:00~14:45(23,24)</option>
        					<option value="화 15:00~17:45(25,26)"<%= rs.getString("l_time").equals("화 15:00~17:45(25,26)") ? "selected" : "" %>>화 15:00~17:45(25,26)</option>
        					<option value="수 09:00~11:45(21,22)"<%= rs.getString("l_time").equals("수 09:00~11:45(21,22)") ? "selected" : "" %>>수 09:00~11:45(21,22)</option>
        					<option value="수 12:00~14:45(23,24)"<%= rs.getString("l_time").equals("수 12:00~14:45(23,24)") ? "selected" : "" %>>수 12:00~14:45(23,24)</option>
        					<option value="수 15:00~17:45(25,26)"<%= rs.getString("l_time").equals("수 15:00~17:45(25,26)") ? "selected" : "" %>>수 15:00~17:45(25,26)</option>
        					<option value="목 09:00~11:45(21,22)"<%= rs.getString("l_time").equals("목 09:00~11:45(21,22)") ? "selected" : "" %>>목 09:00~11:45(21,22)</option>
        					<option value="목 12:00~14:45(23,24)"<%= rs.getString("l_time").equals("목 12:00~14:45(23,24)") ? "selected" : "" %>>목 12:00~14:45(23,24)</option>
        					<option value="목 15:00~17:45(25,26)"<%= rs.getString("l_time").equals("목 15:00~17:45(25,26)") ? "selected" : "" %>>목 15:00~17:45(25,26)</option>
        					<option value="금 09:00~11:45(21,22)"<%= rs.getString("l_time").equals("금 09:00~11:45(21,22)") ? "selected" : "" %>>금 09:00~11:45(21,22)</option>
        					<option value="금 12:00~14:45(23,24)"<%= rs.getString("l_time").equals("금 12:00~14:45(23,24)") ? "selected" : "" %>>금 12:00~14:45(23,24)</option>
        					<option value="금 15:00~17:45(25,26)"<%= rs.getString("l_time").equals("금 15:00~17:45(25,26)") ? "selected" : "" %>>금 15:00~17:45(25,26)</option>
      					</select>
    				</div>
    			</div>
    			<br>
    			
    			<div class="row">
     				<div>
     	 				<label for="exampleSelect1" class="form-label mt-4">개설학과</label>
      					<select class="form-select" name="major" id="major">
        					<option value="소프트웨어학과"<%= rs.getString("l_major").equals("소프트웨어학과") ? "selected" : "" %>>소프트웨어학과</option>
        					<option value="실용음악과"<%= rs.getString("l_major").equals("실용음악과") ? "selected" : "" %>>실용음악과</option>
        					<option value="헤어미용학과"<%= rs.getString("l_major").equals("헤어미용학과") ? "selected" : "" %>>헤어미용학과</option>
        					<option value="모델연기학과"<%= rs.getString("l_major").equals("모델연기학과") ? "selected" : "" %>>모델연기학과</option>
        					<option value="공연예술학과"<%= rs.getString("l_major").equals("공연예술학과") ? "selected" : "" %>>공연예술학과</option>
        					<option value="조사병단"<%= rs.getString("l_major").equals("조사병단") ? "selected" : "" %>>조사병단</option>
        					<option value="조리학과"<%= rs.getString("l_major").equals("조리학과") ? "selected" : "" %>>조리학과</option>
      					</select>
    				</div>
    			</div>
    			<br>
    			
    			<div class="row">
     				<div>
     	 				<label for="exampleSelect1" class="form-label mt-4">학점</label>
      					<select class="form-select" name="score" id="score">
        					<option value="1"<%= rs.getString("l_score").equals("1") ? "selected" : "" %>>1 학점</option>
        					<option value="2"<%= rs.getString("l_score").equals("2") ? "selected" : "" %>>2 학점</option>
        					<option value="3"<%= rs.getString("l_score").equals("3") ? "selected" : "" %>>3 학점</option>
      					</select>
    				</div>
    			</div>
    			<br>
    			
    			<div class="row">
     				<div>
     	 				<label for="exampleSelect1" class="form-label mt-4">학년</label>
      					<select class="form-select" name="grade" id="grade">
        					<option value="1"<%= rs.getString("l_grade").equals("1") ? "selected" : "" %>>1 학년</option>
        					<option value="2"<%= rs.getString("l_grade").equals("2") ? "selected" : "" %>>2 학년</option>
        					<option value="3"<%= rs.getString("l_grade").equals("3") ? "selected" : "" %>>3 학년</option>
        					<option value="4"<%= rs.getString("l_grade").equals("4") ? "selected" : "" %>>4 학년</option>
      					</select>
    				</div>
    			</div>
    			<br>
    			
    			<div class="row">
     				<div>
     	 				<label for="exampleSelect1" class="form-label mt-4">이수구분</label>
      					<select class="form-select" name="classification" id="classification">
        					<option value="전심"<%= rs.getString("l_classification").equals("전심") ? "selected" : "" %>>전심</option>
        					<option value="전핵"<%= rs.getString("l_classification").equals("전핵") ? "selected" : "" %>>전핵</option>
        					<option value="교필"<%= rs.getString("l_classification").equals("교필") ? "selected" : "" %>>교필</option>
        					<option value="교선"<%= rs.getString("l_classification").equals("교선") ? "selected" : "" %>>교선</option>
      					</select>
    				</div>
    			</div>
    			<br>
    			
    			<div class="row">
     				<label for="staticEmail" class="col-sm-2 col-form-label">강의실</label>
      				<div class="col-sm-10">
      					<input type="text" class="form-control" name="room" id="room" value='<%=rs.getString("l_room") %>'>
      				</div>
    			</div>
    			<br>
    			
    			<div class="row">
     				<label for="staticEmail" class="col-sm-2 col-form-label">사용교재</label>
      				<div class="col-sm-10">
      					<input type="text" class="form-control" name="book" id="book" value='<%=rs.getString("l_book") %>'>
      				</div>
    			</div>
    			<br>
    			
    			<!-- 여기까지함  -->
    			
    			
    			<div class="row">
     				<label for="staticEmail" class="col-sm-2 col-form-label">강의정원</label>
      				<div class="col-sm-10">
      					<input type="number" class="form-control" name="capacity" id="capacity" value='<%=rs.getString("l_capacity") %>'>
      				</div>
    			</div>
    			<br>
    			
    			<div class="row">
     				<label for="staticEmail" class="col-sm-2 col-form-label">&laquo;&laquo; 평가방법 &raquo;&raquo;</label>
    			</div>
    			<br>
    			
    			<div class="row">
     				<label for="staticEmail" class="col-sm-2 col-form-label">중간고사</label>
      				<div class="col-sm-10">
      					<input type="number" class="form-control" name="mid_exam" id="mid_exam" value='<%=rs.getString("l_midExam") %>'>
      				</div>
    			</div>
    			<br>
    			
    			<div class="row">
     				<label for="staticEmail" class="col-sm-2 col-form-label">기말고사</label>
      				<div class="col-sm-10">
      					<input type="number" class="form-control" name="final_exam" id="final_exam" value='<%=rs.getString("l_finalExam") %>'>
      				</div>
    			</div>
    			<br>
    			
    			<div class="row">
     				<label for="staticEmail" class="col-sm-2 col-form-label">과제</label>
      				<div class="col-sm-10">
      					<input type="number" class="form-control" name="task" id="task" value='<%=rs.getString("l_task") %>'>
      				</div>
    			</div>
    			<br>
    			
    			<div class="row">
     				<label for="staticEmail" class="col-sm-2 col-form-label">출석</label>
      				<div class="col-sm-10">
      					<input type="number" class="form-control" name="attendance" id="attendance" value='<%=rs.getString("l_attendance") %>'>
      				</div>
    			</div>
    			<br>
    			
    			<div class="row">
     				<label for="staticEmail" class="col-sm-2 col-form-label">기타</label>
      				<div class="col-sm-10">
      					<input type="number" class="form-control" name="etc" id="etc"value='<%=rs.getString("l_etc") %>'>
      				</div>
    			</div>
    			<br>
    			
    			<div class="row">
      				<div>
      					<label for="formFile" class="form-label mt-4">교재 이미지를 업로드 해주세요.</label>
      					<input class="form-control" type="file" name="BookImage">
    				</div>
    			</div>
    			<br>
    			
    			<div class="d-grid gap-2">
  					<input type="button" class="btn btn-primary" value="등록" onclick="CheckAddLecture()">
				</div>
 
			</form>
		</div>
		<%
		}
		if(rs!=null)
			rs.close();
		if(pstmt!=null)
			pstmt.close();
		if(conn!=null)
			conn.close();
		%>
	<jsp:include page="footer.jsp"/>

</body>
</html>