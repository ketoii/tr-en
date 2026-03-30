<!DOCTYPE html>
<html lang="tr">
<head>
  <meta charset="UTF-8" />
  <meta
    name="viewport"
    content="width=device-width, initial-scale=1, viewport-fit=cover, user-scalable=no"
  />
  <meta name="apple-mobile-web-app-capable" content="yes" />
  <meta name="apple-mobile-web-app-status-bar-style" content="black-translucent" />
  <meta name="theme-color" content="#0f172a" />
  <title>English Trainer</title>

  <style>
    :root{
      --bg:#0f172a;
      --bg2:#111827;
      --panel:#1e293b;
      --card:#111827;
      --line:#334155;
      --text:#f8fafc;
      --muted:#94a3b8;
      --blue:#3b82f6;
      --green:#22c55e;
      --red:#ef4444;
      --yellow:#f59e0b;
      --shadow:0 12px 30px rgba(0,0,0,.28);
      --radius:20px;
    }

    *{
      box-sizing:border-box;
      -webkit-tap-highlight-color: transparent;
    }

    html, body{
      margin:0;
      padding:0;
      background:linear-gradient(180deg,var(--bg),var(--bg2));
      color:var(--text);
      font-family:-apple-system,BlinkMacSystemFont,"SF Pro Text","Helvetica Neue",Arial,sans-serif;
      min-height:100%;
      overscroll-behavior:none;
    }

    body{
      padding-top:max(14px, env(safe-area-inset-top));
      padding-bottom:max(18px, env(safe-area-inset-bottom));
      padding-left:max(12px, env(safe-area-inset-left));
      padding-right:max(12px, env(safe-area-inset-right));
    }

    .app{
      max-width:430px;
      margin:0 auto;
      min-height:calc(100vh - env(safe-area-inset-top) - env(safe-area-inset-bottom));
      display:flex;
      flex-direction:column;
      gap:12px;
    }

    .top{
      background:linear-gradient(135deg,#1d4ed8,#2563eb,#0ea5e9);
      border-radius:24px;
      padding:18px 16px;
      box-shadow:var(--shadow);
    }

    .title{
      font-size:24px;
      font-weight:800;
      margin:0;
      letter-spacing:.2px;
    }

    .sub{
      margin-top:6px;
      color:#dbeafe;
      font-size:13px;
      line-height:1.4;
    }

    .stats{
      display:grid;
      grid-template-columns:repeat(4,1fr);
      gap:8px;
    }

    .stat{
      background:rgba(255,255,255,.05);
      border:1px solid var(--line);
      border-radius:18px;
      padding:12px 8px;
      text-align:center;
    }

    .stat .n{
      font-size:20px;
      font-weight:800;
      margin-bottom:4px;
    }

    .stat .l{
      font-size:11px;
      color:var(--muted);
    }

    .panel{
      background:rgba(255,255,255,.04);
      border:1px solid var(--line);
      border-radius:22px;
      padding:14px;
      box-shadow:var(--shadow);
    }

    .grid{
      display:grid;
      grid-template-columns:1fr 1fr;
      gap:10px;
    }

    .field label{
      display:block;
      margin-bottom:6px;
      font-size:12px;
      color:var(--muted);
      font-weight:600;
    }

    select, input[type="text"]{
      width:100%;
      min-height:48px;
      border:none;
      outline:none;
      border-radius:16px;
      background:#0b1220;
      color:var(--text);
      border:1px solid var(--line);
      padding:0 14px;
      font-size:16px;
      appearance:none;
      -webkit-appearance:none;
    }

    .actions{
      display:grid;
      grid-template-columns:1fr 1fr;
      gap:10px;
      margin-top:12px;
    }

    button{
      min-height:50px;
      border:none;
      border-radius:16px;
      padding:0 14px;
      font-size:15px;
      font-weight:800;
      cursor:pointer;
      color:white;
      transition:transform .15s ease, opacity .15s ease;
    }

    button:active{
      transform:scale(.98);
    }

    .btn-main{ background:var(--blue); }
    .btn-soft{ background:#1f2937; border:1px solid var(--line); }
    .btn-green{ background:var(--green); color:#052e16; }
    .btn-red{ background:var(--red); }
    .btn-yellow{ background:var(--yellow); color:#111827; }

    .quiz{
      display:none;
      flex-direction:column;
      gap:12px;
    }

    .badges{
      display:flex;
      flex-wrap:wrap;
      gap:8px;
    }

    .badge{
      padding:8px 12px;
      background:#0b1220;
      border:1px solid var(--line);
      border-radius:999px;
      font-size:12px;
      color:#cbd5e1;
      font-weight:700;
    }

    .card{
      background:linear-gradient(180deg,rgba(255,255,255,.04),rgba(255,255,255,.03));
      border:1px solid var(--line);
      border-radius:24px;
      padding:16px;
    }

    .q-label{
      font-size:13px;
      color:var(--muted);
      margin-bottom:8px;
      font-weight:700;
    }

    .word{
      font-size:34px;
      font-weight:900;
      line-height:1.12;
      margin:6px 0 8px;
      word-break:break-word;
    }

    .desc{
      color:#cbd5e1;
      font-size:15px;
      line-height:1.45;
      min-height:40px;
    }

    .choices{
      display:grid;
      grid-template-columns:1fr;
      gap:10px;
      margin-top:14px;
    }

    .choice{
      background:#0b1220;
      color:var(--text);
      border:1px solid var(--line);
      border-radius:18px;
      min-height:56px;
      padding:14px;
      font-size:16px;
      text-align:left;
      font-weight:700;
    }

    .choice.correct{
      background:rgba(34,197,94,.14);
      border-color:rgba(34,197,94,.6);
    }

    .choice.wrong{
      background:rgba(239,68,68,.14);
      border-color:rgba(239,68,68,.6);
    }

    .fill-wrap{
      display:none;
      grid-template-columns:1fr;
      gap:10px;
      margin-top:14px;
    }

    .fill-wrap.show{
      display:grid;
    }

    .feedback{
      min-height:24px;
      margin-top:12px;
      font-size:15px;
      font-weight:800;
    }

    .feedback.ok{ color:#86efac; }
    .feedback.bad{ color:#fca5a5; }

    .progress-wrap{
      margin-top:12px;
    }

    .progress{
      height:12px;
      border-radius:999px;
      overflow:hidden;
      background:#0b1220;
      border:1px solid var(--line);
    }

    .bar{
      height:100%;
      width:0%;
      background:linear-gradient(90deg,#22c55e,#3b82f6);
      transition:width .22s ease;
    }

    .progress-text{
      margin-top:8px;
      font-size:12px;
      color:var(--muted);
      font-weight:700;
    }

    .bottom-actions{
      display:grid;
      grid-template-columns:1fr 1fr;
      gap:10px;
      margin-top:14px;
    }

    .wrong-list{
      display:grid;
      grid-template-columns:1fr;
      gap:10px;
      margin-top:12px;
    }

    .wrong-item{
      background:#0b1220;
      border:1px solid var(--line);
      border-radius:18px;
      padding:12px 14px;
    }

    .wrong-item b{
      display:block;
      font-size:17px;
      margin-bottom:4px;
    }

    .small{
      color:var(--muted);
      font-size:12px;
      line-height:1.4;
    }

    .hidden{
      display:none !important;
    }

    @media (max-width:390px){
      .word{ font-size:30px; }
      .title{ font-size:22px; }
      .stats{ gap:6px; }
      .stat{ padding:10px 6px; }
      .stat .n{ font-size:18px; }
    }
  </style>
</head>
<body>
  <div class="app">

    <div class="top">
      <div class="title">English Trainer</div>
      <div class="sub">iPhone uyumlu kelime uygulaması • şıklı + boşluk doldurma • kolay / orta / zor</div>
    </div>

    <div class="stats">
      <div class="stat"><div class="n" id="score">0</div><div class="l">Puan</div></div>
      <div class="stat"><div class="n" id="streak">0</div><div class="l">Seri</div></div>
      <div class="stat"><div class="n" id="correct">0</div><div class="l">Doğru</div></div>
      <div class="stat"><div class="n" id="accuracy">0%</div><div class="l">Başarı</div></div>
    </div>

    <div class="panel">
      <div class="grid">
        <div class="field">
          <label>Seviye</label>
          <select id="level">
            <option value="easy">Kolay</option>
            <option value="medium">Orta</option>
            <option value="hard">Zor</option>
            <option value="all">Hepsi</option>
          </select>
        </div>
        <div class="field">
          <label>Soru tipi</label>
          <select id="mode">
            <option value="mixed">Karışık</option>
            <option value="mcq">Şıklı</option>
            <option value="fill">Boşluk doldurma</option>
          </select>
        </div>
        <div class="field">
          <label>Yön</label>
          <select id="direction">
            <option value="en-tr">EN → TR</option>
            <option value="tr-en">TR → EN</option>
            <option value="mixed-dir">Karışık</option>
          </select>
        </div>
        <div class="field">
          <label>Soru sayısı</label>
          <select id="count">
            <option>10</option>
            <option selected>20</option>
            <option>30</option>
            <option>50</option>
          </select>
        </div>
      </div>

      <div class="actions">
        <button class="btn-main" id="startBtn">Teste Başla</button>
        <button class="btn-soft" id="wrongBtn">Yanlışları Çalış</button>
        <button class="btn-soft" id="speakBtn">Kelimeyi Oku</button>
        <button class="btn-red" id="resetBtn">Sıfırla</button>
      </div>

      <div class="small" style="margin-top:10px;">
        Ana ekrana ekleyince uygulama gibi kullanabilirsin. Safari / Code ile açıp kullan.
      </div>
    </div>

    <div class="quiz" id="quiz">
      <div class="card">
        <div class="badges">
          <div class="badge" id="bLevel">Seviye</div>
          <div class="badge" id="bMode">Tür</div>
          <div class="badge" id="bDir">Yön</div>
          <div class="badge" id="bCount">1 / 20</div>
        </div>

        <div class="q-label" id="qLabel">Soruyu cevapla</div>
        <div class="word" id="word">word</div>
        <div class="desc" id="desc">Açıklama</div>

        <div class="choices" id="choices"></div>

        <div class="fill-wrap" id="fillWrap">
          <input type="text" id="fillInput" placeholder="Cevabı yaz..." autocomplete="off" />
          <div class="bottom-actions">
            <button class="btn-main" id="submitFill">Cevapla</button>
            <button class="btn-yellow" id="hintBtn">İpucu</button>
          </div>
        </div>

        <div class="feedback" id="feedback"></div>

        <div class="progress-wrap">
          <div class="progress">
            <div class="bar" id="bar"></div>
          </div>
          <div class="progress-text" id="progressText">İlerleme: 0 / 0</div>
        </div>

        <div class="bottom-actions">
          <button class="btn-green hidden" id="nextBtn">Sonraki</button>
          <button class="btn-main hidden" id="restartBtn">Yeniden Başlat</button>
        </div>
      </div>
    </div>

    <div class="panel">
      <div style="font-weight:800; font-size:18px;">Yanlış yapılanlar</div>
      <div class="small" style="margin-top:4px;">Yanlış cevapların burada tutulur. Sonra sadece bunları çalışabilirsin.</div>
      <div class="wrong-list" id="wrongList"></div>
    </div>

  </div>

  <script>
    const WORDS = [
      { en:"book", tr:"kitap", level:"easy" },
      { en:"house", tr:"ev", level:"easy" },
      { en:"car", tr:"araba", level:"easy" },
      { en:"water", tr:"su", level:"easy" },
      { en:"bread", tr:"ekmek", level:"easy" },
      { en:"table", tr:"masa", level:"easy" },
      { en:"chair", tr:"sandalye", level:"easy" },
      { en:"door", tr:"kapı", level:"easy" },
      { en:"window", tr:"pencere", level:"easy" },
      { en:"teacher", tr:"öğretmen", level:"easy" },
      { en:"student", tr:"öğrenci", level:"easy" },
      { en:"friend", tr:"arkadaş", level:"easy" },
      { en:"family", tr:"aile", level:"easy" },
      { en:"dog", tr:"köpek", level:"easy" },
      { en:"cat", tr:"kedi", level:"easy" },
      { en:"small", tr:"küçük", level:"easy" },
      { en:"big", tr:"büyük", level:"easy" },
      { en:"good", tr:"iyi", level:"easy" },
      { en:"bad", tr:"kötü", level:"easy" },
      { en:"fast", tr:"hızlı", level:"easy" },

      { en:"build", tr:"inşa etmek", level:"medium" },
      { en:"repair", tr:"tamir etmek", level:"medium" },
      { en:"design", tr:"tasarlamak", level:"medium" },
      { en:"measure", tr:"ölçmek", level:"medium" },
      { en:"increase", tr:"artırmak", level:"medium" },
      { en:"reduce", tr:"azaltmak", level:"medium" },
      { en:"question", tr:"soru", level:"medium" },
      { en:"solution", tr:"çözüm", level:"medium" },
      { en:"important", tr:"önemli", level:"medium" },
      { en:"possible", tr:"mümkün", level:"medium" },
      { en:"different", tr:"farklı", level:"medium" },
      { en:"travel", tr:"seyahat etmek", level:"medium" },
      { en:"remember", tr:"hatırlamak", level:"medium" },
      { en:"forget", tr:"unutmak", level:"medium" },
      { en:"language", tr:"dil", level:"medium" },
      { en:"project", tr:"proje", level:"medium" },
      { en:"report", tr:"rapor", level:"medium" },
      { en:"system", tr:"sistem", level:"medium" },
      { en:"quality", tr:"kalite", level:"medium" },
      { en:"process", tr:"süreç", level:"medium" },

      { en:"efficiency", tr:"verimlilik", level:"hard" },
      { en:"requirement", tr:"gereksinim", level:"hard" },
      { en:"improvement", tr:"iyileştirme", level:"hard" },
      { en:"environment", tr:"çevre", level:"hard" },
      { en:"maintenance", tr:"bakım", level:"hard" },
      { en:"performance", tr:"performans", level:"hard" },
      { en:"calculation", tr:"hesaplama", level:"hard" },
      { en:"engineering", tr:"mühendislik", level:"hard" },
      { en:"production", tr:"üretim", level:"hard" },
      { en:"packaging", tr:"ambalajlama", level:"hard" },
      { en:"supplier", tr:"tedarikçi", level:"hard" },
      { en:"approval", tr:"onay", level:"hard" },
      { en:"revision", tr:"revizyon", level:"hard" },
      { en:"capacity", tr:"kapasite", level:"hard" },
      { en:"optimize", tr:"optimize etmek", level:"hard" },
      { en:"algorithm", tr:"algoritma", level:"hard" },
      { en:"installation", tr:"montaj", level:"hard" },
      { en:"technical", tr:"teknik", level:"hard" },
      { en:"material", tr:"malzeme", level:"hard" },
      { en:"thickness", tr:"kalınlık", level:"hard" }
    ];

    const $ = id => document.getElementById(id);

    const state = {
      quizWords: [],
      currentIndex: 0,
      current: null,
      answered: false,
      stats: loadStats(),
      wrongWords: loadWrongWords()
    };

    function loadStats(){
      const data = localStorage.getItem("eng_trainer_stats");
      return data ? JSON.parse(data) : { score:0, streak:0, correct:0, total:0 };
    }

    function saveStats(){
      localStorage.setItem("eng_trainer_stats", JSON.stringify(state.stats));
    }

    function loadWrongWords(){
      const data = localStorage.getItem("eng_trainer_wrong");
      return data ? JSON.parse(data) : [];
    }

    function saveWrongWords(){
      localStorage.setItem("eng_trainer_wrong", JSON.stringify(state.wrongWords));
    }

    function updateStats(){
      $("score").textContent = state.stats.score;
      $("streak").textContent = state.stats.streak;
      $("correct").textContent = state.stats.correct;
      const acc = state.stats.total ? Math.round((state.stats.correct / state.stats.total) * 100) : 0;
      $("accuracy").textContent = acc + "%";
    }

    function renderWrongList(){
      const box = $("wrongList");
      box.innerHTML = "";
      if(!state.wrongWords.length){
        box.innerHTML = `<div class="small">Henüz yanlış yok.</div>`;
        return;
      }

      [...state.wrongWords].slice(-12).reverse().forEach(w => {
        const div = document.createElement("div");
        div.className = "wrong-item";
        div.innerHTML = `<b>${escapeHtml(w.en)}</b><div>${escapeHtml(w.tr)}</div><div class="small" style="margin-top:5px;">${levelText(w.level)}</div>`;
        box.appendChild(div);
      });
    }

    function escapeHtml(str){
      return String(str)
        .replaceAll("&","&amp;")
        .replaceAll("<","&lt;")
        .replaceAll(">","&gt;")
        .replaceAll('"',"&quot;")
        .replaceAll("'","&#039;");
    }

    function shuffle(arr){
      const a = [...arr];
      for(let i=a.length-1;i>0;i--){
        const j = Math.floor(Math.random()*(i+1));
        [a[i],a[j]] = [a[j],a[i]];
      }
      return a;
    }

    function sample(arr,count){
      return shuffle(arr).slice(0,count);
    }

    function normalize(str){
      return String(str)
        .toLowerCase()
        .trim()
        .replaceAll("ı","i")
        .replaceAll("ğ","g")
        .replaceAll("ü","u")
        .replaceAll("ş","s")
        .replaceAll("ö","o")
        .replaceAll("ç","c");
    }

    function levelText(level){
      if(level==="easy") return "Kolay";
      if(level==="medium") return "Orta";
      if(level==="hard") return "Zor";
      return "Hepsi";
    }

    function getPool(level){
      if(level==="all") return WORDS;
      return WORDS.filter(w => w.level === level);
    }

    function dedupeWords(arr){
      const map = new Map();
      arr.forEach(w => map.set(w.en + "|" + w.tr + "|" + w.level, w));
      return [...map.values()];
    }

    function startQuiz(useWrong=false){
      const level = $("level").value;
      const count = Number($("count").value);

      let pool = useWrong ? dedupeWords(state.wrongWords) : getPool(level);
      if(pool.length < 4){
        alert("Bu mod için yeterli kelime yok.");
        return;
      }

      state.quizWords = sample(pool, Math.min(count, pool.length));
      state.currentIndex = 0;
      $("quiz").style.display = "flex";
      $("restartBtn").classList.add("hidden");
      nextQuestion();
      window.scrollTo({ top: 0, behavior: "smooth" });
    }

    function nextQuestion(){
      resetQuestionUI();

      if(state.currentIndex >= state.quizWords.length){
        finishQuiz();
        return;
      }

      const word = state.quizWords[state.currentIndex];
      const modeSetting = $("mode").value;
      const directionSetting = $("direction").value;

      const qType = modeSetting === "mixed"
        ? (Math.random() > 0.5 ? "mcq" : "fill")
        : modeSetting;

      const direction = directionSetting === "mixed-dir"
        ? (Math.random() > 0.5 ? "en-tr" : "tr-en")
        : directionSetting;

      state.current = { word, qType, direction };
      renderQuestion();
    }

    function renderQuestion(){
      const { word, qType, direction } = state.current;

      $("bLevel").textContent = "Seviye: " + levelText(word.level);
      $("bMode").textContent = "Tür: " + (qType === "mcq" ? "Şıklı" : "Boşluk");
      $("bDir").textContent = "Yön: " + (direction === "en-tr" ? "EN → TR" : "TR → EN");
      $("bCount").textContent = `${state.currentIndex + 1} / ${state.quizWords.length}`;

      const ask = direction === "en-tr" ? word.en : word.tr;
      $("word").textContent = ask;
      $("qLabel").textContent = qType === "mcq" ? "Doğru cevabı seç" : "Doğru cevabı yaz";
      $("desc").textContent = direction === "en-tr"
        ? "İngilizce kelimenin Türkçe anlamını bul."
        : "Türkçe kelimenin İngilizce karşılığını yaz.";

      $("progressText").textContent = `İlerleme: ${state.currentIndex + 1} / ${state.quizWords.length}`;
      $("bar").style.width = `${(state.currentIndex / state.quizWords.length) * 100}%`;

      if(qType === "mcq"){
        $("choices").style.display = "grid";
        $("fillWrap").classList.remove("show");
        renderChoices();
      } else {
        $("choices").style.display = "none";
        $("fillWrap").classList.add("show");
        $("fillInput").value = "";
        setTimeout(() => $("fillInput").focus(), 80);
      }
    }

    function renderChoices(){
      const box = $("choices");
      box.innerHTML = "";

      const { word, direction } = state.current;
      const correct = direction === "en-tr" ? word.tr : word.en;

      const poolAnswers = WORDS
        .filter(w => !(w.en === word.en && w.tr === word.tr))
        .map(w => direction === "en-tr" ? w.tr : w.en);

      const wrongs = sample([...new Set(poolAnswers)], 3);
      const options = shuffle([correct, ...wrongs]);

      options.forEach(opt => {
        const btn = document.createElement("button");
        btn.className = "choice";
        btn.textContent = opt;
        btn.onclick = () => checkChoice(btn, opt, correct);
        box.appendChild(btn);
      });
    }

    function checkChoice(btn, selected, correct){
      if(state.answered) return;
      state.answered = true;

      document.querySelectorAll(".choice").forEach(c => {
        c.disabled = true;
        if(c.textContent === correct) c.classList.add("correct");
      });

      if(selected === correct){
        btn.classList.add("correct");
        setFeedback(true, "Doğru cevap!");
        register(true);
      } else {
        btn.classList.add("wrong");
        setFeedback(false, "Yanlış. Doğru cevap: " + correct);
        register(false);
      }

      $("nextBtn").classList.remove("hidden");
      $("bar").style.width = `${((state.currentIndex + 1) / state.quizWords.length) * 100}%`;
    }

    function submitFill(){
      if(state.answered) return;
      const val = $("fillInput").value.trim();
      if(!val) return;

      state.answered = true;
      const { word, direction } = state.current;
      const correct = direction === "en-tr" ? word.tr : word.en;

      if(normalize(val) === normalize(correct)){
        setFeedback(true, "Doğru cevap!");
        register(true);
      } else {
        setFeedback(false, "Yanlış. Doğru cevap: " + correct);
        register(false);
      }

      $("nextBtn").classList.remove("hidden");
      $("bar").style.width = `${((state.currentIndex + 1) / state.quizWords.length) * 100}%`;
    }

    function register(ok){
      state.stats.total += 1;

      if(ok){
        state.stats.correct += 1;
        state.stats.streak += 1;
        state.stats.score += 10 + Math.min(state.stats.streak, 10);
      } else {
        state.stats.streak = 0;
        addWrong(state.current.word);
      }

      saveStats();
      updateStats();
    }

    function addWrong(word){
      const exists = state.wrongWords.some(w => w.en === word.en && w.tr === word.tr);
      if(!exists){
        state.wrongWords.push(word);
        saveWrongWords();
        renderWrongList();
      }
    }

    function setFeedback(ok, text){
      const fb = $("feedback");
      fb.textContent = text;
      fb.className = "feedback " + (ok ? "ok" : "bad");
    }

    function resetQuestionUI(){
      state.answered = false;
      $("choices").innerHTML = "";
      $("feedback").textContent = "";
      $("feedback").className = "feedback";
      $("nextBtn").classList.add("hidden");
    }

    function finishQuiz(){
      $("qLabel").textContent = "Test tamamlandı";
      $("word").textContent = "Tebrikler 🎉";
      const acc = state.stats.total ? Math.round((state.stats.correct / state.stats.total) * 100) : 0;
      $("desc").textContent = `Puan: ${state.stats.score} • Başarı: ${acc}%`;
      $("choices").innerHTML = "";
      $("choices").style.display = "none";
      $("fillWrap").classList.remove("show");
      setFeedback(true, "Yeni test başlatabilir veya yanlışları tekrar çalışabilirsin.");
      $("restartBtn").classList.remove("hidden");
      $("bar").style.width = "100%";
      $("progressText").textContent = `İlerleme: ${state.quizWords.length} / ${state.quizWords.length}`;
    }

    function speakWord(){
      if(!window.speechSynthesis) return;
      const text = state.current?.word?.en || "hello";
      const utter = new SpeechSynthesisUtterance(text);
      utter.lang = "en-US";
      utter.rate = 0.95;
      speechSynthesis.cancel();
      speechSynthesis.speak(utter);
    }

    function showHint(){
      if(!state.current) return;
      const { word, direction } = state.current;
      const answer = direction === "en-tr" ? word.tr : word.en;
      let hint = answer;
      if(answer.length > 2){
        hint = answer[0] + "*".repeat(answer.length - 2) + answer[answer.length - 1];
      }
      setFeedback(true, "İpucu: " + hint);
    }

    function resetAll(){
      if(!confirm("İstatistikler ve yanlışlar sıfırlansın mı?")) return;
      state.stats = { score:0, streak:0, correct:0, total:0 };
      state.wrongWords = [];
      saveStats();
      saveWrongWords();
      updateStats();
      renderWrongList();
      $("quiz").style.display = "none";
    }

    $("startBtn").addEventListener("click", () => startQuiz(false));
    $("wrongBtn").addEventListener("click", () => startQuiz(true));
    $("speakBtn").addEventListener("click", speakWord);
    $("resetBtn").addEventListener("click", resetAll);
    $("submitFill").addEventListener("click", submitFill);
    $("hintBtn").addEventListener("click", showHint);
    $("nextBtn").addEventListener("click", () => {
      state.currentIndex += 1;
      nextQuestion();
    });
    $("restartBtn").addEventListener("click", () => startQuiz(false));
    $("fillInput").addEventListener("keydown", e => {
      if(e.key === "Enter") submitFill();
    });

    updateStats();
    renderWrongList();
  </script>
</body>
</html>
