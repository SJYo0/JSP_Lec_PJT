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


	PreparedStatement pstmt=null;
	ResultSet rs=null;
	String sql="select * from lecture where l_id=?";
	pstmt=conn.prepareStatement(sql);
	pstmt.setString(1, l_id);
	rs=pstmt.executeQuery();

	rs.next();

	if(l_id==null || l_id.trim().equals("")){
		response.sendRedirect("lectures.jsp");
		return;
	}
	
	if(rs==null){
		response.sendRedirect("exceptionNoLectureId.jsp");
	}
	
	
	
	if (rs!=null)
		rs.close();
	if (pstmt!=null)
		pstmt.close();
	
	
	
	sql = "DELETE FROM apply WHERE id = ? AND l_id = ?";
	
	pstmt=conn.prepareStatement(sql);
	pstmt.setString(1, id);
	pstmt.setString(2, l_id);
	
	pstmt.executeUpdate();
	
	sql = "UPDATE lecture set l_count=l_count-1 where l_id=?";
	
	pstmt=conn.prepareStatement(sql);
	pstmt.setString(1, l_id);
	
	pstmt.executeUpdate();

	
	
	
	if (pstmt!=null)
		pstmt.close();
	if (conn!=null)
		conn.close();
	
	
	
	response.sendRedirect("cart.jsp");
%>