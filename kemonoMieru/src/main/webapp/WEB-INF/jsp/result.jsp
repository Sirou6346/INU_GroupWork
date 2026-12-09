<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt"%>
<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">

<title>ケモノミエール - 診断結果</title>

<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/style.css">
</head>

<!--  診断結果画面の背景設定(result-bg.pngを画面にぴったり表示するルール)を適用 -->
<body class="result-body">

	<!-- ガチャ演出：3Dカード回転＆光バースト -->
	<div class="gacha-stage" aria-hidden="true">
		<div class="gacha-3d-scene">
			<div class="flipping-card">
				<!-- 裏面：金枠フレーム ＋ 魔法陣 ＋ 三角形の目 -->
				<div class="card-face card-back">
					<div class="gold-frame">
						<div class="corner-star top-left">✦</div>
						<div class="corner-star top-right">✦</div>
						<div class="corner-star bottom-left">✦</div>
						<div class="corner-star bottom-right">✦</div>
						<div class="celestial-circle">
							<div class="triangle-eye">
								<div class="eye-pupil"></div>
							</div>
							<div class="eye-rays"></div>
						</div>
					</div>
				</div>

				<!-- 表面：動物は出さず、同じ枠＆紋章デザイン -->
				<div class="card-face card-front">
					<div class="gold-frame front-sigil-frame">
						<div class="corner-star top-left">✧</div>
						<div class="corner-star top-right">✧</div>
						<div class="corner-star bottom-left">✧</div>
						<div class="corner-star bottom-right">✧</div>
						<div class="front-emblem">
							<div class="front-star">✦</div>
							<div class="front-label">ARCANA</div>
						</div>
					</div>
				</div>
			</div>
		</div>
		<!-- 収束した瞬間に弾ける光 -->
		<div class="gacha-burst"></div>
	</div>
	
	<div class="result-container">
		<h1 class="result-title">診断結果</h1>

		<div class="result-grid">

			<!-- 左側：タロットカード ＋ 過去の診断結果 -->
			<div class="result-left">
				<div class="animal-image-area">
					<img
						src="${pageContext.request.contextPath}/${resultDiagnosis.imagePath}"
						alt="<c:out value='${resultDiagnosis.animalName}'/>"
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
						<c:out value="${resultDiagnosis.animalName}" />
					</h2>
				</div>

				<p class="sub-heading">── あなたの性格 ──</p>
				<p class="animal-feature">
					<c:out value="${resultDiagnosis.description}" />
				</p>

				<!-- 割合グラフ（animalStats の上位3種＋その他を自動表示） -->
				<div class="statistics-area">
					<p class="sub-heading">── 診断結果の割合 ──</p>
					<div class="chart-wrapper">
						<c:set var="p0" value="${not empty animalStats[0] ? animalStats[0].percentage : 0}" />
						<c:set var="p1" value="${not empty animalStats[1] ? animalStats[1].percentage : 0}" />
						<c:set var="p2" value="${not empty animalStats[2] ? animalStats[2].percentage : 0}" />
						<c:set var="e1" value="${p0}" />
						<c:set var="e2" value="${p0 + p1}" />
						<c:set var="e3" value="${p0 + p1 + p2}" />

						<div class="chart" style="background: conic-gradient(#8b4bc1 0% ${e1}%, #aa78d4 ${e1}% ${e2}%, #c99be8 ${e2}% ${e3}%, #e0c9f0 ${e3}% 100%);"></div>

						<ul class="chart-legend">
							<li>
								<span class="legend-label"><span class="legend-dot" style="background: #8b4bc1;"></span>
								<c:out value="${animalStats[0].animalName}" /></span>
								<span><fmt:formatNumber value="${p0}" maxFractionDigits="0" />%</span>
							</li>
							<li>
								<span class="legend-label"><span class="legend-dot" style="background: #aa78d4;"></span>
								<c:out value="${animalStats[1].animalName}" /></span>
								<span><fmt:formatNumber value="${p1}" maxFractionDigits="0" />%</span>
							</li>
							<li>
								<span class="legend-label"><span class="legend-dot" style="background: #c99be8;"></span>
								<c:out value="${animalStats[2].animalName}" /></span>
								<span><fmt:formatNumber value="${p2}" maxFractionDigits="0" />%</span>
							</li>
							<li>
								<span class="legend-label"><span class="legend-dot" style="background: #e0c9f0;"></span>
								その他</span>
								<span><fmt:formatNumber value="${100 - e3 > 0 ? 100 - e3 : 0}" maxFractionDigits="0" />%</span>
							</li>
						</ul>
					</div>
				</div>

				<div class="button-area">
					<a href="${pageContext.request.contextPath}/QuestionServlet"
						class="result-button">↻ もう一度診断する</a> <a
						href="${pageContext.request.contextPath}/TopServlet"
						class="result-button">⌂ トップへ</a>
				</div>
			</div>
		</div>
	</div>

</body>
</html>