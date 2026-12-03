<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="model.User" %>
<%
// セッションスコープからユーザー情報を取得
User loginUser = (User) session.getAttribute("loginUser");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>今日の動物タイトル診断</title>
</head>
<body>
	<h1>今日の動物タイトル診断</h1>
	<a href="Question">診断スタート</a>
	<a href="Logout">ログアウト</a>
</body>
</html>