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