<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>fail</title>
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

input{
margin-top: 10px;
margin-left: 930px;
}
</style>
</head>
<body>
	<jsp:include page="header.jsp"></jsp:include>
	<jsp:include page="nav.jsp"></jsp:include>
	<section>
		<h3>좌석예매 정보가 존재하지 않습니다.</h3>
<input type="button" value="돌아가기" name="rollback" onclick="window.location.href ='list_join.jsp'">

	</section>
	<jsp:include page="footer.jsp"></jsp:include>
	<script type="text/javascript" src="check.js"></script>
</body>
</html>