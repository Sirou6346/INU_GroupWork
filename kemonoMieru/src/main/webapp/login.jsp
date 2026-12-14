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

	<!-- 煙の変形フィルター -->
	<svg class="smoke-svg-defs"
	     xmlns="http://www.w3.org/2000/svg">
	    <filter id="smokeWobble"
	            x="-20%" y="-20%"
	            width="140%" height="140%">
	
	        <feTurbulence
	            type="fractalNoise"
	            baseFrequency="0.008 0.015"
	            numOctaves="2"
	            seed="7"
	            result="noise">
	
	            <animate
	                attributeName="baseFrequency"
	                values="0.007 0.013;0.012 0.021;0.007 0.013"
	                dur="28s"
	                repeatCount="indefinite"/>
	        </feTurbulence>
	
	        <feDisplacementMap
	            in="SourceGraphic"
	            in2="noise"
	            scale="28"
	            xChannelSelector="R"
	            yChannelSelector="G">
	
	            <animate
	                attributeName="scale"
	                values="18;38;18"
	                dur="24s"
	                repeatCount="indefinite"/>
	        </feDisplacementMap>
	    </filter>
	</svg>

	<!-- 動く煙 -->
	<div class="smoke-motion">
	
	    <img class="smoke-layer smoke-left"
	         src="${pageContext.request.contextPath}/images/mist-left.png">
	
	    <img class="smoke-layer smoke-right"
	         src="${pageContext.request.contextPath}/images/mist-right.png">
	
	    <img class="smoke-layer smoke-bottom"
	         src="${pageContext.request.contextPath}/images/mist-bottom.png">
	
	</div>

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
<<<<<<< HEAD
	
=======

	<!-- ↓ ここの「ログイン用BGMファイル名.mp3」を実際のファイル名に変えるだけ -->
	<audio id="bgm"
		src="${pageContext.request.contextPath}/audio/双子の秘密.mp3"
		loop preload="auto"></audio>
	<button type="button" id="bgm-toggle"
		style="position: fixed; right: 20px; bottom: 20px; z-index: 9999;">♪ BGM</button>

	<script>
		(() => {
			const bgm = document.getElementById("bgm");
			const btn = document.getElementById("bgm-toggle");
			// 他の画面と混ざらないようにログイン画面専用キーにしている
			const KEY_ENABLED = "kemonomieru_login_bgm_enabled";
			const KEY_TIME = "kemonomieru_login_bgm_time";

			const shouldPlay = sessionStorage.getItem(KEY_ENABLED) !== "false";
			const savedTime = parseFloat(sessionStorage.getItem(KEY_TIME) || "0");

			bgm.volume = 0.25;

			function updateButton() {
				btn.textContent = bgm.paused ? "♪ BGM OFF" : "♪ BGM ON";
			}

			function applySavedTime() {
				if (savedTime > 0 && bgm.duration && savedTime < bgm.duration) {
					bgm.currentTime = savedTime;
				}
			}

			bgm.addEventListener("loadedmetadata", () => {
				applySavedTime();
				if (shouldPlay) {
					bgm.play()
						.then(() => {
							sessionStorage.setItem(KEY_ENABLED, "true");
						})
						.catch(() => {
							const resumeOnInteract = () => {
								applySavedTime();
								bgm.play()
									.then(() => {
										sessionStorage.setItem(KEY_ENABLED, "true");
										updateButton();
									})
									.catch(() => {});
							};
							document.addEventListener("pointerdown", resumeOnInteract, { once: true });
						})
						.finally(updateButton);
				} else {
					updateButton();
				}
			});

			btn.addEventListener("click", async () => {
				if (bgm.paused) {
					try {
						applySavedTime();
						await bgm.play();
						sessionStorage.setItem(KEY_ENABLED, "true");
					} catch (e) {
						sessionStorage.setItem(KEY_ENABLED, "false");
					}
				} else {
					bgm.pause();
					sessionStorage.setItem(KEY_ENABLED, "false");
				}
				updateButton();
			});

			window.addEventListener("pagehide", () => {
				sessionStorage.setItem(KEY_TIME, String(bgm.currentTime || 0));
			});

			updateButton();
		})();
	</script>
>>>>>>> branch 'main' of https://github.com/Okada0102/KEMONOMIERU.git
</body>
</html>