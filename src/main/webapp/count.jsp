<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="UTF-8"%>
<%@ include file="dbconn.jsp" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%
String l_id = request.getParameter("id");

// 정원 조회
PreparedStatement pstmt1 = null;
ResultSet rs1 = null;

String sql1 = "SELECT l_capacity FROM lecture WHERE l_id = ?";
pstmt1 = conn.prepareStatement(sql1);
pstmt1.setString(1, l_id);
rs1 = pstmt1.executeQuery();

int capacity = 0;
if (rs1.next()) {
    capacity = rs1.getInt("l_capacity");
}
rs1.close();
pstmt1.close();

// 신청 인원 수 조회
sql1 = "SELECT COUNT(*) AS count FROM apply WHERE l_id = ?";
pstmt1 = conn.prepareStatement(sql1);
pstmt1.setString(1, l_id);
rs1 = pstmt1.executeQuery();

int Count = 0;
if (rs1.next()) {
    Count = rs1.getInt("count");
}
rs1.close();
pstmt1.close();
%>

</body>
</html>