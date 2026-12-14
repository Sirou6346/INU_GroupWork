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

<audio id="bgm"
	src="${pageContext.request.contextPath}/audio/mata-ashita-to-te-wo-furu-yuugure-no-kaerimichi.mp3"
	loop preload="auto"></audio>
<button type="button" id="bgm-toggle"
	style="position: fixed; right: 20px; bottom: 20px; z-index: 9999;">♪ BGM</button>

<script>
	(() => {
		const bgm = document.getElementById("bgm");
		const btn = document.getElementById("bgm-toggle");
		const KEY_ENABLED = "kemonomieru_bgm_enabled";
		const KEY_TIME = "kemonomieru_bgm_time";

		const savedEnabled = sessionStorage.getItem(KEY_ENABLED) === "true";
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
			if (savedEnabled) {
				bgm.play()
					.catch(() => {
						// 自動再生がブロックされた場合は、画面内の最初の操作で再開する
						const resumeOnInteract = () => {
							applySavedTime();
							bgm.play().then(updateButton).catch(() => {});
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

</body>
</html>