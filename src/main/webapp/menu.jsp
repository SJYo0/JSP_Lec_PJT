<%@ page contentType="text/html; charset=utf-8" %>
<%@ page import="java.util.*" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
	Map<String, Object> login_user = (Map<String, Object>) session.getAttribute("user");
	String error = request.getParameter("error");
%>
<header>

<!-- 접속 시간 만들기 -- 자동 리프레쉬 (5장) -->
<!-- import 할때마다 processAddLecture.jsp의 경로 수정해주기 -->
<!-- import 할때마다 processUpdateLucture.jsp의 경로 수정해주기 -->

<div style="padding:20px">
	<nav class="navbar navbar-expand-lg bg-primary" data-bs-theme="dark">
  <div class="container-fluid">
    <a class="navbar-brand" href="#">수강신청</a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarColor01" aria-controls="navbarColor01" aria-expanded="false" aria-label="Toggle navigation">
      <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse" id="navbarColor01">
      <ul class="navbar-nav me-auto">
        <li class="nav-item">
          <a class="nav-link active" href="./lectures.jsp">Home
            <span class="visually-hidden">(current)</span>
          </a>
        </li>
        <li class="nav-item">
          <a class="nav-link" href="./cart.jsp">Cart</a>
        </li>
        <li class="nav-item">
          <a class="nav-link" href="<c:url value="/BoardListAction.do?pageNum=1"/>">게시판</a>
        </li>
<!--         <li class="nav-item">
          <a class="nav-link" href="#">About</a>
        </li>
        <li class="nav-item dropdown">
          <a class="nav-link dropdown-toggle" data-bs-toggle="dropdown" href="#" role="button" aria-haspopup="true" aria-expanded="false">Dropdown</a>
          <div class="dropdown-menu">
            <a class="dropdown-item" href="#">Action</a>
            <a class="dropdown-item" href="#">Another action</a>
            <a class="dropdown-item" href="#">Something else here</a>
            <div class="dropdown-divider"></div>
            <a class="dropdown-item" href="#">Separated link</a>
          </div>
        </li>  -->
      </ul>
      <div style="padding:10px">
		<ol class="breadcrumb" style="float:right; background:white">
  			<li class="breadcrumb-item"><a href="?language=ko">Korean</a></li>
  			<li class="breadcrumb-item"><a href="?language=en">English</a></li>
		</ol>
      </div>
      <form class="d-flex">
        <input class="form-control me-sm-2" type="search" placeholder="Search">
        <button class="btn btn-secondary my-2 my-sm-0" type="submit">Search</button>
      </form>
    </div>
  </div>
</nav>
</div>
</header>

<%
	if (error != null) {
		if (error.equals("1")){
%>
<div class="alert alert-dismissible alert-danger" style="position:absolute; top:250px; left:240px; z-index:90">
  	<a href="<c:url value='/lectures.jsp' />">
  	<button type="button" class="btn-close" data-bs-dismiss="alert"></button>
  	</a>
  	<strong>경고 !</strong> <br><br>
  	아이디와 비밀번호를 확인해주세요.
</div>
<%
		} else if(error.equals("2")){
%>
<div class="alert alert-dismissible alert-danger" style="position:absolute; top:500px; left:240px; z-index:90">
  	<a href="<c:url value='/lectures.jsp' />">
  	<button type="button" class="btn-close" data-bs-dismiss="alert"></button>
  	</a>
  	<strong>경고 !</strong> <br><br>
  	Admin 계정으로만 접근이 가능합니다. 
</div>
<%
		} else if(error.equals("3")){
%>
<div class="alert alert-dismissible alert-danger" style="position:absolute; top:600px; left:240px; z-index:90">
  	<a href="<c:url value='/lectures.jsp' />">
  	<button type="button" class="btn-close" data-bs-dismiss="alert"></button>
  	</a>
  	<strong>경고 !</strong> <br><br>
  	로그인 후 이용해주세요. 
</div>
<%
		}
	}
%>

<div style="width:15%; height:85vh; float:left; padding: 20px 0px 20px 20px; ">
	<div class="alert alert-dismissible alert-info" style="width:210px; height:100%; overflow-y:auto; align-items:center;">
		
		<c:choose>
			<c:when test="${empty user}">
			
		<form name="loginForm" action="<c:url value='/member/processLoginMember.jsp' />" method="post">
		<div>
  			<label class="form-label mt-4"><legend>로그인</legend></label>
  			
  			<div class="form-floating mb-3">
    			<input type="text" class="form-control" name="id" id="floatingInput" placeholder="ID 입력" style="width:180px; height:10px;">
    			<label for="floatingInput">ID</label>
  			</div>
  			<div class="form-floating">
    			<input type="password" class="form-control" name="password" id="floatingPassword" placeholder="Password" autocomplete="off" style="width:180px; height:10px">
    			<label for="floatingPassword">Password</label>
  			</div>
  			<br>
  			<button class="btn btn-lg btn-primary" type="submit" style="width:180px">로그인</button> <br><br>
  			<a href="<c:url value='/member/addMember.jsp' />">
  			<button type="button" class="btn btn-outline-warning" style="width:180px">회원가입</button>
  			</a>
  			<br>
  			<br>
  			<br>
  			<br>
		</div>
		</form>
		
			</c:when>
			<c:otherwise>
			<%
				String name = (String) login_user.get("name");
	        	String id = (String) login_user.get("id");
	        	Integer state = (Integer) login_user.get("state");
			%>
			
			<div>
  			<label class="form-label"><legend>회원정보</legend></label>
  			<h6>로그인 : <%=id %></h6> 
  			<h6>사용자명 : <%=name %></h6> 
  			<%
  				if (state==1){
  			%>
  			<h6>등급 : Admin</h6>
  			<%
  				} else {
  			%> 
  			<h6>등급 : 학생</h6>
  			<%
  				}
  			%>
  			<br>
  			<a href="./logout.jsp">
  			<button class="btn btn-warning" type="submit" style="width:180px">로그아웃</button>
  			</a>
  			<br>
  			<br>
  			<a href="<c:url value='/member/updateMember.jsp' />">
 			<button class="btn btn-lg btn-primary" type="button" style="width:180px">가입정보수정</button>
 			</a>
  			<br>
  			<br>
  			<a href="<c:url value='/time_magic.jsp' />">
 			<button class="btn btn-lg btn-primary" type="button" style="width:180px">시간표 마법사</button>
 			</a>
  			<br>
  			<br>
  			<a href="<c:url value='/time_table.jsp' />">
 			<button class="btn btn-lg btn-primary" type="button" style="width:180px">신청 시간표</button>
 			</a>
  			<br>
  			<br>
  			<br>
  			<br>
		</div>
		
		</c:otherwise>
		</c:choose>
			
			<a href="./lectures.jsp">
 			<button class="btn btn-lg btn-primary" type="button" style="width:180px">강의 목록</button>
 			</a>
 			
 			<br>
 			<br>
			
			<a href="./addLecture.jsp">
 			<button class="btn btn-lg btn-primary" type="button" style="width:180px">강의 등록</button>
 			</a>
 			
 			<br>
 			<br>
			
			<a href="./editLecture.jsp?edit=update">
 			<button class="btn btn-lg btn-primary" type="button" style="width:180px">강의 수정</button>
 			</a>
 			
 			<br>
 			<br>
			
			<a href="./editLecture.jsp?edit=delete">
 			<button class="btn btn-lg btn-primary" type="button" style="width:180px">강의 삭제</button>
 			</a>
 			
		
 <!--  		<div style="background:orange; width:120%; height:80px">
  			안녕하세요
  		</div>  -->
	</div>
</div>

<!-- 오른쪽 메인화면 
<div style="width:85%; height:85vh; float:left; padding:20px;">
<div class="alert alert-dismissible alert-light" style="width:100%; height:100%; overflow-y:auto; overflow:scroll">
  <h2 style="text-align:center;">강의 목록</h2>

 
</div>
</div>

-->
