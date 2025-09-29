<%@page import="jakarta.websocket.SendResult"%>
<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.ArrayList" %>
<%@ page import="dto.Lecture" %>
<%@ page import="dao.LectureRepository" %>
<%@ page import="java.sql.*" %>
<%@ include file="dbconn.jsp" %>
<%@ page import="java.util.*" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
	Map<String, Object> login_user = (Map<String, Object>) session.getAttribute("user");	
	String l_id = request.getParameter("id");
	String id = (String) login_user.get("id");

	if (l_id == null || l_id.trim().equals("")) {
		response.sendRedirect("lectures.jsp");
		return;
	}

	// 1. 해당 강의 정보 가져오기
	PreparedStatement pstmt = null;
	ResultSet rs = null;

	String sql = "SELECT * FROM lecture WHERE l_id = ?";
	pstmt = conn.prepareStatement(sql);
	pstmt.setString(1, l_id);
	rs = pstmt.executeQuery();

	if (!rs.next()) {
		response.sendRedirect("exceptionNoBookId.jsp");
		return;
	}
	rs.close();
	pstmt.close();

	// 2. 중복 여부 확인
	sql = "SELECT * FROM SHIPPING WHERE id = ? AND l_id = ?";
	pstmt = conn.prepareStatement(sql);
	pstmt.setString(1, id);
	pstmt.setString(2, l_id);
	rs = pstmt.executeQuery();

	if (rs.next()) {
	    // 이미 있는 강의 → 중복 알림 페이지로
	    response.sendRedirect("alreadyCart.jsp");
	    rs.close();
	    pstmt.close();
	    conn.close();
	    return;
	}
	rs.close();
	pstmt.close();
	
	sql = "SELECT * FROM apply WHERE id = ? AND l_id = ?";
	pstmt = conn.prepareStatement(sql);
	pstmt.setString(1, id);
	pstmt.setString(2, l_id);
	rs = pstmt.executeQuery();

	if (rs.next()) {
	    // 이미 있는 강의 → 중복 알림 페이지로
	    response.sendRedirect("alreadyCart.jsp");
	    rs.close();
	    pstmt.close();
	    conn.close();
	    return;
	}
	rs.close();
	pstmt.close();

	// 3. 삽입
	sql = "INSERT INTO SHIPPING VALUES (?, ?)";
	pstmt = conn.prepareStatement(sql);
	pstmt.setString(1, id);
	pstmt.setString(2, l_id);
	pstmt.executeUpdate();

	pstmt.close();
	conn.close();

	response.sendRedirect("lectures.jsp");
%>
