<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<title>ケモノミエール｜質問画面</title>
<style>
  body {
    font-family: sans-serif;
    line-height: 1.6;
    max-width: 720px;
    margin: 24px auto;
    padding: 0 16px;
  }
  .question-box {
    border: 1px solid #ccc;
    border-radius: 8px;
    padding: 16px;
    margin-bottom: 20px;
  }
  .question-title {
    font-weight: bold;
    margin-bottom: 10px;
  }
  .choice-item {
    display: block;
    margin: 6px 0;
    cursor: pointer;
  }
  .error-msg {
    color: #c00;
    font-weight: bold;
    margin-bottom: 16px;
  }
  .submit-btn {
    padding: 10px 24px;
    font-size: 16px;
    cursor: pointer;
  }
</style>
</head>
<body>
  <h1>質問画面</h1>

  <c:if test="${not empty errorMessage}">
    <p class="error-msg"><c:out value="${errorMessage}" /></p>
  </c:if>

  <c:choose>
    <c:when test="${empty questionList}">
      <p>現在表示できる質問がありません。</p>
    </c:when>
    <c:otherwise>
      <form action="${pageContext.request.contextPath}/ResultServlet" method="post">
        <c:forEach var="q" items="${questionList}" varStatus="status">
          <div class="question-box">
            <div class="question-title">
              Q<c:out value="${q.questionNo}" />. <c:out value="${q.questionText}" />
            </div>
            <c:forEach var="c" items="${q.choices}">
              <label class="choice-item">
                <input type="radio"
                       name="answer${status.index + 1}"
                       value="<c:out value='${c.choiceCode}' />"
                       required>
                <c:out value="${c.choiceCode}" />： <c:out value="${c.choiceText}" />
              </label>
            </c:forEach>
          </div>
        </c:forEach>

        <button type="submit" class="submit-btn">診断する</button>
      </form>
    </c:otherwise>
  </c:choose>
</body>
</html>