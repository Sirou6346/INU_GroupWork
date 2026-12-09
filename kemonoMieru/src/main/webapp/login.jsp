<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>ケモノミエール</title>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Noto+Serif+JP:wght@400;600;700&display=swap" rel="stylesheet">

<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body class="login-body">

	<div class="login-container">
		<h1 class="login-title">ケモノミエール</h1>
		<div class="title-divider">✦</div>
		<h2 class="login-subtitle">～あなたの中の動物が見えてくる～</h2>

		<form action="LoginServlet" method="post" class="login-form">
			<div class="login-group">
				<label for="name">ログインID</label>
				<input type="text" id="name" name="name" class="login-input">
			</div>

			<div class="login-group">
				<label for="pass">パスワード</label>
				<input type="password" id="pass" name="pass" class="login-input">
			</div>

			<!-- ログインIDが入力されていない場合のみ表示される -->
			<c:if test="${not empty errormsg}">
				<div class="login-error">
					<c:out value="${errormsg}"/>
				</div>
			</c:if>

			<!-- パスワードが一致しない場合のみ表示される -->
			<c:if test="${not empty errmsg}">
				<div class="login-error">
					<c:out value="${errmsg}"/>
				</div>
			</c:if>

			<div class="login-button-area">
				<input type="submit" value="ログイン" class="login-button">
			</div>
		</form>
	</div>

	<%-- <h1>ケモノミエール<br></h1>
	<h2>～あなたの中の動物が見えてくる～</h2>
	<form action="LoginServlet" method="post">
	
		ログインID：<input type="text" name="name"><br>
		パスワード：<input type="text" name="pass"><br>
		
		<!-- ログインIDが入力されていない場合のみ表示される -->
		<c:if test="${not empty errormsg}">
			<p style="color: red;">
			<c:out value="${errormsg}"/></p>
		</c:if>
		
		<!-- パスワードが一致しない場合のみ表示される -->
		<c:if test="${not empty errmsg}">
			<p style="color: red;">
			<c:out value="${errmsg}"/></p>
		</c:if>
		
		<input type="submit" value="ログイン">
	</form> --%>
</body>
</html>