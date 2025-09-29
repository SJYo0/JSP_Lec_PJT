function CheckAddLecture() {
	
	var lectureId=document.getElementById("lectureId");
	var lectureName=document.getElementById("lectureName");
	var description=document.getElementById("description");
	var room=document.getElementById("room");
	var capacity=document.getElementById("capacity");
	var mid_exam=document.getElementById("mid_exam");
	var final_exam=document.getElementById("final_exam");
	var task=document.getElementById("task");
	var attendance=document.getElementById("attendance");
	var etc=document.getElementById("etc");
	
	//강의아이디 체크
	if (!check(/^[A-Z]{2}[0-9]{4,11}$/, lectureId, "[학수번호]\n알파벳 2개와 숫자를 조합하여 8~15자까지 입력하세요\n첫 글자는 반드시 알파벳으로 시작하세요."))
		return false;
	
	// 강의명 체크
	if (lectureName.value.length < 4 || lectureName.value.length > 50) {
		alert("[강의명]\n최소 4자에서 최대 50자까지 입력하세요.");
		lectureName.focus();
		return false;
	}
	
	// 상세설명 체크
	if (description.value.length < 10){
		alert("[상세설명]\n최소 10자 이상 입력하세요.");
		description.focus();
		return false;
	}
	
	// 강의정원 체크		
	if(capacity.value.length==0|| isNaN(capacity.value)){
			alert("[강의정원]\n 숫자만 입력하세요.");
			capacity.focus();
			return false;
		}
	//평가방법 체크
	if (mid_exam.value.trim().length == 0) {
	        alert("중간고사 점수를 입력하세요.");
	        document.getElementById("mid_exam").focus();
	        return false;
	    }
	    if (final_exam.value.trim().length == 0) {
	        alert("기말고사 점수를 입력하세요.");
	        document.getElementById("final_exam").focus();
	        return false;
	    }
	    if (task.value.trim().length == 0) {
	        alert("과제 점수를 입력하세요.");
	        document.getElementById("task").focus();
	        return false;
	    }
	    if (attendance.value.trim().length === 0) {
	        alert("출석 점수를 입력하세요.");
	        document.getElementById("attendance").focus();
	        return false;
	    }
	    if (etc.value.trim().length == 0) {
	        alert("기타 점수를 입력하세요.");
	        document.getElementById("etc").focus();
	        return false;
	    }
	var total = Number(mid_exam.value) + Number(final_exam.value) + Number(task.value) + Number(attendance.value) + Number(etc.value);
		if (isNaN(task.value) || isNaN(mid_exam.value) || isNaN(final_exam.value) || isNaN(attendance.value) ||isNaN(etc.value)) {
			alert("평가 항목에 숫자만 입력하세요.");
			return false;
		}
		if (total != 100) {
			alert("[평가 방법]의 총합이 100이 되어야 합니다. 현재 총합: " + total);
			return false;
		}
	function check(regExp, e, msg) {
		if (regExp.test(e.value)){
			return true;
		}
		alert(msg);
		e.focus();
		return false;
	}
	
	document.newLecture.submit()
}