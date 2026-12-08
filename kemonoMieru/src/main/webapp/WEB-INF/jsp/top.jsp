<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="model.User" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>今日の動物タイトル診断 </title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
	<h1>今日の動物タイトル診断</h1>
	<a href="QuestionServlet">診断スタート</a>
	<a href="LogoutServlet">ログアウト</a>
</body>
</html>