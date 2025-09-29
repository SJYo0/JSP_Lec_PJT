package dao;

import java.util.ArrayList;
import dto.Lecture;

public class LectureRepository {
	
	private ArrayList<Lecture> listOfLectures=new ArrayList<Lecture>();
	

	public LectureRepository() {
		Lecture Lecture1=new Lecture("웹서버 컴퓨팅","이지영");
		Lecture1.setLectureId("CS1301");
		Lecture1.setDescription("백엔드개발을 위한 웹 서버 프로그래밍을 학습한다. \n웹 서버 프로그래밍 기술 중에서 수요가 높은 자바 기반 JSP를  중점적으로 학습하며,  웹서버컴퓨팅 핵심 기술인  자바서블릿 / MySQL / JDBC / 웹MVC모델을 학습한다. \r\n"
				+ "이러한 기술을 사용하여 웹 서버의 핵심 기능인 회원 가입 / 제품 등록 / 장바구니 / 데이터베이스 연동 / 게시판을 구현한 웹 쇼핑몰을 개발한다.");
		Lecture1.setTime("목 15:00 ~ 17:45(25,26)");
		Lecture1.setMajor("소프트웨어학과");
		Lecture1.setScore(3);
		Lecture1.setGrade(3);
		Lecture1.setClassification("전심");
		Lecture1.setCapacity(60);
		Lecture1.setRoom("북악관 6층 시스템소프트웨어실습실(620)");
		Lecture1.setMid_exam(10);
		Lecture1.setFinal_exam(50);
		Lecture1.setTask(20);
		Lecture1.setAttendance(10);
		Lecture1.setEtc(10);
		Lecture1.setBook("쉽게 배우는 JSP 웹 프로그래밍");
		Lecture1.setFilename("cs1301.jpg");
		
		Lecture Lecture2=new Lecture("감자탕 만들기","서준용");
		Lecture2.setLectureId("CK1234");
		Lecture2.setDescription("감자탕을 맛있게 만들어보자");
		Lecture2.setTime("화 12:00 ~ 14:45(23,24)");
		Lecture2.setMajor("조리학과");
		Lecture2.setScore(3);
		Lecture2.setGrade(1);
		Lecture2.setClassification("전핵");
		Lecture2.setCapacity(30);
		Lecture2.setRoom("혜인관 13층 조리실습실(1310)");
		Lecture2.setMid_exam(30);
		Lecture2.setFinal_exam(30);
		Lecture2.setTask(20);
		Lecture2.setAttendance(10);
		Lecture2.setEtc(10);
		Lecture2.setBook("너도 감자탕 쉽게 만들수 있다!");
		Lecture2.setFilename("cook.jpg");
		
		Lecture Lecture3=new Lecture("입체기동장치 실습","이성우");
		Lecture3.setLectureId("GT1234");
		Lecture3.setDescription("시간시나구에 위치한 훈련교장에서 입체기동장치 기초훈련을 받는다.");
		Lecture3.setTime("수 09:00 ~ 11:45(21,22)");
		Lecture3.setMajor("조사병단");
		Lecture3.setScore(3);
		Lecture3.setGrade(4);
		Lecture3.setClassification("전핵");
		Lecture3.setCapacity(20);
		Lecture3.setRoom("시간시나구 훈련교장");
		Lecture3.setMid_exam(20);
		Lecture3.setFinal_exam(40);
		Lecture3.setTask(20);
		Lecture3.setAttendance(10);
		Lecture3.setEtc(10);
		Lecture3.setBook("입체기동장치의 모든것 ");
		Lecture3.setFilename("fly.jpg");
		
		Lecture Lecture4=new Lecture("데이터베이스","김성석");
		Lecture4.setLectureId("CS1048");
		Lecture4.setDescription("소프트웨어학과는 기본적으로 데이터를 다루는 학문이다. 조직에 필요한 데이터를 선별하여 최적의 성능을 내도록 관리하는 것은 오래 전부터 매우 중요한 기술 중 하나로 간주되었으며, "
				+ "데이터베이스 관리시스템(DBMS)가 바로 그런 역할을 수행하는 소프트웨어이다. 따라서 이 과목에서는 DBMS의 역사 및 역할, 데이터베이스 구성 원리, "
				+ "데이터베이스 활용 방법 등을 이론과 실습을 통해 배운다.");
		Lecture4.setTime("화 09:00 ~ 11:45(21,22)");
		Lecture4.setMajor("소프트웨어학과");
		Lecture4.setScore(3);
		Lecture4.setGrade(3);
		Lecture4.setClassification("전심");
		Lecture4.setCapacity(40);
		Lecture4.setRoom("북악관 6층 컴퓨터과학강의실(608)");
		Lecture4.setMid_exam(30);
		Lecture4.setFinal_exam(30);
		Lecture4.setTask(20);
		Lecture4.setAttendance(10);
		Lecture4.setEtc(10);
		Lecture4.setBook("데이터베이스 개론");
		Lecture4.setFilename("data.jpg");
		
		listOfLectures.add(Lecture1);
		listOfLectures.add(Lecture2);
		listOfLectures.add(Lecture3);
		listOfLectures.add(Lecture4);
	}
	
	public ArrayList<Lecture> getAllLectures() {
		return listOfLectures;
	}
	
	private static LectureRepository instance = new LectureRepository();
	
	public static LectureRepository getInstance() {
		return instance;
	}
	
	public Lecture getLectureById(String lectureId) {
		Lecture LectureById=null;
		
		for (int i=0; i < listOfLectures.size(); i++) {
			Lecture lecture=listOfLectures.get(i);
			if (lecture!=null && lecture.getLectureId()!=null &&
			lecture.getLectureId().equals(lectureId)) {
				LectureById=lecture;
				break;
			}
		}
		return LectureById;
	}
	
	public void addLecture(Lecture lecture) {
		listOfLectures.add(lecture);
	}
	
}
