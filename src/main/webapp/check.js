function joincheck() {
	if (document.frm.resvno.value == '') {
		document.frm.resvno.focus();
		alert("예약번호가 입력되지않았습니다.");

		return false;
	} else if (document.frm.empno.value == '') {
		document.frm.empno.focus();
		alert("사원번호가 입력되지않았습니다.");

		return false;
	} else if (document.frm.resvdate.value == '') {
		document.frm.resvdate.focus();
		alert("근무일자가 입력되지않았습니다.");

		return false;
	} else if (document.frm.seatno.value == '') {
		document.frm.seatno.focus();
		alert("좌석번호가 입력되지않았습니다.");

		return false;
	}else{
		alert("좌석예약정보가 등록되었습니다!");
		document.frm.submit();
		
		return true;
	}
}

function joinreset(){
	alert("정보를 지우고 처음부터 다시 입력합니다!");
	document.frm.resvno.value ="";
	document.frm.empno.value ="";
	document.frm.resvdate.value ="";
	document.frm.seatno.value ="";
}

function listjoincheck(){
	if(document.list_frm.empno.value == ''){
		document.list_frm.empno.focus();
		alert("사원번호가 입력되지 않았습니다.");
		
		return false;
	}else{
		document.list_frm.submit();
		
		return true;
	}
}