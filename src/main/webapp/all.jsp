<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
	<%@ include file="db.jsp" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>all</title>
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
	<section>
		<h3>부서별근무일수집계</h3>
		<div>
			<table border="1">
				<tr>
					<td>사원번호</td>
					<td>이름</td>
					<td>부서명</td>
					<td>근무일수</td>
				</tr>
				<%
					PreparedStatement pstmt = null;
					ResultSet rs = null;
					

					String dept = "";
					try{
						String sql = "select em.empno,em.empname,em.deptcode,count(resvdate) as coday "+
								"from TBL_EMP_2504 em "+
								"JOIN TBL_RESV_2504 re "+
								"ON em.empno = re.empno "+
								"group by em.empno, em.empname, em.deptcode "+
								"order by em.deptcode asc";
						pstmt = con.prepareStatement(sql);
						
						rs = pstmt.executeQuery();
						while(rs.next()){
							dept = rs.getString(3);
							
							if(dept.equals("30")){
								dept = "구매팀";
							}else if(dept.equals("20")){
								dept = "총무팀";
							}else if(dept.equals("10")){
								dept = "영업팀";
							}
							
							%>
							<tr>
								<td><%=rs.getString(1) %></td>
								<td><%=rs.getString(2) %></td>
								<td><%=dept %></td>
								<td><%=rs.getString(4) %></td>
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