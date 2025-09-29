package dto;

import java.io.Serializable;

public class Lecture implements Serializable {

	private static final long serialVersionUID =-4274700572038677000L;
	
	private String Lecture_Name; // 강의명
	private String prof;		// 교수명
	private String lectureId;	// 강의코드
	private String Description;	// 설명
	private String Time;		// 강의시간
	private String major;		// 개설학과
	private int score;			// 학점 *
	private int grade;			// 학년 *
	private String classification; // 이수구분 (전심, 전필 등) *
	private String room;		// 강의실 *
	private int capacity;		// 강의정원 *
	// 평가방법 -----------
	private int mid_exam;		// 평가방법 중간고사 *
	private int final_exam;		// 평가방법 기말고사 *
	private int task;			// 평가방법 과제 *
	private int attendance;		// 평가방법 출석 *
	private int etc;			// 평가방법 기타 *
	private String book;		// 사용교재 *
	private String filename;	// 교재이미지
	
	private int quantity;
		
	
	
	
	public int getQuantity() {
		return quantity;
	}

	public void setQuantity(int quantity) {
		this.quantity = quantity;
	}

	public int getCapacity() {
		return capacity;
	}

	public void setCapacity(int capacity) {
		this.capacity = capacity;
	}

	public int getScore() {
		return score;
	}

	public void setScore(int score) {
		this.score = score;
	}

	public int getGrade() {
		return grade;
	}

	public void setGrade(int grade) {
		this.grade = grade;
	}

	public String getClassification() {
		return classification;
	}

	public void setClassification(String classification) {
		this.classification = classification;
	}

	public String getRoom() {
		return room;
	}

	public void setRoom(String room) {
		this.room = room;
	}

	public int getMid_exam() {
		return mid_exam;
	}

	public void setMid_exam(int mid_exam) {
		this.mid_exam = mid_exam;
	}

	public int getFinal_exam() {
		return final_exam;
	}

	public void setFinal_exam(int final_exam) {
		this.final_exam = final_exam;
	}

	public int getTask() {
		return task;
	}

	public void setTask(int task) {
		this.task = task;
	}

	public int getAttendance() {
		return attendance;
	}

	public void setAttendance(int attendance) {
		this.attendance = attendance;
	}

	public int getEtc() {
		return etc;
	}

	public void setEtc(int etc) {
		this.etc = etc;
	}

	public String getBook() {
		return book;
	}

	public void setBook(String book) {
		this.book = book;
	}
	
	public String getFilename() {
		return filename;
	}

	public void setFilename(String filename) {
		this.filename = filename;
	}

	public String getDescription() {
		return Description;
	}

	public void setDescription(String description) {
		Description = description;
	}

	public String getTime() {
		return Time;
	}

	public void setTime(String time) {
		Time = time;
	}

	public String getMajor() {
		return major;
	}

	public void setMajor(String major) {
		this.major = major;
	}

	public String getLectureId() {
		return lectureId;
	}

	public void setLectureId(String lectureId) {
		this.lectureId = lectureId;
	}

	public Lecture() {
		super();
	}
	
	public Lecture(String Lecture_Name, String prof) {
		this.Lecture_Name=Lecture_Name;
		this.prof=prof;
	}

	public String getLecture_Name() {
		return Lecture_Name;
	}

	public void setLecture_Name(String lecture_Name) {
		Lecture_Name = lecture_Name;
	}

	public String getProf() {
		return prof;
	}

	public void setProf(String prof) {
		this.prof = prof;
	}

}
