<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<title>ケモノミエール｜質問画面</title>
<%-- チームのCSSファイルが決まったら、下のコメントを外してパスを合わせる --%>
<%-- <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css"> --%>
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
                Q<c:out value="${status.count}" />. <c:out value="${q.questionText}" />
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
</body>
</html>