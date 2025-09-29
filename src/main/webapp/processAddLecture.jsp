<%@ page language="java" contentType="text/html; charset=utf-8"%>
<%@ page import="com.oreilly.servlet.*" %>
<%@ page import="com.oreilly.servlet.multipart.*" %>
<%@ page import="java.util.*" %>
<!-- 삽입 -->
<%@ page import="java.sql.*" %>
<%@ include file="dbconn.jsp" %>
<!-- 삽입 완 -->
<%
	request.setCharacterEncoding("utf-8");
	
	String filename="";
	String realFolder="C:\\Users\\서준용\\workspace_webServer\\.metadata\\.plugins\\org.eclipse.wst.server.core\\tmp0\\wtpwebapps\\WebServer_FinalEX_complete\\resources\\images";
	int maxSize=5*1024*1024;
	String encType="utf-8";
	
	MultipartRequest multi=new MultipartRequest(request, realFolder,
			maxSize,encType,new DefaultFileRenamePolicy());
	
	String lectureName=multi.getParameter("lectureName");
	String prof=multi.getParameter("prof");
	String lectureId=multi.getParameter("lectureId");
	String description=multi.getParameter("description");
	String time=multi.getParameter("time");
	String major=multi.getParameter("major");
	int score=Integer.valueOf(multi.getParameter("score"));
	int grade=Integer.valueOf(multi.getParameter("grade"));
	String classification=multi.getParameter("classification");
	String room=multi.getParameter("room");
	String book=multi.getParameter("book");
	int capacity=Integer.valueOf(multi.getParameter("capacity"));
	int mid_exam=Integer.valueOf(multi.getParameter("mid_exam"));
	int final_exam=Integer.valueOf(multi.getParameter("final_exam"));
	int task=Integer.valueOf(multi.getParameter("task"));
	int attendance=Integer.valueOf(multi.getParameter("attendance"));
	int etc=Integer.valueOf(multi.getParameter("etc"));
	
	Enumeration files=multi.getFileNames();
	String fname=(String) files.nextElement();
	String fileName=multi.getFilesystemName(fname);
	
	PreparedStatement pstmt=null;
	
	String sql="insert into lecture values(?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)";
		
	pstmt=conn.prepareStatement(sql);
	pstmt.setString(1, lectureId);
	pstmt.setString(2, lectureName);
	pstmt.setString(3, prof);
	pstmt.setString(4, time);
	pstmt.setString(5, description);
	pstmt.setString(6, major);
	pstmt.setInt(7, score);
	pstmt.setInt(8, grade);
	pstmt.setString(9, classification);
	pstmt.setString(10, room);
	pstmt.setInt(11, capacity);
	pstmt.setString(12, book);
	pstmt.setString(13, fileName);
	pstmt.setInt(14, mid_exam);
	pstmt.setInt(15, final_exam);
	pstmt.setInt(16, task);
	pstmt.setInt(17, attendance);
	pstmt.setInt(18, etc);
	pstmt.setInt(19, 0);
	pstmt.executeUpdate();
	
	if (pstmt!=null)
		pstmt.close();
	if (conn!=null)
		conn.close();
	
	response.sendRedirect("lectures.jsp");
%>