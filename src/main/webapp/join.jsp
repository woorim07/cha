<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>join</title>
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
		<h3>근무좌석예약</h3>
		<form action="action.jsp" name="frm">
			<div>
				<table border="1">
					<tr>
						<td>예약번호</td>
						<td><input type="text" name="resvno"></td>
						<td>예)20210001</td>
					</tr>
					<tr>
						<td>사원번호</td>
						<td><input type="text" name="empno"></td>
						<td>예)1001</td>
					</tr>
					<tr>
						<td>근무일자</td>
						<td><input type="text" name="resvdate"></td>
						<td>예)20211231</td>
					</tr>
					<tr>
						<td>좌석번호</td>
						<td><input type="text" name="seatno"></td>
						<td>예)S001~S009</td>
					</tr>
					<tr>
						<td colspan="3" style="text-align: center">
						<input type="submit" value="등록" name="join" onclick="return joincheck()">
						<input type="button" value="다시쓰기" name="reset" onclick="joinreset()">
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