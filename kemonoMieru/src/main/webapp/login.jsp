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
				<input type="text" id="name" name="name" maxlength="10" class="login-input">
			</div>

			<div class="login-group">
				<label for="pass">パスワード</label>
				<input type="password" id="pass" name="pass" maxlength="4" class="login-input">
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

	<audio id="bgm"
		src="${pageContext.request.contextPath}/audio/双子の秘密.mp3"
		loop preload="auto"></audio>
	<button type="button" id="bgm-toggle"
		style="position: fixed; right: 20px; bottom: 20px; z-index: 9999;">♪ BGM</button>

	<script>
		(() => {
			const bgm = document.getElementById("bgm");
			const se = document.getElementById("gacha-se");
			const btn = document.getElementById("bgm-toggle");
			if (!bgm || !btn) return;

			const KEY_ENABLED = "kemonomieru_bgm_enabled";
			const trackKey = (bgm.getAttribute("src") || "default").split("/").pop();
			const KEY_TIME = `kemonomieru_bgm_time_${trackKey}`;

			const shouldPlay = sessionStorage.getItem(KEY_ENABLED) !== "false";
			const savedTime = parseFloat(sessionStorage.getItem(KEY_TIME) || "0");
			let lastSavedAt = 0;

			bgm.volume = 0.25;
			if (se) se.volume = 0.5;

			function updateButton() {
				btn.textContent = bgm.paused ? "♪ BGM OFF" : "♪ BGM ON";
			}

			function saveTime(force = false) {
				const now = Date.now();
				if (!force && now - lastSavedAt < 500) return;
				lastSavedAt = now;
				sessionStorage.setItem(KEY_TIME, String(bgm.currentTime || 0));
			}

			function applySavedTime() {
				if (savedTime > 0 && Number.isFinite(bgm.duration) && savedTime < bgm.duration) {
					bgm.currentTime = savedTime;
				}
			}

			async function playBgm() {
				applySavedTime();
				try {
					await bgm.play();
					sessionStorage.setItem(KEY_ENABLED, "true");
					updateButton();
					return true;
				} catch (e) {
					updateButton();
					return false;
				}
			}

			function bindUnlockOnce(action) {
				const handler = async () => {
					document.removeEventListener("pointerdown", handler);
					document.removeEventListener("keydown", handler);
					await action();
				};
				document.addEventListener("pointerdown", handler, { once: true });
				document.addEventListener("keydown", handler, { once: true });
			}

			bgm.addEventListener("loadedmetadata", async () => {
				if (!shouldPlay) {
					updateButton();
					return;
				}
				if (se) {
					se.addEventListener("ended", playBgm, { once: true });
					try {
						se.currentTime = 0;
						await se.play();
					} catch (e) {
						bindUnlockOnce(async () => {
							try {
								se.currentTime = 0;
								await se.play();
							} catch (err) {
								await playBgm();
							}
						});
					}
				} else {
					const ok = await playBgm();
					if (!ok) bindUnlockOnce(playBgm);
				}
			});

			btn.addEventListener("click", async () => {
				if (bgm.paused) {
					const ok = await playBgm();
					if (!ok) sessionStorage.setItem(KEY_ENABLED, "false");
				} else {
					bgm.pause();
					sessionStorage.setItem(KEY_ENABLED, "false");
					updateButton();
				}
			});

			bgm.addEventListener("timeupdate", () => saveTime(false));
			document.addEventListener("click", (e) => {
				if (e.target.closest("a, button")) saveTime(true);
			});
			document.addEventListener("submit", () => saveTime(true), true);
			window.addEventListener("pagehide", () => saveTime(true));

			updateButton();
		})();
	</script>

</body>
</html>