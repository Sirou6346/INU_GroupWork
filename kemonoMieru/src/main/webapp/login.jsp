<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>ケモノミエール</title>
</head>
<body>
	<h1>ケモノミエール<br></h1>
	<h2>～あなたの中の動物が見えてくる～</h2>
	<form action="LoginServlet" method="post">
	
		ユーザー名：<input type="text" name="name"><br>
		パスワード：<input type="text" name="pass"><br>
		
		<!-- パスワードが一致しない場合のみ表示される -->
		<c:if test="${not empty errmsg}">
			<p style="color: red;">
			<c:out value="${errmsg}"/></p>
		</c:if>
		
		<input type="submit" value="ログイン">
	</form>
</body>
</html>