<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
	<%@ include file="db.jsp" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>suc</title>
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

td{
text-align: center;
}
</style>
</head>
<body>
	<jsp:include page="header.jsp"></jsp:include>
	<jsp:include page="nav.jsp"></jsp:include>
	<%
		request.setCharacterEncoding("utf-8");
		String empno = request.getParameter("empno");
	%>
	<section>
		<h3>사원번호:<%=empno %>님의 좌석예약조회</h3>
		<div>
			<table border="1">
				<tr>
					<td>사원번호</td>
					<td>이름</td>
					<td>근무일자</td>
					<td>좌석번호</td>
					<td>좌석위치</td>
					<td>내선번호</td>
				</tr>
				<%
					PreparedStatement pstmt = null;
					ResultSet rs = null;
					
					String ymd ="";
					String newymd = "";
					
					try{
						String sql = "select em.empno, em.empname, re.resvdate,se.seatno, se.office, se.callno "+
								"from TBL_EMP_2504 em "+
								"join TBL_RESV_2504 re "+
								"on em.empno = re.empno and em.empno = ? "+
								"join TBL_SEAT_2504 se "+
								"on se.seatno = re.seatno "+
								"order by re.resvdate desc";
						pstmt = con.prepareStatement(sql);
							pstmt.setString(1, empno);
						
						rs = pstmt.executeQuery();
						while(rs.next()){
							ymd = rs.getString(3);
							newymd = ymd.substring(0, 4)+"년"+ymd.substring(4, 6)+"월"+ymd.substring(6, 8)+"일";
							
							%>
							<tr>
								<td><%=rs.getString(1) %></td>
								<td><%=rs.getString(2) %></td>
								<td><%=newymd %></td>
								<td><%=rs.getString(4) %></td>
								<td><%=rs.getString(5) %></td>
								<td><%=rs.getString(6) %></td>
							</tr>
							<%
						}
					}catch(Exception e){
						e.printStackTrace();
					}
				%>
			</table>
		</div>
	</section>
	<jsp:include page="footer.jsp"></jsp:include>
	<script type="text/javascript" src="check.js"></script>
</body>
</html>