<%@ page contentType="text/html; charset=utf-8" %>
<%@ page import="java.util.*" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
<link href="./resources/css/bootstrap.min.css" rel="stylesheet" />
<title>login</title>
</head>
<body>

<c:choose>
	<c:when test="${empty user}">
		<%
			response.sendRedirect("lectures.jsp?error=3");
		%>
	</c:when>
	<c:otherwise>
		<%
			Map<String, Object> login_user = (Map<String, Object>) session.getAttribute("user");
			Integer state = (Integer) login_user.get("state");
		%>

<img src="./resources/images/logo.jpg"/>
<form name="loginForm" action="j_security_check" method="post">
		<div>
  			<label class="form-label mt-4"><legend>로그인</legend></label>
  			<%
  				if (state==1) {
  			%>
  			<div class="form-floating mb-3">
    			<input type="text" class="form-control" name="j_username" id="floatingInput" placeholder="ID 입력" style="width:180px; height:10px;" value="admin">
    			<label for="floatingInput">ID</label>
  			</div>
  			<div class="form-floating">
    			<input type="password" class="form-control" name="j_password" id="floatingPassword" placeholder="Password" autocomplete="off" style="width:180px; height:10px" value="admin1234">
    			<label for="floatingPassword">Password</label>
  			</div>
  			<br>
  			<button class="btn btn-lg btn-primary" type="submit" style="width:180px">로그인</button>
		</div>
		</form>
		
		<script type="text/javascript">
			document.loginForm.submit();
		</script>
			<%
  				} else {
  					response.sendRedirect("lectures.jsp?error=2");
  				}
			%>
	</c:otherwise>		
</c:choose>
</body>
</html>