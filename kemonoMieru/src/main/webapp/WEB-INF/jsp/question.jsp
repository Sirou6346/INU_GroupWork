<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<title>ケモノミエール｜質問画面</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
  <main class="question-container">
    <h1 class="page-title">質問画面</h1>

    <c:if test="${not empty errorMessage}">
      <p class="error-msg"><c:out value="${errorMessage}" /></p>
    </c:if>

    <c:choose>
      <c:when test="${empty questionList}">
        <p class="empty-msg">現在表示できる質問がありません。</p>
      </c:when>
      <c:otherwise>
        <form class="question-form" action="${pageContext.request.contextPath}/DiagnosisServlet" method="post">
          <c:forEach var="q" items="${questionList}" varStatus="status">
            <div class="question-box">
              <div class="question-title">
                <c:out value="${q.questionText}" />
              </div>
              <div class="choice-list">
                <c:forEach var="c" items="${q.choices}">
                  <label class="choice-item">
                    <input type="radio"
                           name="answer${status.count}"
                           value="<c:out value='${c.choiceCode}' />"
                           required>
                    <span class="choice-code"><c:out value="${c.choiceCode}" />：</span>
                    <span class="choice-text"><c:out value="${c.choiceText}" /></span>
                  </label>
                </c:forEach>
              </div>
            </div>
          </c:forEach>

          <button type="submit" class="submit-btn">診断する</button>
        </form>
      </c:otherwise>
    </c:choose>
  </main>

  <audio id="bgm"
    src="${pageContext.request.contextPath}/audio/bgm.mp3"
    loop preload="auto"></audio>
  <button type="button" id="bgm-toggle"
    style="position: fixed; right: 20px; bottom: 20px; z-index: 9999;">♪ BGM</button>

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