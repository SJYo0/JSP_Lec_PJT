<%@ page contentType="text/html; charset=utf-8" %>
<html>
<head>
<link href="./resources/css/bootstrap.min.css" rel="stylesheet" />
<script type="text/javascript" src="./resources/js/validationch08.js"></script>
<title>강의 등록</title>
</head>
<body>
<!-- 내비게이션 바 -->
<%@ include file="menu.jsp" %>
<!-- 내비게이션 바 끝 -->

<div style="width:85%; height:85vh; float:left; padding:20px;">
	<div class="alert alert-dismissible alert-light" style="width:100%; height:100%; overflow-y:auto; overflow:scroll">
  		<h2 style="text-align:center;">강의 등록</h2>
		<div> <!-- css 적용 용도 div -->
			<form name="newLecture" action="./processAddLecture.jsp" method="post" enctype="multipart/form-data">
				
				<div class="row">
     				<label for="staticEmail" class="col-sm-2 col-form-label">학수번호</label>
      				<div class="col-sm-10">
      					<input type="text" class="form-control" name="lectureId" id="lectureId">
      				</div>
    			</div>
    			<br>
    			
				<div class="row">
     				<label for="staticEmail" class="col-sm-2 col-form-label">강의명</label>
      				<div class="col-sm-10">
      					<input type="text" class="form-control" name="lectureName" id="lectureName">
      				</div>
    			</div>
    			<br>
    			
				<div class="row">
     				<label for="staticEmail" class="col-sm-2 col-form-label">교수명</label>
      				<div class="col-sm-10">
      					<input type="text" class="form-control" name="prof" id="prof">
      				</div>
    			</div>
    			<br>
    			
				<div class="row">
     				<label for="staticEmail" class="col-sm-2 col-form-label">설명</label>
      				<div class="col-sm-10">
      					<textarea name="description" id="description"rows="2" cols="50"
      					class="form-control" placeholder="100자 이상 적어주세요."></textarea>
      				</div>
    			</div>
    			<br>
    			
				<div class="row">
     				<div>
     	 				<label for="exampleSelect1" class="form-label mt-4">강의시간</label>
      					<select class="form-select" name="time" id="time">
        					<option value="월 09:00~11:45(21,22)">월 09:00~11:45(21,22)</option>
        					<option value="월 12:00~14:45(23,24)">월 12:00~14:45(23,24)</option>
        					<option value="월 15:00~17:45(25,26)">월 15:00~17:45(25,26)</option>
        					<option value="화 09:00~11:45(21,22)">화 09:00~11:45(21,22)</option>
        					<option value="화 12:00~14:45(23,24)">화 12:00~14:45(23,24)</option>
        					<option value="화 15:00~17:45(25,26)">화 15:00~17:45(25,26)</option>
        					<option value="수 09:00~11:45(21,22)">수 09:00~11:45(21,22)</option>
        					<option value="수 12:00~14:45(23,24)">수 12:00~14:45(23,24)</option>
        					<option value="수 15:00~17:45(25,26)">수 15:00~17:45(25,26)</option>
        					<option value="목 09:00~11:45(21,22)">목 09:00~11:45(21,22)</option>
        					<option value="목 12:00~14:45(23,24)">목 12:00~14:45(23,24)</option>
        					<option value="목 15:00~17:45(25,26)">목 15:00~17:45(25,26)</option>
        					<option value="금 09:00~11:45(21,22)">금 09:00~11:45(21,22)</option>
        					<option value="금 12:00~14:45(23,24)">금 12:00~14:45(23,24)</option>
        					<option value="금 15:00~17:45(25,26)">금 15:00~17:45(25,26)</option>
      					</select>
    				</div>
    			</div>
    			<br>
    			
    			<div class="row">
     				<div>
     	 				<label for="exampleSelect1" class="form-label mt-4">개설학과</label>
      					<select class="form-select" name="major" id="major">
        					<option value="소프트웨어학과">소프트웨어학과</option>
        					<option value="실용음악과">실용음악과</option>
        					<option value="헤어미용학과">헤어미용학과</option>
        					<option value="모델연기학과">모델연기학과</option>
        					<option value="공연예술학과">공연예술학과</option>
        					<option value="조사병단">조사병단</option>
        					<option value="조리학과">조리학과</option>
      					</select>
    				</div>
    			</div>
    			<br>
    			
    			<div class="row">
     				<div>
     	 				<label for="exampleSelect1" class="form-label mt-4">학점</label>
      					<select class="form-select" name="score" id="score">
        					<option value="1">1 학점</option>
        					<option value="2">2 학점</option>
        					<option value="3">3 학점</option>
      					</select>
    				</div>
    			</div>
    			<br>
    			
    			<div class="row">
     				<div>
     	 				<label for="exampleSelect1" class="form-label mt-4">학년</label>
      					<select class="form-select" name="grade" id="grade">
        					<option value="1">1 학년</option>
        					<option value="2">2 학년</option>
        					<option value="3">3 학년</option>
        					<option value="4">4 학년</option>
      					</select>
    				</div>
    			</div>
    			<br>
    			
    			<div class="row">
     				<div>
     	 				<label for="exampleSelect1" class="form-label mt-4">이수구분</label>
      					<select class="form-select" name="classification" id="classification">
        					<option value="전심">전심</option>
        					<option value="전핵">전핵</option>
        					<option value="교필">교필</option>
        					<option value="교선">교선</option>
      					</select>
    				</div>
    			</div>
    			<br>
    			
    			<div class="row">
     				<label for="staticEmail" class="col-sm-2 col-form-label">강의실</label>
      				<div class="col-sm-10">
      					<input type="text" class="form-control" name="room" id="room">
      				</div>
    			</div>
    			<br>
    			
    			<div class="row">
     				<label for="staticEmail" class="col-sm-2 col-form-label">사용교재</label>
      				<div class="col-sm-10">
      					<input type="text" class="form-control" name="book" id="book">
      				</div>
    			</div>
    			<br>
    			
    			<!-- 여기까지함  -->
    			
    			
    			<div class="row">
     				<label for="staticEmail" class="col-sm-2 col-form-label">강의정원</label>
      				<div class="col-sm-10">
      					<input type="number" class="form-control" name="capacity" id="capacity">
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
      					<input type="number" class="form-control" name="mid_exam" id="mid_exam">
      				</div>
    			</div>
    			<br>
    			
    			<div class="row">
     				<label for="staticEmail" class="col-sm-2 col-form-label">기말고사</label>
      				<div class="col-sm-10">
      					<input type="number" class="form-control" name="final_exam" id="final_exam">
      				</div>
    			</div>
    			<br>
    			
    			<div class="row">
     				<label for="staticEmail" class="col-sm-2 col-form-label">과제</label>
      				<div class="col-sm-10">
      					<input type="number" class="form-control" name="task" id="task">
      				</div>
    			</div>
    			<br>
    			
    			<div class="row">
     				<label for="staticEmail" class="col-sm-2 col-form-label">출석</label>
      				<div class="col-sm-10">
      					<input type="number" class="form-control" name="attendance" id="attendance">
      				</div>
    			</div>
    			<br>
    			
    			<div class="row">
     				<label for="staticEmail" class="col-sm-2 col-form-label">기타</label>
      				<div class="col-sm-10">
      					<input type="number" class="form-control" name="etc" id="etc">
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
	</div>
</div>


<%@ include file="footer.jsp" %>
</body>
</html>