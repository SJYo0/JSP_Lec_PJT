<%@ page contentType="text/html; charset=utf-8" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.net.URLDecoder" %>
<%@ page import="dto.Lecture" %>
<%@ page import="dao.LectureRepository" %>
<%
    request.setCharacterEncoding("UTF-8");
    String cartId = session.getId();     // 세션 ID를 cartId로 저장

    String shipping_cartId = "";
    String shipping_name = "";
    String shipping_shippingDate = "";
    String shipping_country = "";
    String shipping_zipCode = "";
    String shipping_addressName = "";

    Cookie[] cookies = request.getCookies();   // 클라이언트에서 보낸 쿠키 배열을 가져옴
	
	if(cookies!=null){
		for (int i = 0; i < cookies.length; i++) {
		    Cookie thisCookie = cookies[i];
		    String n = thisCookie.getName();
		    if (n.equals("Shipping_cartId"))
		        shipping_cartId = URLDecoder.decode((thisCookie.getValue()), "utf-8");
		    if (n.equals("Shipping_name"))
		        shipping_name = URLDecoder.decode((thisCookie.getValue()), "utf-8");
		    if (n.equals("Shipping_shippingDate"))
		        shipping_shippingDate = URLDecoder.decode((thisCookie.getValue()), "utf-8");
		    if (n.equals("Shipping_country"))
		        shipping_country = URLDecoder.decode((thisCookie.getValue()), "utf-8");
		    if (n.equals("Shipping_zipCode"))
		        shipping_zipCode = URLDecoder.decode((thisCookie.getValue()), "utf-8");
		    if (n.equals("Shipping_addressName"))
		        shipping_addressName = URLDecoder.decode((thisCookie.getValue()), "utf-8");
		}
	}
%>
<html>
<head>
<link rel="stylesheet" href="./resources/css/bootstrap.min.css"/>
<title>수강 정보</title>
</head>
<body>

<div class="container py-4">
  <%@ include file="menu.jsp" %>
  <%@ include file="dbconn.jsp" %>
<div style="width:80%; height:85vh; float:right; padding:20px 20px 20px 0px;">
  <div class="p-5 mb-4 bg-body-tertiary rounded-3">
    <div class="container-fluid py-5">
      <h1 class="display-5 fw-bold">수강 교재 주문</h1>
      <p class="col-md-8 fs-4">Order Info</p>
    </div>
  </div>

  <div class="row align-items-md-stretch alert alert-info">
    <div class="text-center">
      <h1>영수증</h1>
    </div>
  	  <div class="row justify-content-between">
	    <div class="col-4" align="left">
	      <strong>배송 주소</strong> <br> 
	      성명 : <% out.println(shipping_name); %><br>
	      우편번호 : <% out.println(shipping_zipCode); %><br>
	      주소 : <% out.println(shipping_addressName); %>(<% out.println(shipping_country); %>)<br>
	    </div>
		</div>

		<div class="py-5">
			<table class="table table-hover">
	        <tr>
	            <th class="text-center">강의</th>
	            <th class="text-center">교재</th>
	            <th class="text-center">가격</th>
	        </tr>
		  <%
	        String id = (String) login_user.get("id");  // 로그인된 사용자 ID
	
	        PreparedStatement pstmt = null;
	        ResultSet rs = null;
	        int totalPrice = 0;
	
	        String sql =  "SELECT l.* FROM apply JOIN lecture l ON apply.l_id = l.l_id WHERE apply.id = ?";  // 사용자별 수강 조회
	        pstmt = conn.prepareStatement(sql);
	        pstmt.setString(1, id);
	        rs = pstmt.executeQuery();
	        
	        while (rs.next()) {
	        	//int price=rs.getInt("l_price");
	        	//totalPrice += price;
   			 %>
			<tr>
			<td class="text-center"><em><%=rs.getString("l_name")%></em></td>
			<td class="text-center"><em><%=rs.getString("l_book")%></em></td>
			</tr>
			<%
			    }
	        if (rs!=null)
	    		rs.close();
	    	if (pstmt!=null)
	    		pstmt.close();
	    	if (conn!=null)
	    		conn.close();
			%>
			<tr>
			<td> </td>
			<td> </td>
			<td class="text-right"><strong>총액: </strong></td>
			</tr>
			</table>
			
			<a href="./shippingInfo.jsp" class="btn btn-secondary" role="button">이전</a>
			<a href="./thankCustomer.jsp" class="btn btn-success" role="button">주문 완료</a>
			<a href="./checkOutCancelled.jsp" class="btn btn-secondary" role="button">취소</a>
			
			</div>
		</div>
	</div>
	
</div>
</body>
</html>
	
	
    
