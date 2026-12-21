<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="model.User"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">

<title>ケモノミエール - トップ</title>
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/style.css">
</head>
<body class="top-page">

	<div class="top-container">
		<c:if test="${not empty user}">
			<p class="top-welcome">
				ようこそ、
				<c:out value="${user.name}" />
				様
			</p>
		</c:if>

		<h1 class="top-title">ケモノミエール</h1>
		<p class="top-subtitle">～あなたの中の動物が見えてくる～</p>

		<div class="top-desc">
			3つの質問に直感で答えることで、<br> 今のあなたの深層心理に眠る「守護動物」を導き出します。<br>
			心を落ち着けて、最も当てはまるものをお選びください。
		</div>

		<div class="top-button-area">
			<a href="QuestionServlet" class="top-button-main">診断スタート</a> <a
				href="LogoutServlet" class="top-button-sub">ログアウト</a>
		</div>
	</div>

	<audio id="bgm"
		src="${pageContext.request.contextPath}/audio/6月の遠雷.mp3" loop
		preload="auto"></audio>
	<button type="button" id="bgm-toggle"
		style="position: fixed; right: 20px; bottom: 20px; z-index: 9999;">♪
		BGM</button>

	<script>
	(() => {
		const bgm = document.getElementById("bgm");
		const btn = document.getElementById("bgm-toggle");
		if (!bgm || !btn) return;

		const KEY_ENABLED = "kemonomieru_bgm_enabled";
		const shouldPlay = sessionStorage.getItem(KEY_ENABLED) !== "false";
		let initStarted = false;

		bgm.volume = 0.25;

		function updateButton() {
			btn.textContent = bgm.paused ? "♪ BGM OFF" : "♪ BGM ON";
		}

		async function playBgm() {
			bgm.currentTime = 0;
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

		function initAudio() {
			if (initStarted) return;
			initStarted = true;
			if (!shouldPlay) {
				updateButton();
				return;
			}
			playBgm().then((ok) => {
				if (!ok) bindUnlockOnce(playBgm);
			});
		}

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

		if (bgm.readyState >= 1) {
			initAudio();
		} else {
			bgm.addEventListener("loadedmetadata", initAudio, { once: true });
		}

		updateButton();
	})();
</script>

</body>
</html>