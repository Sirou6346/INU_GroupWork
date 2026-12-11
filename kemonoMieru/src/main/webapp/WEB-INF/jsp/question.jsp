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

  <!-- ↓ ここの「質問用BGMファイル名.mp3」を実際のファイル名に変えるだけ -->
  <audio id="bgm"
    src="${pageContext.request.contextPath}/audio/質問用BGMファイル名.mp3"
    loop preload="auto"></audio>
  <button type="button" id="bgm-toggle"
    style="position: fixed; right: 20px; bottom: 20px; z-index: 9999;">♪ BGM</button>

  <script>
    (() => {
      const bgm = document.getElementById("bgm");
      const btn = document.getElementById("bgm-toggle");
      // トップ・結果画面と混ざらないように専用キーにしている
      const KEY_ENABLED = "kemonomieru_question_bgm_enabled";
      const KEY_TIME = "kemonomieru_question_bgm_time";

      // ユーザーが明示的にOFFにしていなければ再生を試みる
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
              // 自動再生ブロック時は、選択肢をクリックした瞬間に再生開始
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
</body>
</html>