<%@ page contentType="text/html; charset=utf-8" %>
<html>
<head>
<link href="../resources/css/bootstrap.min.css" rel="stylesheet" />
<script type="text/javascript" src="../resources/js/validationch08.js"></script>
<title>회원 가입</title>

<script type="text/javascript">
	function checkForm() {
		if (!document.newMember.id.value) {
			alert("아이디를 입력하세요.");
			return false;
		}

		if (!document.newMember.password.value) {
			alert("비밀번호를 입력하세요.");
			return false;
		}

		if (document.newMember.password.value != document.newMember.password_confirm.value) {
			alert("비밀번호를 동일하게 입력하세요.");
			return false;
		}
	}
</script>

<div style="padding:20px ">
	<nav class="navbar navbar-expand-lg bg-primary" data-bs-theme="dark" style="margin: 0 auto;">
  	<div class="container-fluid"  >
   	 	<h1 style="color: white">회원가입</h1>
 	 </div>
</nav>
</div>
</head>
<body>


<div style="width:100%; height:85vh; float:left; padding:20px;">
	<div class="alert alert-dismissible alert-light" style="width:100%; height:100%; overflow-y:auto; overflow:scroll">
  		<h2 style="text-align:center;">가입 정보</h2>
		<div> <!-- css 적용 용도 div -->
			<form name="newMember" action="processAddMember.jsp" method="post" onsubmit="return checkForm()">
				
				<div class="row">
     				<label for="staticEmail" class="col-sm-2 col-form-label">아이디</label>
      				<div class="col-sm-10">
      					<input type="text" class="form-control" name="id" placeholder="id">
      				</div>
    			</div>
    			<br>
    			
				<div class="row">
     				<label for="staticEmail" class="col-sm-2 col-form-label">비밀번호</label>
      				<div class="col-sm-10">
      					<input type="text" class="form-control" name="password" placeholder="password">
      				</div>
    			</div>
    			<br>
    			
				<div class="row">
     				<label for="staticEmail" class="col-sm-2 col-form-label">비밀번호 확인</label>
      				<div class="col-sm-10">
      					<input type="text" class="form-control" name="password_confirm" placeholder="password confirm">
      				</div>
    			</div>
    			<br>
    			
    			<div class="row">
     				<label for="staticEmail" class="col-sm-2 col-form-label">이름</label>
      				<div class="col-sm-10">
      					<input type="text" class="form-control" name="name" placeholder="name">
      				</div>
    			</div>
    			<br>
    			
    			<div class="row">
     				<label for="staticEmail" class="col-sm-2 col-form-label">성별</label>
      				<div class="col-sm-10">
      					<input type="radio" name="gender" value="남" /> 남
      					<input type="radio" name="gender" value="여" /> 여
      				</div>
    			</div>
    			<br>
    			
				<div class="mb-3 row">
				<label class="col-sm-2">생일</label>
				<div class="col-sm-10  ">
				  <div class="row">
				  	<div class="col-sm-2">
						<input type="text" name="birthyy" maxlength="4"  class="form-control" placeholder="년(4자)" size="6"> 
					</div>
					<div class="col-sm-2">
					<select name="birthmm" class="form-select">
						<option value="">월</option>
						<option value="01">1</option>
						<option value="02">2</option>
						<option value="03">3</option>
						<option value="04">4</option>
						<option value="05">5</option>
						<option value="06">6</option>
						<option value="07">7</option>
						<option value="08">8</option>
						<option value="09">9</option>
						<option value="10">10</option>
						<option value="11">11</option>
						<option value="12">12</option>
					</select> 
					</div>
					<div class="col-sm-2">
					<input type="text" name="birthdd" maxlength="2" class="form-control" placeholder="일" size="4">
					</div>
				</div>
				</div>
			</div>
    			<br>
    			
    		<div class="mb-3 row">
			<label class="col-sm-2">이메일</label>
				<div class="col-sm-10">
				  <div class="row">
					<div class="col-sm-4">
						<input type="text" name="mail1" maxlength="50" class="form-control"  placeholder="email">
					</div> @
					<div class="col-sm-3">
						 <select name="mail2" class="form-select">
							<option>naver.com</option>
							<option>daum.net</option>
							<option>gmail.com</option>
							<option>skuniv.ac.kr</option>
						</select>
					</div>
				</div>		
			</div>		
		</div>
			<div class="mb-3 row">
				<label class="col-sm-2">전화번호</label>
				<div class="col-sm-3">
					<input name="phone" type="text" class="form-control" placeholder="phone" >

				</div>
			</div>
			<div class="mb-3 row">
				<label class="col-sm-2 ">주소</label>
				<div class="col-sm-5">
					<input name="address" type="text" class="form-control" placeholder="address">

				</div>
			
 		
			</div>
    			<div class="mb-3 row">
				<div class="col-sm-offset-2 col-sm-10 ">
					<input type="submit" class="btn btn-primary " value="등록 " > 
					<input type="reset" class="btn btn-danger " value="취소 " onclick="reset()" >
				</div>
			</div>
    		
			</form>
		</div>
	</div>
</div>
</body>
</html>