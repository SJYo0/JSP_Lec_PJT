<%@page import="jakarta.websocket.SendResult"%>
<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.ArrayList" %>
<%@ page import="dto.Lecture" %>
<%@ page import="dao.LectureRepository" %>
<%
	String id=request.getParameter("id");
	if(id==null || id.trim().equals("")){
		response.sendRedirect("lectures.jsp");
		return;
	}
	
	LectureRepository dao=LectureRepository.getInstance();
	
	Lecture lecture=dao.getLectureById(id);
	if(lecture==null){
		response.sendRedirect("exceptionNoBookId.jsp");
	}
	
	ArrayList<Lecture> goodsList=dao.getAllLectures();
	Lecture goods=new Lecture();
	for(int i=0;i<goodsList.size();i++){
		goods=goodsList.get(i);
		if(goods.getLectureId().equals(id)){
			break;
		}
	}
	
	ArrayList<Lecture> list=(ArrayList<Lecture>) session.getAttribute("cartlist");
	if(list==null){
		list=new ArrayList<Lecture>();
		session.setAttribute("cartlist", list);
	}
	
	int cnt=0;
	Lecture goodsQnt=new Lecture();
	for(int i=0;i<list.size();i++){
		goodsQnt=list.get(i);
		if(goodsQnt.getLectureId().equals(id)){
			cnt++;
			int orderQuantity=goodsQnt.getQuantity()+1;
			goodsQnt.setQuantity(orderQuantity);
		}
	}
	if(cnt==0){
		goods.setQuantity(1);
		list.add(goods);
	}
	
	response.sendRedirect("lectures.jsp?id="+id);
%>