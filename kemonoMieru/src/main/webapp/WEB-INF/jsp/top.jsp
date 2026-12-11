<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="model.User" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">

<title>ケモノミエール - トップ</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body class="top-page">

<div class="top-container">
	<c:if test="${not empty user}">
		<p class="top-welcome">ようこそ、<c:out value="${user.name}"/> 様</p>
	</c:if>

	<h1 class="top-title">ケモノミエール</h1>
	<p class="top-subtitle">～あなたの中の動物が見えてくる～</p>
	
	<div class="top-desc">
		3つの質問に直感で答えることで、<br>
		今のあなたの深層心理に眠る「守護動物」を導き出します。<br>
		心を落ち着けて、最も当てはまるものをお選びください。
	</div>

	<div class="top-button-area">
		<a href="QuestionServlet" class="top-button-main">診断スタート</a>
		<a href="LogoutServlet" class="top-button-sub">ログアウト</a>
	</div>
</div>

</body>
</html>