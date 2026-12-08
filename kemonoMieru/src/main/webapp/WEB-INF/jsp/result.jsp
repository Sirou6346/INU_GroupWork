<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">

<!-- レスポンシブ対応を有効にする設定(画面の横幅が狭い端末で見たときに文字が小さくなりすぎない) -->
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>ケモノミエール - 診断結果</title>

<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/style.css">
</head>

<!--  診断結果画面の背景設定(result-bg.pngを画面にぴったり表示するルール)を適用 -->
<body class="result-body">

	<div class="result-container">
		<h1 class="result-title">診断結果</h1>

		<div class="result-grid">

			<!-- 左側：タロットカード ＋ 過去の診断結果 -->
			<div class="result-left">
				<div class="animal-image-area">
					<img
						src="${pageContext.request.contextPath}/${resultAnimal.imagePath}"
						alt="<c:out value='${resultAnimal.animalName}'/>"
						class="animal-image">
				</div>

				<div class="history-area">
					<h3 class="history-title">── 過去の診断結果 ──</h3>
					<div class="history-list">

	<%-- サーブレットから渡された履歴リストの中身を1件ずつ取り出す
     historyに入れ、件数分だけ <div class="history-item">🐾 ...</div> を自動で繰り返し作る--%>
						<c:forEach var="history" items="${historyList}" begin="0" end="2">
							<div class="history-item">
								🐾
								<c:out value="${history.animalName}" />
								<span class="history-date">(<c:out
										value="${history.diagnosedAt.toLocalDate()}" />)
								</span>
							</div>
						</c:forEach>
					</div>
				</div>
			</div>

			<!-- 右側：動物名・性格・割合グラフ・ボタン -->
			<div class="result-right">
				<p class="sub-heading">✦ あなたの中にいる動物は… ✦</p>
				<div class="animal-name-box">
					<h2 class="animal-name">
						<c:out value="${resultAnimal.animalName}" />
					</h2>
				</div>

				<p class="sub-heading">── あなたの性格 ──</p>
				<p class="animal-feature">
					<c:out value="${resultAnimal.description}" />
				</p>

				<!-- 割合グラフ（今日の全員分の統計を動的表示） -->
				<div class="statistics-area">
					<p class="sub-heading">── 本日の診断結果の割合 ──</p>
					<div class="chart-wrapper">
						<!-- Javaで作った conic-gradient を style に適用 -->
						<div class="chart" style="background: ${chartGradient};"></div>

						<ul class="chart-legend">
							<li><span class="legend-label"><span
									class="legend-dot" style="background: #8b4bc1;"></span> <c:out
										value="${statNames[0]}" /></span> <span>${statPercents[0]}%</span></li>
							<li><span class="legend-label"><span
									class="legend-dot" style="background: #aa78d4;"></span> <c:out
										value="${statNames[1]}" /></span> <span>${statPercents[1]}%</span></li>
							<li><span class="legend-label"><span
									class="legend-dot" style="background: #c99be8;"></span> <c:out
										value="${statNames[2]}" /></span> <span>${statPercents[2]}%</span></li>
							<li><span class="legend-label"><span
									class="legend-dot" style="background: #e0c9f0;"></span> <c:out
										value="${statNames[3]}" /></span> <span>${statPercents[3]}%</span></li>
						</ul>
					</div>
				</div>

				<div class="button-area">
					<a href="${pageContext.request.contextPath}/QuestionServlet"
						class="result-button">↻ もう一度診断する</a> <a
						href="${pageContext.request.contextPath}/top.jsp"
						class="result-button">⌂ トップへ</a>
				</div>
			</div>
		</div>
	</div>

</body>
</html>