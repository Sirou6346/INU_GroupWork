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
						src="${pageContext.request.contextPath}/images/${resultDiagnosis.imagePath}"
						alt="<c:out value='${resultDiagnosis.animalName}'/>"
						class="animal-image">
				</div>

				<div class="history-area">
					<h3 class="history-title">診断結果一覧</h3>
					<div class="history-list">

						<%-- サーブレットから渡された履歴リストの中身を1件ずつ取り出す
     historyに入れ、件数分だけ <div class="history-item">🐾 ...</div> を自動で繰り返し作る--%>
						<%-- <c:forEach var="history" items="${historyList}" begin="0" end="5">
							<div class="history-item">
								🐾
								<c:out value="${history.animalName}" />
								<span class="history-date"> (<c:out
										value="${history.diagnosedAt.toLocalDate()}" /> <c:out
										value="${history.diagnosedAt.toLocalTime().toString().substring(0, 5)}" />)
								</span>
							</div>
						</c:forEach> --%>

						<!-- 診断一覧をクリックすると過去の結果の詳細がダイアログで出るようにする -->
						<c:forEach var="history" items="${historyList}" begin="0" end="5">
							<button type="button" class="history-item history-item-btn"
								data-animal-name="<c:out value='${history.animalName}'/>"
								data-image-path="<c:out value='${history.imagePath}'/>"
								data-description="<c:out value='${history.description}'/>"
								data-diagnosed-at="<c:out value='${history.diagnosedAt}'/>">
								🐾
								<c:out value="${history.animalName}" />

								<span class="history-date"> (<c:out
										value="${history.diagnosedAt.toLocalDate()}" /> <c:out
										value="${history.diagnosedAt.toLocalTime().toString().substring(0, 5)}" />)
								</span>
							</button>
						</c:forEach>
						<!-- ここまで -->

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

				<p class="sub-heading">
					<svg class="star-emblem" viewBox="0 0 100 100" aria-hidden="true">
		<defs>
			<linearGradient id="goldLight" x1="0%" y1="0%" x2="100%" y2="100%">
				<stop offset="0%" stop-color="#fff8e7" />
				<stop offset="50%" stop-color="#f5d99b" />
				<stop offset="100%" stop-color="#c5a15b" />
			</linearGradient>
			<linearGradient id="goldDark" x1="0%" y1="0%" x2="100%" y2="100%">
				<stop offset="0%" stop-color="#c5a15b" />
				<stop offset="100%" stop-color="#8f6d31" />
			</linearGradient>
		</defs>
		<g stroke="#e6cf9c" stroke-width="1.6" stroke-linecap="round"
							opacity="0.85">
			<line x1="50" y1="50" x2="36" y2="18" />
						<line x1="50" y1="50" x2="64" y2="18" />
			<line x1="50" y1="50" x2="82" y2="36" />
						<line x1="50" y1="50" x2="82" y2="64" />
			<line x1="50" y1="50" x2="64" y2="82" />
						<line x1="50" y1="50" x2="36" y2="82" />
			<line x1="50" y1="50" x2="18" y2="64" />
						<line x1="50" y1="50" x2="18" y2="36" />
		</g>
		<polygon points="50,50 22,22 44,50" fill="url(#goldLight)" />
		<polygon points="50,50 22,22 50,44" fill="url(#goldDark)" />
		<polygon points="50,50 78,22 50,44" fill="url(#goldLight)" />
		<polygon points="50,50 78,22 56,50" fill="url(#goldDark)" />
		<polygon points="50,50 78,78 56,50" fill="url(#goldLight)" />
		<polygon points="50,50 78,78 50,56" fill="url(#goldDark)" />
		<polygon points="50,50 22,78 50,56" fill="url(#goldLight)" />
		<polygon points="50,50 22,78 44,50" fill="url(#goldDark)" />
		<polygon points="50,4 43,43 50,50" fill="url(#goldLight)" />
		<polygon points="50,4 57,43 50,50" fill="url(#goldDark)" />
		<polygon points="96,50 57,43 50,50" fill="url(#goldLight)" />
		<polygon points="96,50 57,57 50,50" fill="url(#goldDark)" />
		<polygon points="50,96 57,57 50,50" fill="url(#goldLight)" />
		<polygon points="50,96 43,57 50,50" fill="url(#goldDark)" />
		<polygon points="4,50 43,57 50,50" fill="url(#goldLight)" />
		<polygon points="4,50 43,43 50,50" fill="url(#goldDark)" />
	</svg>

					今日の運勢・特徴

					<svg class="star-emblem" viewBox="0 0 100 100" aria-hidden="true">
		<g stroke="#e6cf9c" stroke-width="1.6" stroke-linecap="round"
							opacity="0.85">
			<line x1="50" y1="50" x2="36" y2="18" />
						<line x1="50" y1="50" x2="64" y2="18" />
			<line x1="50" y1="50" x2="82" y2="36" />
						<line x1="50" y1="50" x2="82" y2="64" />
			<line x1="50" y1="50" x2="64" y2="82" />
						<line x1="50" y1="50" x2="36" y2="82" />
			<line x1="50" y1="50" x2="18" y2="64" />
						<line x1="50" y1="50" x2="18" y2="36" />
		</g>
		<polygon points="50,50 22,22 44,50" fill="url(#goldLight)" />
		<polygon points="50,50 22,22 50,44" fill="url(#goldDark)" />
		<polygon points="50,50 78,22 50,44" fill="url(#goldLight)" />
		<polygon points="50,50 78,22 56,50" fill="url(#goldDark)" />
		<polygon points="50,50 78,78 56,50" fill="url(#goldLight)" />
		<polygon points="50,50 78,78 50,56" fill="url(#goldDark)" />
		<polygon points="50,50 22,78 50,56" fill="url(#goldLight)" />
		<polygon points="50,50 22,78 44,50" fill="url(#goldDark)" />
		<polygon points="50,4 43,43 50,50" fill="url(#goldLight)" />
		<polygon points="50,4 57,43 50,50" fill="url(#goldDark)" />
		<polygon points="96,50 57,43 50,50" fill="url(#goldLight)" />
		<polygon points="96,50 57,57 50,50" fill="url(#goldDark)" />
		<polygon points="50,96 57,57 50,50" fill="url(#goldLight)" />
		<polygon points="50,96 43,57 50,50" fill="url(#goldDark)" />
		<polygon points="4,50 43,57 50,50" fill="url(#goldLight)" />
		<polygon points="4,50 43,43 50,50" fill="url(#goldDark)" />
	</svg>
				</p>
				<p class="animal-feature" style="color: #fff8e7;">
					<c:out value="${resultDiagnosis.description}" />
					<span
						style="display: inline-block; margin-top: 12px; color: #e6d4ff; font-size: 17px;">
						<c:choose>
							<c:when test="${resultDiagnosis.animalName == 'クマムシ'}">
								<strong style="color: #e6cf9c;">【特徴】</strong>無理な背伸びをせず、肩の力を抜いて自分のペースを守れる静かなサバイバー気質。
                             頑張りすぎたあとはしっかり休んでじっくりエネルギーを蓄えるのが得意。芯が強く寝れば大抵のことは何とかなるタイプ。</c:when>
							<c:when test="${resultDiagnosis.animalName == 'ウーパールーパー'}">
								<strong style="color: #e6cf9c;">【特徴】</strong>周囲にとげとげしい空気を持ち込まない、やわらかな平和主義者。
                             急かされるより自分のリズムで動くときに本来の魅力が発揮される。予想外の出来事に強い、マイペースで穏やかなタイプ。</c:when>
							<c:when test="${resultDiagnosis.animalName == 'ホシバナモグラ'}">
								<strong style="color: #e6cf9c;">【特徴】</strong>繊細な感覚で物事の本質や小さな変化に気づける、職人気質の探求者。
                             にぎやかな場所より落ち着いた環境でこそ集中力を発揮し、一つのことを深く掘り下げるのが得意なタイプ。</c:when>
							<c:when test="${resultDiagnosis.animalName == 'フクロモモンガ'}">
								<strong style="color: #e6cf9c;">【特徴】</strong>相手の気配や気持ちの変化にすぐ気づき、自然に寄り添える思いやり派。
                             周囲との調和を大切にでき、誰かと息を合わせて支え合う場面で力を発揮し、気づいたら誰かの支えになっているタイプ。</c:when>
							<c:when test="${resultDiagnosis.animalName == 'パンダ'}">
								<strong style="color: #e6cf9c;">【特徴】</strong>細かいことにこだわりすぎず、大きな安心感で場を和ませる癒やし系。
                             素直で、自分の「心地いい」や「好き」を大切にできる、おおらかで自然体な魅力の持ち主。一緒にいる人をリラックスさせるタイプ。</c:when>
							<c:when test="${resultDiagnosis.animalName == 'ラッコ'}">
								<strong style="color: #e6cf9c;">【特徴】</strong>楽しい気持ちやワクワクを周囲へ広げるのが得意な、無邪気で愛され上手なムードメーカー。
                             人と関わることでエネルギーが湧きやすく、その場をぱっと明るくする社交性を持っていて、周囲を笑顔にするタイプ。</c:when>
							<c:when test="${resultDiagnosis.animalName == 'オオカミ'}">
								<strong style="color: #e6cf9c;">【特徴】</strong>周囲の空気を読みつつも、肝心なところでは自分の判断軸をぶらさない芯のある現実派。
                             人の意見に流されず自分の考えを信じて進める頼もしさを持ちながら、一度懐に入れた相手には情に厚い一面もあるタイプ。</c:when>
							<c:when test="${resultDiagnosis.animalName == 'ミヤマオウム'}">
								<strong style="color: #e6cf9c;">【特徴】</strong>未知の領域にも臆せず飛び込める、高い知性と行動力をあわせ持つチャレンジャー。
                             やってみなければわからない面白さにワクワクできる人で、変化や新しい刺激を前向きに楽しめる、エネルギッシュなタイプ。</c:when>
							<c:when test="${resultDiagnosis.animalName == 'マーゲイ'}">
								<strong style="color: #e6cf9c;">【特徴】</strong>気になったものにはすっと近づき、自分の目で確かめたくなる身軽なハンター気質。
                             好奇心旺盛で、決まりきった枠よりも「面白そう！」という直感を原動力に動ける柔軟な探検家。思い立ったらすぐ動ける行動派タイプ。</c:when>
							<c:when test="${resultDiagnosis.animalName == 'テングザル'}">
								<strong style="color: #e6cf9c;">【特徴】</strong>枠にとらわれない自由な視点と、光るユーモアセンスを秘めた個性派。
                             人とは少し違う切り口やユニークな発想を自然に形にできる、独自のセンスを持っているアーティストタイプ。</c:when>
						</c:choose>
					</span>
				</p>

				<!-- 割合グラフ（animalStats の上位4種＋その他を自動表示） -->
				<div class="statistics-area">
				
					<%-- 全動物の診断回数の合計を計算 --%>
					<c:set var="totalCount" value="0" />
					<c:forEach var="stat" items="${animalStats}">
						<c:set var="totalCount" value="${totalCount + stat.count}" />
					</c:forEach>

					<p class="sub-heading"> 召喚されたケモノたち
						<span class="total-count">（総召喚数： <c:out value="${totalCount}" />体）</span>
					</p>

					<div class="chart-wrapper">
						<c:set var="p0" value="${not empty animalStats[0] ? animalStats[0].percentage : 0}" />
						<c:set var="p1" value="${not empty animalStats[1] ? animalStats[1].percentage : 0}" />
						<c:set var="p2" value="${not empty animalStats[2] ? animalStats[2].percentage : 0}" />
						<c:set var="p3" value="${not empty animalStats[3] ? animalStats[3].percentage : 0}" />
						<c:set var="e1" value="${p0}" />
						<c:set var="e2" value="${p0 + p1}" />
						<c:set var="e3" value="${p0 + p1 + p2}" />
						<c:set var="e4" value="${p0 + p1 + p2 + p3}" />

						<%-- 今回の動物が上位4種のどれかに一致するかを判定 --%>
						<c:set var="cur" value="${resultDiagnosis.animalName}" />
						<c:set var="m0" value="${animalStats[0].animalName == cur}" />
						<c:set var="m1" value="${animalStats[1].animalName == cur}" />
						<c:set var="m2" value="${animalStats[2].animalName == cur}" />
						<c:set var="m3" value="${animalStats[3].animalName == cur}" />
						<c:set var="mOther" value="${not (m0 or m1 or m2 or m3)}" />

						<div class="chart"
							style="background: conic-gradient(#7d3cb5 0% ${e1}%, #9b60cc ${e1}% ${e2}%, #b985e0 ${e2}% ${e3}%, #d5b2ef ${e3}% ${e4}%, #efe3f7 ${e4}% 100%);"></div>

						<ul class="chart-legend">
							<li class="${m0 ? 'is-current-animal' : ''}">
							<span class="legend-label">
							<span class="legend-dot" style="background: #7d3cb5;"></span>
							<c:out value="${animalStats[0].animalName}" />
							<c:if test="${m0}"><span class="current-badge">✦</span></c:if>
							</span>
							<span><fmt:formatNumber value="${p0}" maxFractionDigits="0" />%</span>
							</li>
							
							<li class="${m1 ? 'is-current-animal' : ''}">
							<span class="legend-label">
							<span class="legend-dot" style="background: #9b60cc;"></span>
							<c:out value="${animalStats[1].animalName}" />
							<c:if test="${m1}"><span class="current-badge">✦</span></c:if>
							</span>
							<span><fmt:formatNumber value="${p1}" maxFractionDigits="0" />%</span>
							</li>
							
							<li class="${m2 ? 'is-current-animal' : ''}">
							<span class="legend-label">
							<span class="legend-dot" style="background: #b985e0;"></span>
							<c:out value="${animalStats[2].animalName}" />
							<c:if test="${m2}"><span class="current-badge">✦</span></c:if>
							</span>
							<span><fmt:formatNumber value="${p2}" maxFractionDigits="0" />%</span>
							</li>
							
							<li class="${m3 ? 'is-current-animal' : ''}">
							<span class="legend-label">
							<span class="legend-dot" style="background: #d5b2ef;"></span>
							<c:out value="${animalStats[3].animalName}" />
							<c:if test="${m3}"><span class="current-badge">✦</span></c:if>
							</span>
							<span><fmt:formatNumber value="${p3}" maxFractionDigits="0" />%</span>
							</li>
							
							<li class="${mOther ? 'is-current-animal' : ''}">
							<span class="legend-label">
							<span class="legend-dot" style="background: #efe3f7;"></span> その他
							<c:if test="${mOther}"><span class="current-badge">✦</span></c:if>
							</span>
							<span><fmt:formatNumber value="${100 - e4 > 0 ? 100 - e4 : 0}" maxFractionDigits="0" />%</span>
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

	<audio id="bgm"
		src="${pageContext.request.contextPath}/audio/mata-ashita-to-te-wo-furu-yuugure-no-kaerimichi.mp3"
		loop preload="auto"></audio>
	<audio id="gacha-se"
		src="${pageContext.request.contextPath}/audio/シュワーン.mp3"
		preload="auto"></audio>
	<audio id="reveal-se"
		src="${pageContext.request.contextPath}/audio/キラーン.mp3" preload="auto"></audio>
	<button type="button" id="bgm-toggle"
		style="position: fixed; right: 20px; bottom: 20px; z-index: 9999;">♪
		BGM</button>

	<script>
		(() => {
			const bgm = document.getElementById("bgm");
			const se = document.getElementById("gacha-se");
			const revealSe = document.getElementById("reveal-se");
			const flippingCard = document.querySelector(".flipping-card");
			const btn = document.getElementById("bgm-toggle");
			if (!bgm || !btn) return;

			const KEY_ENABLED = "kemonomieru_bgm_enabled";
			const shouldPlay = sessionStorage.getItem(KEY_ENABLED) !== "false";
			let revealPlayed = false;
			let audioUnlocked = false;
			let initStarted = false;

			bgm.volume = 0.25;
			if (se) se.volume = 0.5;
			if (revealSe) revealSe.volume = 0.55;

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

			async function playRevealSe() {
				if (!revealSe || revealPlayed) return;
				revealPlayed = true;
				try {
					revealSe.currentTime = 0;
					await revealSe.play();
				} catch (e) {
					revealPlayed = false;
				}
			}

			function bindUnlockOnce(action) {
				const handler = async () => {
					audioUnlocked = true;
					document.removeEventListener("pointerdown", handler);
					document.removeEventListener("keydown", handler);
					await action();
				};
				document.addEventListener("pointerdown", handler, { once: true });
				document.addEventListener("keydown", handler, { once: true });
			}

			// カード回転アニメが終わったタイミングで「キラーん」
			if (flippingCard && revealSe) {
				flippingCard.addEventListener("animationend", (e) => {
					if (e.target !== flippingCard) return;
					if (audioUnlocked || shouldPlay) {
						playRevealSe();
					}
				});
			}

			function initAudio() {
				if (initStarted) return;
				initStarted = true;

				if (!shouldPlay) {
					updateButton();
					return;
				}

				if (se) {
					let bgmStarted = false;
					const startBgmOnce = async () => {
						if (bgmStarted) return;
						bgmStarted = true;
						await playBgm();
					};

					se.addEventListener("ended", startBgmOnce, { once: true });
					se.addEventListener("error", startBgmOnce, { once: true });

					se.currentTime = 0;
					se.play()
						.then(() => {
							audioUnlocked = true;
						})
						.catch(() => {
							bindUnlockOnce(async () => {
								try {
									se.currentTime = 0;
									await se.play();
								} catch (err) {
									await startBgmOnce();
								}
							});
						});
				} else {
					playBgm().then((ok) => {
						if (!ok) bindUnlockOnce(playBgm);
					});
				}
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

	<!-- 前田編集中 -->
	<dialog id="history-detail-dialog" class="animal-dialog">
<<<<<<< HEAD
		<span class="corner-star tl" aria-hidden="true">✦</span>
		<span class="corner-star tr" aria-hidden="true">✦</span>
		<span class="corner-star bl" aria-hidden="true">✦</span>
		<span class="corner-star br" aria-hidden="true">✦</span>
		<div class="dialog-inner">
			<button type="button" id="close-history-dialog" class="dialog-close" aria-label="閉じる">✕</button>
			<p class="dialog-sub">✦ 過去の診断結果 ✦</p>
			<div class="dialog-layout">
				<div class="dialog-left">
					<img id="dialog-animal-img" src="" alt="" class="dialog-animal-img">
				</div>
				<div class="dialog-right">
					<div class="dialog-animal-name-box">
						<h3 id="dialog-animal-name" class="dialog-animal-name"></h3>
					</div>
					<p id="dialog-animal-desc" class="dialog-animal-desc"></p>
					<p id="dialog-animal-feature" class="dialog-animal-feature"></p>
=======
	<div class="dialog-inner">
		<button type="button" id="close-history-dialog" class="dialog-close"
			aria-label="閉じる">✕</button>
		<p class="dialog-sub">✦ 過去の診断結果 ✦</p>
		<div class="dialog-layout">
			<div class="dialog-left">
				<img id="dialog-animal-img" src="" alt="" class="dialog-animal-img">
			</div>
			<div class="dialog-right">
				<div class="animal-name-box-sub">
					<h3 id="dialog-animal-name" class="dialog-animal-name"></h3>
					<br>
					<p id="dialog-animal-desc" class="dialog-animal-desc"></p>
					<br>
					<p id="dialog-animal-feature" class="dialog-animal-feature"></p>
					<br> <br>
>>>>>>> branch 'main' of https://github.com/Okada0102/KEMONOMIERU.git
					<p id="dialog-diagnosed-at" class="dialog-diagnosed-at"></p>
				</div>
			</div>
		</div>
	</dialog>
	<!-- ダイアログを開く処理（<dialog> より下に置く） -->
	<script>
		(() => {
			const contextPath = "${pageContext.request.contextPath}";
			const dialog = document.getElementById("history-detail-dialog");
			const closeBtn = document.getElementById("close-history-dialog");
			const nameEl = document.getElementById("dialog-animal-name");
			const imgEl = document.getElementById("dialog-animal-img");
			const descEl = document.getElementById("dialog-animal-desc");
			const dateEl = document.getElementById("dialog-diagnosed-at");

			const featureMap = {
					"クマムシ": "無理な背伸びをせず、肩の力を抜いて自分のペースを守れる静かなサバイバー気質。頑張りすぎたあとはしっかり休んでじっくりエネルギーを蓄えるのが得意。芯が強く寝れば大抵のことは何とかなるタイプ。",
					"ウーパールーパー": "周囲にとげとげしい空気を持ち込まない、やわらかな平和主義者。急かされるより自分のリズムで動くときに本来の魅力が発揮される。予想外の出来事に強い、マイペースで穏やかなタイプ。",
					"ホシバナモグラ": "繊細な感覚で物事の本質や小さな変化に気づける、職人気質の探求者。にぎやかな場所より落ち着いた環境でこそ集中力を発揮し、一つのことを深く掘り下げるのが得意なタイプ。",
					"フクロモモンガ": "相手の気配や気持ちの変化にすぐ気づき、自然に寄り添える思いやり派。周囲との調和を大切にでき、誰かと息を合わせて支え合う場面で力を発揮し、気づいたら誰かの支えになっているタイプ。",
					"パンダ": "細かいことにこだわりすぎず、大きな安心感で場を和ませる癒やし系。素直で、自分の「心地いい」や「好き」を大切にできる、おおらかで自然体な魅力の持ち主。一緒にいる人をリラックスさせるタイプ。",
					"ラッコ": "楽しい気持ちやワクワクを周囲へ広げるのが得意な、無邪気で愛され上手なムードメーカー。人と関わることでエネルギーが湧きやすく、その場をぱっと明るくする社交性を持っていて、周囲を笑顔にするタイプ。",
					"オオカミ": "周囲の空気を読みつつも、肝心なところでは自分の判断軸をぶらさない芯のある現実派。人の意見に流されず自分の考えを信じて進める頼もしさを持ちながら、一度懐に入れた相手には情に厚い一面もあるタイプ。",
					"ミヤマオウム": "未知の領域にも臆せず飛び込める、高い知性と行動力をあわせ持つチャレンジャー。やってみなければわからない面白さにワクワクできる人で、変化や新しい刺激を前向きに楽しめる、エネルギッシュなタイプ。",
					"マーゲイ": "気になったものにはすっと近づき、自分の目で確かめたくなる身軽なハンター気質。好奇心旺盛で、決まりきった枠よりも「面白そう！」という直感を原動力に動ける柔軟な探検家。思い立ったらすぐ動ける行動派タイプ。",
					"テングザル": "枠にとらわれない自由な視点と、光るユーモアセンスを秘めた個性派。人とは少し違う切り口やユニークな発想を自然に形にできる、独自のセンスを持っているアーティストタイプ。"
				};
			
			const buttons = document.querySelectorAll(".history-item-btn");
			console.log("history buttons count:", buttons.length);
	
			if (!dialog || !imgEl) {
				console.log("dialog or imgEl not found");
				return;
			}
	
			buttons.forEach((btn) => {
				btn.addEventListener("click", () => {
					const animalName = (btn.dataset.animalName || "").trim();
					const imagePath = (btn.dataset.imagePath || "").trim();
					const description = btn.dataset.description || "";
					const diagnosedAt = (btn.dataset.diagnosedAt || "").trim();

					// ここでクリックされた btn の animalName を使って【特徴】を表示
					const featureEl = document.getElementById("dialog-animal-feature");
					const featureText = featureMap[animalName];
					if (featureEl) {
						if (featureText) {
							featureEl.textContent = "【特徴】" + featureText;
							featureEl.style.display = "block";
						} else {
							featureEl.textContent = "【特徴】未登録（" + animalName + "）";
							featureEl.style.display = "block";
						}
					}
					
					console.log("clicked imagePath:", imagePath, "diagnosedAt:", diagnosedAt);
	
					if (nameEl) nameEl.textContent = animalName;
					
					if (descEl) {
						descEl.textContent = description.replaceAll("。", "。\n").trim();
						descEl.style.display = description ? "block" : "none";
					}
					if (dateEl) {
						const formattedDate = diagnosedAt ? diagnosedAt.replace("T", " ").slice(0, 16) : "";
						dateEl.textContent = formattedDate ? "診断日時：" + formattedDate : "";
						dateEl.style.display = formattedDate ? "block" : "none";
					}
	
					if (imagePath) {
						const cleanPath = imagePath.replace(/^\/?images\/?/, "");
						imgEl.src = contextPath + "/images/" + cleanPath;
						imgEl.alt = animalName;
						imgEl.style.display = "block";
					} else {
						imgEl.removeAttribute("src");
						imgEl.style.display = "none";
					}
	
					if (typeof dialog.showModal === "function") {
						dialog.showModal();
					} else {
						dialog.setAttribute("open", "");
					}
				});
			});
	
			closeBtn?.addEventListener("click", () => {
				dialog.close();
			});
	
			dialog.addEventListener("click", (e) => {
				if (e.target === dialog) {
					dialog.close();
				}
			});
		})();
	</script>
	<!-- ここまで -->

</body>
</html>