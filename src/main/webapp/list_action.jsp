<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ include file="db.jsp" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%
	request.setCharacterEncoding("utf-8");
	String empno = request.getParameter("empno");
	
	PreparedStatement pstmt = null;
	
	ResultSet rs = null;
	
	try{
		String sql = "select * from TBL_RESV_2504 where empno = ?";
		pstmt = con.prepareStatement(sql);
		pstmt.setString(1, empno);
		
		rs = pstmt.executeQuery();
		
		if(rs.next()){
			%>
			<jsp:forward page="suc.jsp"></jsp:forward>
			<%
		}else{
			%>
			<jsp:forward page="fail.jsp"></jsp:forward>
			<%
		}
	}catch(Exception e){
		e.printStackTrace();
	}
%>
</body>
</html>