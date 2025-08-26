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
	String resvno = request.getParameter("resvno");
	String empno = request.getParameter("empno");
	String resvdate = request.getParameter("resvdate");
	String seatno = request.getParameter("seatno");
	
	PreparedStatement pstmt = null;
	
	try{
		String sql = "insert into TBL_RESV_2504 values(?,?,?,?)";
		pstmt = con.prepareStatement(sql);
		
		pstmt.setString(1, resvno);
		pstmt.setString(2, empno);
		pstmt.setString(3, resvdate);
		pstmt.setString(4, seatno);
		
		pstmt.executeUpdate();
		
		response.sendRedirect("index.jsp");
	}catch(Exception e){
		e.printStackTrace();
	}
%>
</body>
</html>