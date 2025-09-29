<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
<%@ page import="java.util.*" %>
<%@ page import="com.oreilly.servlet.*" %>
<%@ page import="com.oreilly.servlet.multipart.*" %>
<%@ page import="java.sql.*" %>
<%@ include file="dbconn.jsp" %>
<%
	request.setCharacterEncoding("utf-8");

	String filename="";
	String realFolder="C:\\Users\\서준용\\workspace_webServer\\.metadata\\.plugins\\org.eclipse.wst.server.core\\tmp0\\wtpwebapps\\WebServer_FinalEX_complete\\resources\\images";
	String encType="utf-8";
	int maxSize=5*1024*1024;
	
	MultipartRequest multi=new MultipartRequest(request, realFolder, maxSize, encType, new DefaultFileRenamePolicy());

	String lectureId=multi.getParameter("lectureId");
	String lectureName=multi.getParameter("lectureName");
	String prof=multi.getParameter("prof");
	String time=multi.getParameter("time");
	String major=multi.getParameter("major");
	int score=Integer.valueOf(multi.getParameter("score"));
	String description=multi.getParameter("description");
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
	ResultSet rs=null;
	
	String sql="SELECT * FROM lecture WHERE l_id=?";
	pstmt=conn.prepareStatement(sql);
	pstmt.setString(1, lectureId);
	rs=pstmt.executeQuery();
	
	
	if(rs.next()){
		if(fileName!=null){
			sql="UPDATE lecture SET l_name=?, l_prof=?, l_time=?, l_description=?, l_major=?, l_score=?, l_grade=?, l_classification=?, l_room=?, l_capacity=?, l_book=?, l_fileName=?, l_midExam=?, l_finalExam=?, l_task=?, l_attendance=?, l_etc=? WHERE l_id=?";
			pstmt=conn.prepareStatement(sql);
			pstmt.setString(1, lectureName);
			pstmt.setString(2, prof);
			pstmt.setString(3, time);
			pstmt.setString(4, description);
			pstmt.setString(5, major);
			pstmt.setInt(6, score);
			pstmt.setInt(7, grade);
			pstmt.setString(8, classification);
			pstmt.setString(9, room);
			pstmt.setInt(10, capacity);
			pstmt.setString(11, book);
			pstmt.setString(12, fileName);
			pstmt.setInt(13, mid_exam);
			pstmt.setInt(14, final_exam);
			pstmt.setInt(15, task);
			pstmt.setInt(16, attendance);
			pstmt.setInt(17, etc);
			pstmt.setString(18, lectureId);
			pstmt.executeUpdate();
		}else{
			sql="UPDATE lecture SET l_name=?, l_prof=?, l_time=?, l_description=?, l_major=?, l_score=?, l_grade=?, l_classification=?, l_room=?, l_capacity=?, l_book=?, l_midExam=?, l_finalExam=?, l_task=?, l_attendance=?, l_etc=? WHERE l_id=?";
			pstmt=conn.prepareStatement(sql);
			pstmt.setString(1, lectureName);
			pstmt.setString(2, prof);
			pstmt.setString(3, time);
			pstmt.setString(4, description);
			pstmt.setString(5, major);
			pstmt.setInt(6, score);
			pstmt.setInt(7, grade);
			pstmt.setString(8, classification);
			pstmt.setString(9, room);
			pstmt.setInt(10, capacity);
			pstmt.setString(11, book);
			pstmt.setInt(12, mid_exam);
			pstmt.setInt(13, final_exam);
			pstmt.setInt(14, task);
			pstmt.setInt(15, attendance);
			pstmt.setInt(16, etc);
			pstmt.setString(17, lectureId);
			pstmt.executeUpdate();
		}
	}
	if(pstmt!=null)
		pstmt.close();
	if(conn!=null)
		conn.close();
	
	response.sendRedirect("editLecture.jsp?edit=update");
%>