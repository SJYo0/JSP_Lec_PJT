<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
<%@ page import="java.sql.*" %>
<%@ include file="dbconn.jsp" %>
<%
	String lectureId=request.getParameter("id");
	PreparedStatement pstmt=null;
	ResultSet rs=null;
	String sql="SELECT * FROM lecture";
	pstmt =conn.prepareStatement(sql);
	rs=pstmt.executeQuery();
	
	if(rs.next()){
		sql="DELETE FROM lecture WHERE l_id=?";
		pstmt=conn.prepareStatement(sql);
		pstmt.setString(1, lectureId);
		pstmt.executeUpdate();
	}else
		out.println("일치하는 도서가 없습니다.");
	
	if(rs!=null)
		rs.close();
	if(pstmt!=null)
		pstmt.close();
	if(conn!=null)
		conn.close();
	
	response.sendRedirect("editLecture.jsp?edit=delete");
	
%>
