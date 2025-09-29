<%@ page contentType="text/html; charset=utf-8" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!--삽입 --><%@ page import="java.sql.*" %>
<%@ page import="java.util.ArrayList" %>

<html>
<head>
<link href="./resources/css/bootstrap.min.css" rel="stylesheet" />
<title>수강신청 홈페이지</title>

</head>
<body>
<!-- 내비게이션 바 -->
<%@ include file="menu.jsp" %>
<!-- 내비게이션 바 끝 -->



<!-- 오른쪽 메인화면 -->
<div style="width:85%; height:85vh; float:left; padding:20px 20px 20px 0px;">
<div class="alert alert-dismissible alert-light" style="width:100%; height:100%; overflow-y:auto; overflow:scroll; padding:20px">
  <h2 style="text-align:center;">시간표 마법사</h2>
 	
 	<%
 		class Lecture {
        	private String name;
        	private String time;

        	public Lecture(String name, String time) {
            	this.name = name;
            	this.time = time;
        	}

        	public String getName() { return name; }
        	public String getTime() { return time; }
    	}

    	class LectureList {
        	private ArrayList<Lecture> lectures = new ArrayList<>();
        	private int num=0;

        	public void addLecture(Lecture lec) { lectures.add(lec); }
        	public ArrayList<Lecture> getLectures() { return lectures; }
			public void setNum(int num){ this.num=num; }
			public int getNum() { return this.num; }
        	
        	public boolean hasConflict(Lecture lec) {
        	    for (Lecture l : lectures) {
            	    if (l.getTime().equals(lec.getTime())) {
                	    return true;
                	}
            	}
            	return false;
        	}

        	public LectureList cloneList() {
            	LectureList newList = new LectureList();
            	for (Lecture lec : this.lectures) {
                	newList.addLecture(lec);
            	}
            	return newList;
        	}

        	public int size() {
            	return lectures.size();
        	}
    	}
	%>
 	
	<%@ include file="dbconn.jsp" %>
	<%
		String sessionId = (String) session.getAttribute("sessionId");
		ArrayList<Lecture> lectureList = new ArrayList<Lecture>();	
	
		PreparedStatement pstmt=null;
		ResultSet rs=null;
		String sql = "SELECT lecture.l_name, lecture.l_time " +
                "FROM shipping JOIN lecture ON shipping.l_id = lecture.l_id " +
                "WHERE shipping.id = ?";

   		pstmt = conn.prepareStatement(sql);
   		pstmt.setString(1, sessionId);
   		rs = pstmt.executeQuery();
	%>
 	<table class="table table-hover" style="float:center; width:100%; padding:10px;">
  <thead>
    <tr>
      <th scope="col" style="text-align:center">장바구니 신청 강의</th>
      <th scope="col" style="text-align:center">강의 시간</th>
    </tr>
  </thead>
  <tbody>
  <!-- 변경 -->
  	<%
  		while(rs.next()){
  			String name = rs.getString("l_name");
  			String time;
			
  			String ltime = rs.getString("l_time");
  			
  			if (ltime.equals("월 09:00~11:45(21,22)")){
  				time = "0";
  			}
  			else if(ltime.equals("월 12:00~14:45(23,24)")){
  				time = "1";
  			}
  			else if(ltime.equals("월 15:00~17:45(25,26)")){
  				time = "2";
  			}
  			
  			
  			else if(ltime.equals("화 09:00~11:45(21,22)")){
  				time = "3";
  			}
  			else if(ltime.equals("화 12:00~14:45(23,24)")){
  				time = "4";
  			}
  			else if(ltime.equals("화 15:00~17:45(25,26)")){
  				time = "5";
  			}
  			
  			
  			else if(ltime.equals("수 09:00~11:45(21,22)")){
  				time = "6";
  			}
  			else if(ltime.equals("수 12:00~14:45(23,24)")){
  				time = "7";
  			}
  			else if(ltime.equals("수 15:00~17:45(25,26)")){
  				time = "8";
  			}
  			
  			
  			else if(ltime.equals("목 09:00~11:45(21,22)")){
  				time = "9";
  			}
  			else if(ltime.equals("목 12:00~14:45(23,24)")){
  				time = "10";
  			}
  			else if(ltime.equals("목 15:00~17:45(25,26)")){
  				time = "11";
  			}
  			
  			
  			else if(ltime.equals("금 09:00~11:45(21,22)")){
  				time = "12";
  			}
  			else if(ltime.equals("금 12:00~14:45(23,24)")){
  				time = "13";
  			}
  			else if(ltime.equals("금 15:00~17:45(25,26)")){
  				time = "14";
  			} 
  			else{
  				time="0";
  			}
  			 			
  			Lecture lecture = new Lecture(name, time);
  			lectureList.add(lecture);
  	%>
  	<tr class="table-active" style="text-align:center;">
    	<td style="vertical-align:middle;"><%=rs.getString("l_name") %></td>
    	<td style="vertical-align:middle;"><%=rs.getString("l_time") %></td>
    </tr>
    <%
  		}
    %>
  </tbody>
</table>
	

	<%
		if (rs!=null)
			rs.close();
		if (pstmt!=null)
			pstmt.close();
		if (conn!=null)
			conn.close();
	%>
 

<%
    ArrayList<LectureList> result = new ArrayList<>();
    ArrayList<LectureList> queue = new ArrayList<>();
    
    LectureList init = new LectureList();
    queue.add(init);

    for (Lecture lec : lectureList) {
        ArrayList<LectureList> nextQueue = new ArrayList<>();

        for (LectureList curr : queue) {
        	
            nextQueue.add(curr);

            if (!curr.hasConflict(lec)) {
                LectureList newList = curr.cloneList();
                newList.addLecture(lec);
                nextQueue.add(newList);
            }
        }

        queue = nextQueue;
    }

    int maxCount = 0;
    for (LectureList l : queue) {
        if (l.size() > maxCount) {
            maxCount = l.size();
        }
    }
	
    int count=1;
    
    for (LectureList l : queue) {
        if (l.size() == maxCount) {
        	l.setNum(count);
        	count++;
            result.add(l);
        }
    }
%>


<%
	String link = "./time_magic.jsp?time_num=";
	for (LectureList l : result){	
		link += l.getNum();
%>
<a href=<%=link %> %>>
<button type="button" class="btn btn-info"><%=l.getNum() %>번 시간표</button>
</a>
<%
		link = "./time_magic.jsp?time_num=";
	}
%>

<%
	String time_num = request.getParameter("time_num");	
	
	if (time_num!=null){
	
	
	int use = Integer.parseInt(time_num);
	
	LectureList selectedList = null;
	for (LectureList l : result) {
	    if (l.getNum() == use) {
	        selectedList = l;
	        break;
	    }
	}

	String[][] timetable = new String[5][3]; 

	if (selectedList != null) {
	    for (Lecture lec : selectedList.getLectures()) {
	        int t = Integer.parseInt(lec.getTime());
	        int day = t / 3;  
	        int slot = t % 3; 

	        timetable[day][slot] = lec.getName();
	    }
	}
%>

<br><br><br>

<table border="1" 
       style="border-collapse:collapse; table-layout:fixed; width:100%; text-align:center; font-family:Arial; font-size:14px; background:white; color:black;">
  <tr>
    <th style="background:#eee; border:1px solid black; height:30px;">시간</th>
    <th style="background:#eee; border:1px solid black;">월</th>
    <th style="background:#eee; border:1px solid black;">화</th>
    <th style="background:#eee; border:1px solid black;">수</th>
    <th style="background:#eee; border:1px solid black;">목</th>
    <th style="background:#eee; border:1px solid black;">금</th>
  </tr>

<%
String[] timeLabels = {"09:00~11:45", "12:00~14:45", "15:00~17:45"};

for (int slot = 0; slot < 3; slot++) {
%>
  <tr>
    <th style="border:1px solid black; height:130px;"><%= timeLabels[slot] %></th>
<%
    for (int day = 0; day < 5; day++) {
        String cell = timetable[day][slot];
        if (cell == null) cell = "";
%>
    <td style="border:1px solid black;"><%= cell %></td>
<%
    }
%>
  </tr>
<%
}
%>
</table>
<%
	}
%>


</div>
</div>
<!-- 오른쪽 메인화면 -->


<%@ include file="footer.jsp" %>

</body>
</html>