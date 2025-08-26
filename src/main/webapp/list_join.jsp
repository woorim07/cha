<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>list_join</title>
<style>
* {
	margin: 0;
	padding: 0;
}

section {
	width: 100%;
	height: calc(100vh - 130px);
	background-color: #ddd;
}

section h3 {
	text-align: center;
	font-weight: bold;
}

div{
display: flex;
justify-content: center;
}
</style>
</head>
<body>
	<jsp:include page="header.jsp"></jsp:include>
	<jsp:include page="nav.jsp"></jsp:include>
	<section>
		<h3>좌석예약조회</h3>
		<form action="list_action.jsp" name="list_frm">
			<div>
				<table border="1">
					<tr>
						<td>사원번호를 입력하시오.</td>
						<td><input type="text" name="empno"></td>
					</tr>
					<tr>
						<td colspan="2" style="text-align: center">
						<input type="submit" value="좌석예약조회" name="listjoin" onclick="return listjoincheck()">
						<input type="button" value="홈으로" name="home" onclick="window.location.href ='index.jsp'">
						</td>
					</tr>
				</table>
			</div>
		</form>
	</section>
	<jsp:include page="footer.jsp"></jsp:include>
	<script type="text/javascript" src="check.js"></script>
</body>
</html>