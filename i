<!DOCTYPE html>
<html lang="zh-CN">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1.0, viewport-fit=cover, user-scalable=no" />
<meta name="theme-color" content="#5b8c6f" />
<meta name="apple-mobile-web-app-capable" content="yes" />
<meta name="apple-mobile-web-app-title" content="墨墨背单词" />
<title>墨墨背单词 · 六级 6700 词</title>
<style>
  *{margin:0;padding:0;box-sizing:border-box;-webkit-tap-highlight-color:transparent}
  :root{
    --bg:#f7f9f7;--surface:#fff;--primary:#5b8c6f;--primary-soft:#e8f0ea;--primary-deep:#3e6b50;
    --text:#2d3a32;--text-secondary:#7d8c83;--text-light:#a8b5ad;--border:#e6ebe7;
    --danger:#c9604f;--danger-soft:#fdeeeb;--warning:#b8873a;--warning-soft:#fdf4e6;
    --radius:16px;--radius-sm:10px;--shadow:0 2px 12px rgba(45,58,50,.05);
    --safe-bottom:env(safe-area-inset-bottom,0px)
  }
  body{font-family:-apple-system,BlinkMacSystemFont,"Segoe UI","PingFang SC","Hiragino Sans GB","Microsoft YaHei",sans-serif;background:#eef2ef;color:var(--text);display:flex;justify-content:center;min-height:100vh;overflow:hidden}
  .phone-shell{width:100%;max-width:420px;height:100vh;height:100dvh;background:var(--bg);position:relative;display:flex;flex-direction:column;overflow:hidden;box-shadow:0 0 40px rgba(0,0,0,.06)}
  .status-bar{height:44px;flex-shrink:0;display:flex;align-items:center;justify-content:space-between;padding:0 20px;font-size:12px;font-weight:600;color:var(--text-secondary)}
  .status-bar .time{font-variant-numeric:tabular-nums}
  .screen-container{flex:1;position:relative;overflow:hidden}
  .screen{position:absolute;inset:0;overflow-y:auto;padding:0 18px 100px;display:none;flex-direction:column;scrollbar-width:none}
  .screen::-webkit-scrollbar{display:none}
  .screen.active{display:flex;animation:fadeIn .22s ease}
  @keyframes fadeIn{from{opacity:0;transform:translateY(4px)}to{opacity:1;transform:translateY(0)}}
  .tab-bar{position:absolute;bottom:0;left:0;right:0;height:calc(62px + var(--safe-bottom));padding-bottom:var(--safe-bottom);background:rgba(255,255,255,.94);backdrop-filter:blur(16px);-webkit-backdrop-filter:blur(16px);border-top:1px solid var(--border);display:flex;z-index:100}
  .tab-item{flex:1;display:flex;flex-direction:column;align-items:center;justify-content:center;gap:2px;font-size:10px;font-weight:500;color:var(--text-light);cursor:pointer;transition:color .18s;border:none;background:none;font-family:inherit}
  .tab-item .tab-icon{font-size:20px;line-height:1;filter:grayscale(.6);transition:filter .18s}
  .tab-item.active{color:var(--primary)}
  .tab-item.active .tab-icon{filter:grayscale(0)}
  .card{background:var(--surface);border-radius:var(--radius);box-shadow:var(--shadow);padding:18px;border:1px solid var(--border)}
  .section-title{font-size:15px;font-weight:700;margin:20px 0 12px;display:flex;align-items:center;justify-content:space-between}
  .section-title:first-child{margin-top:4px}
  .section-title .sub{font-size:12px;font-weight:400;color:var(--text-light)}
  .btn{border:none;border-radius:13px;padding:15px 20px;font-size:15px;font-weight:600;font-family:inherit;cursor:pointer;transition:all .18s;display:inline-flex;align-items:center;justify-content:center;gap:6px}
  .btn:active{transform:scale(.97)}
  .btn-primary{background:var(--primary);color:#fff}
  .btn-block{width:100%}
  .hero-greeting{margin:6px 0 2px}
  .hero-greeting h2{font-size:22px;font-weight:800;letter-spacing:-.3px}
  .hero-greeting p{font-size:13px;color:var(--text-secondary);margin-top:4px}
  .task-card{margin-top:16px}
  .task-row{display:flex;align-items:center;justify-content:space-between;padding:10px 0;border-bottom:1px dashed var(--border)}
  .task-row .tr-label{font-size:14px;color:var(--text-secondary);display:flex;align-items:center;gap:6px}
  .task-row .tr-num{font-size:24px;font-weight:800;color:var(--primary-deep);font-variant-numeric:tabular-nums}
  .task-row .tr-num small{font-size:12px;font-weight:500;color:var(--text-light)}
  .setting-line{padding:12px 0 4px}
  .setting-line .sl-head{display:flex;justify-content:space-between;align-items:center;font-size:13px;color:var(--text-secondary);margin-bottom:2px}
  .setting-line .sl-head b{color:var(--primary-deep);font-weight:700}
  .range{width:100%;-webkit-appearance:none;height:5px;border-radius:3px;background:var(--border);outline:none;margin:6px 0}
  .range::-webkit-slider-thumb{-webkit-appearance:none;width:20px;height:20px;border-radius:50%;background:var(--primary);border:3px solid #fff;box-shadow:0 1px 6px rgba(91,140,111,.35);cursor:pointer}
  .task-card .btn{margin-top:14px}
  .quick-stats{display:flex;gap:10px;margin-top:14px}
  .quick-stat{flex:1;text-align:center;padding:10px 6px;background:var(--surface);border-radius:var(--radius-sm);border:1px solid var(--border)}
  .quick-stat .qs-num{font-size:18px;font-weight:800;color:var(--primary-deep);font-variant-numeric:tabular-nums}
  .quick-stat .qs-label{font-size:10px;color:var(--text-light);margin-top:2px}
  .calendar-card{padding:16px 14px 18px}
  .calendar-grid{display:grid;grid-template-columns:repeat(7,1fr);gap:5px;text-align:center}
  .cal-dow{font-size:10px;color:var(--text-light);font-weight:600;padding:4px 0}
  .cal-day{aspect-ratio:1;display:flex;flex-direction:column;align-items:center;justify-content:center;font-size:12px;font-weight:500;border-radius:10px;position:relative}
  .cal-day.checked{background:var(--primary-soft);color:var(--primary-deep);font-weight:700}
  .cal-day.checked .stamp{font-size:13px;line-height:1;margin-top:1px}
  .cal-day.today{outline:1.5px solid var(--primary);outline-offset:-1.5px}
  .cal-day.other-month{color:var(--text-light);opacity:.35}
  .stamp-legend{display:flex;flex-wrap:wrap;gap:8px 14px;margin-top:14px;padding-top:12px;border-top:1px dashed var(--border);font-size:10px;color:var(--text-light)}
  .study-overlay{position:absolute;inset:0;background:var(--bg);z-index:200;display:none;flex-direction:column;padding:0 16px calc(16px + var(--safe-bottom));touch-action:pan-y}
  .study-overlay.active{display:flex;animation:slideUp .26s cubic-bezier(.22,.61,.36,1)}
  @keyframes slideUp{from{transform:translateY(30px);opacity:0}to{transform:translateY(0);opacity:1}}
  .study-top{height:50px;flex-shrink:0;display:flex;align-items:center;gap:8px}
  .study-top .icon-btn{background:none;border:none;font-size:18px;color:var(--text-secondary);cursor:pointer;width:34px;height:34px;border-radius:50%;display:flex;align-items:center;justify-content:center;flex-shrink:0;font-family:inherit}
  .study-top .icon-btn:active{background:var(--border)}
  .study-progress-bar{height:4px;background:var(--border);border-radius:3px;flex:1;overflow:hidden}
  .study-progress-fill{height:100%;background:var(--primary);border-radius:3px;width:0%;transition:width .3s ease}
  .study-count{font-size:12px;font-weight:700;color:var(--text-secondary);font-variant-numeric:tabular-nums;min-width:42px;text-align:right}
  .phase-label{font-size:10px;font-weight:700;letter-spacing:.5px;color:var(--primary-deep);background:var(--primary-soft);padding:2px 8px;border-radius:10px;flex-shrink:0}
  .card-stage{flex:1;min-height:0;display:flex;align-items:center;justify-content:center;padding:8px 2px}
  .word-card{width:100%;max-height:100%;overflow-y:auto;background:var(--surface);border-radius:22px;border:1px solid var(--border);box-shadow:0 6px 24px rgba(45,58,50,.06);padding:32px 22px;display:flex;flex-direction:column;cursor:pointer;scrollbar-width:none}
  .word-card::-webkit-scrollbar{display:none}
  .wc-front{text-align:center}
  .wc-word{font-size:40px;font-weight:800;letter-spacing:-.5px;line-height:1.15;word-break:break-word}
  .wc-phon{font-size:14px;color:var(--text-secondary);margin-top:10px;font-family:"SF Mono","Consolas",monospace}
  .wc-phon:empty{display:none}
  .wc-taphint{margin-top:30px;display:flex;flex-direction:column;align-items:center;gap:6px;font-size:12px;color:var(--text-light)}
  .wc-taphint .th-icon{font-size:22px;opacity:.5;animation:tapBounce 1.8s ease-in-out infinite}
  @keyframes tapBounce{0%,100%{transform:translateY(0)}50%{transform:translateY(-4px)}}
  .wc-reveal{display:none;margin-top:22px}
  .word-card.revealed .wc-reveal{display:block;animation:revealIn .24s ease}
  .word-card.revealed .wc-taphint{display:none}
  @keyframes revealIn{from{opacity:0;transform:translateY(8px)}to{opacity:1;transform:translateY(0)}}
  .wc-divider{height:1px;background:var(--border);margin-bottom:18px}
  .wc-meaning{font-size:18px;line-height:1.6;font-weight:600;margin-bottom:14px}
  .wc-meaning .pos{color:var(--primary-deep);font-weight:800;font-size:13px;background:var(--primary-soft);padding:2px 8px;border-radius:6px;margin-right:6px;vertical-align:2px}
  .wc-example{background:var(--primary-soft);border-radius:12px;padding:13px 15px;font-size:14px;line-height:1.6;color:var(--primary-deep)}
  .wc-example .ex-en{font-weight:500}
  .wc-example .ex-zh{font-size:12px;color:var(--text-secondary);margin-top:5px}
  .wc-mnemonic{margin-top:10px;background:#fdf8ef;border:1px solid #f0e4cf;border-radius:12px;padding:12px 15px;font-size:13px;line-height:1.6;color:#8a6d3b}
  .wc-mnemonic .mn-label{font-weight:700;font-size:10px;color:#b08d57;letter-spacing:1px;margin-bottom:4px}
  .fb-row{display:grid;grid-template-columns:1fr 1fr 1fr;gap:10px;padding-top:14px;flex-shrink:0;opacity:0;pointer-events:none;transform:translateY(12px);transition:opacity .22s ease,transform .22s ease}
  .fb-row.active{opacity:1;pointer-events:auto;transform:translateY(0)}
  .fb-btn{border:none;border-radius:15px;padding:13px 4px 12px;font-family:inherit;cursor:pointer;transition:transform .12s;display:flex;flex-direction:column;align-items:center;gap:3px}
  .fb-btn:active{transform:scale(.94)}
  .fb-name{font-size:16px;font-weight:800;letter-spacing:.5px}
  .fb-int{font-size:10px;font-weight:600;opacity:.75}
  .fb-forget{background:var(--danger-soft);color:var(--danger)}
  .fb-fuzzy{background:var(--warning-soft);color:var(--warning)}
  .fb-know{background:var(--primary-soft);color:var(--primary-deep)}
  .study-panel{flex:1;display:none;flex-direction:column;align-items:center;justify-content:center;text-align:center;padding:20px}
  .study-panel.active{display:flex;animation:fadeIn .3s ease}
  .sp-emoji{font-size:56px;margin-bottom:18px}
  .sp-title{font-size:22px;font-weight:800;margin-bottom:8px}
  .sp-desc{font-size:14px;color:var(--text-secondary);line-height:1.7;margin-bottom:26px}
  .sp-stats{display:flex;gap:12px;margin-bottom:28px;width:100%;max-width:300px;flex-wrap:wrap;justify-content:center}
  .sp-stat{flex:1;min-width:70px;background:var(--surface);border:1px solid var(--border);border-radius:12px;padding:12px 6px}
  .sp-stat .n{font-size:22px;font-weight:800;color:var(--primary-deep);font-variant-numeric:tabular-nums}
  .sp-stat .l{font-size:10px;color:var(--text-light);margin-top:2px}
  .study-panel .btn{min-width:220px}
  .book-list{display:flex;flex-direction:column;gap:10px;margin-top:6px}
  .book-item{display:flex;align-items:center;gap:14px;padding:14px 16px;background:var(--surface);border-radius:var(--radius-sm);border:1px solid var(--border);cursor:pointer}
  .book-item:active{background:var(--primary-soft)}
  .book-cover{width:44px;height:44px;border-radius:10px;display:flex;align-items:center;justify-content:center;font-size:20px;flex-shrink:0;font-weight:700;color:#fff}
  .book-info{flex:1;min-width:0}
  .book-info .book-name{font-size:14px;font-weight:700}
  .book-info .book-meta{font-size:11px;color:var(--text-light);margin-top:2px}
  .book-progress{font-size:11px;font-weight:700;color:var(--primary-deep);background:var(--primary-soft);padding:4px 9px;border-radius:20px}
  .filter-row{display:flex;gap:8px;overflow-x:auto;padding:2px 0 10px;scrollbar-width:none}
  .filter-row::-webkit-scrollbar{display:none}
  .filter-chip{flex-shrink:0;padding:7px 15px;border-radius:20px;font-size:12px;font-weight:600;background:var(--surface);border:1px solid var(--border);color:var(--text-secondary);cursor:pointer;font-family:inherit}
  .filter-chip.active{background:var(--primary);border-color:var(--primary);color:#fff}
  .stat-tabs{display:flex;background:var(--surface);border-radius:12px;padding:4px;border:1px solid var(--border);margin-top:8px}
  .stat-tab{flex:1;padding:9px 6px;text-align:center;font-size:13px;font-weight:600;color:var(--text-secondary);border-radius:9px;cursor:pointer;border:none;background:none;font-family:inherit}
  .stat-tab.active{background:var(--primary);color:#fff}
  .chart-placeholder{margin-top:14px;min-height:200px;display:flex;flex-direction:column;align-items:center;justify-content:center;padding:20px;background:var(--surface);border-radius:var(--radius);border:1px solid var(--border)}
  .chart-svg{width:100%;height:auto;display:block}
  .chart-caption{font-size:11px;color:var(--text-light);text-align:center;margin-top:8px}
  .bar-chart{display:flex;align-items:flex-end;gap:8px;height:150px;padding:10px 0;width:100%;justify-content:space-around}
  .bar-col{flex:1;display:flex;flex-direction:column;align-items:center;gap:5px;height:100%;justify-content:flex-end}
  .bar-stack{width:100%;max-width:28px;display:flex;flex-direction:column-reverse;border-radius:5px;overflow:hidden}
  .bar-seg{width:100%}
  .bar-label{font-size:9px;color:var(--text-light);white-space:nowrap}
  .legend-row{display:flex;flex-wrap:wrap;gap:10px 16px;margin-top:12px;font-size:10px;color:var(--text-secondary)}
  .legend-dot{width:8px;height:8px;border-radius:3px;display:inline-block;margin-right:4px}
  .memory-grid{display:grid;grid-template-columns:1fr 1fr;gap:10px;margin-top:12px;width:100%}
  .memory-card{text-align:center;padding:16px 10px;background:var(--surface);border-radius:var(--radius-sm);border:1px solid var(--border)}
  .memory-card .mc-num{font-size:24px;font-weight:800;color:var(--primary-deep);font-variant-numeric:tabular-nums}
  .memory-card .mc-label{font-size:10px;color:var(--text-light);margin-top:3px}
  .profile-header{display:flex;align-items:center;gap:14px;margin:8px 0 18px}
  .avatar{width:58px;height:58px;border-radius:50%;background:linear-gradient(135deg,var(--primary) 0%,var(--primary-deep) 100%);display:flex;align-items:center;justify-content:center;font-size:26px;color:#fff;flex-shrink:0}
  .profile-info h3{font-size:17px;font-weight:800}
  .profile-info p{font-size:12px;color:var(--text-light);margin-top:3px}
  .settings-group{background:var(--surface);border-radius:var(--radius);border:1px solid var(--border);overflow:hidden;margin-bottom:12px}
  .settings-row{display:flex;align-items:center;justify-content:space-between;padding:15px 16px;border-bottom:1px solid var(--border)}
  .settings-row:last-child{border-bottom:none}
  .settings-row .sr-label{font-size:14px;font-weight:500;display:flex;align-items:center;gap:10px}
  .settings-row .sr-icon{font-size:16px;width:20px;text-align:center}
  .settings-row .sr-value{font-size:13px;color:var(--text-light)}
  .toast{position:fixed;bottom:110px;left:50%;transform:translateX(-50%) translateY(12px);background:rgba(45,58,50,.92);color:#fff;padding:10px 20px;border-radius:22px;font-size:13px;font-weight:500;opacity:0;pointer-events:none;transition:all .25s;z-index:999;white-space:nowrap}
  .toast.show{opacity:1;transform:translateX(-50%) translateY(0)}
</style>
</head>
<body>
<div class="phone-shell" id="app">
  <div class="status-bar"><span class="time" id="statusTime">9:41</span><span>📶 🔋</span></div>
  <div class="screen-container">
    <!-- 复习首页 -->
    <section class="screen active" id="screen-review">
      <div class="hero-greeting"><h2 id="greetingText">早上好，学习者</h2><p>先复习旧词，再学新词，忘记的会反复回顾</p></div>
      <div class="card task-card">
        <div class="task-row"><span class="tr-label">📅 今日到期复习</span><span class="tr-num"><span id="dueCount">0</span><small> 词</small></span></div>
        <div class="task-row"><span class="tr-label">🌱 今日可学新词</span><span class="tr-num"><span id="newCount">0</span><small> 词</small></span></div>
        <div class="task-row" style="border-bottom:none"><span class="tr-label">📖 词书进度</span><span class="tr-num" style="font-size:16px"><span id="bookProgress">0</span><small> / 6700</small></span></div>
        <div class="setting-line"><div class="sl-head"><span>每日复习上限</span><b id="reviewLimitLabel">100 词</b></div><input type="range" class="range" id="reviewLimitSlider" min="20" max="300" step="10" value="100"></div>
        <div class="setting-line"><div class="sl-head"><span>每日新词量</span><b id="newLimitLabel">20 词</b></div><input type="range" class="range" id="newLimitSlider" min="5" max="100" step="5" value="20"></div>
        <button class="btn btn-primary btn-block" id="startStudyBtn">开始学习</button>
      </div>
      <div class="quick-stats">
        <div class="quick-stat"><div class="qs-num" id="streakDays">0</div><div class="qs-label">连续签到</div></div>
        <div class="quick-stat"><div class="qs-num" id="totalDays">0</div><div class="qs-label">累计签到</div></div>
        <div class="quick-stat"><div class="qs-num" id="masteredCount">0</div><div class="qs-label">长期记忆</div></div>
      </div>
      <div class="section-title">打卡日历 <span class="sub" id="calendarMonthLabel"></span></div>
      <div class="card calendar-card">
        <div class="calendar-grid" id="calendarGrid"></div>
        <div class="stamp-legend"><span>🦉 猫头鹰</span><span>🌱 嫩芽</span><span>⭐ 星星</span><span>🍀 四叶草</span><span>🔥 火焰</span></div>
      </div>
    </section>
    <!-- 选词 -->
    <section class="screen" id="screen-choose">
      <div class="section-title" style="margin-top:4px">选择词书</div>
      <div class="filter-row"><button class="filter-chip active">全部</button><button class="filter-chip">四六级</button><button class="filter-chip">考研</button><button class="filter-chip">出国</button></div>
      <div class="book-list" id="bookList"></div>
    </section>
    <!-- 统计 -->
    <section class="screen" id="screen-stats">
      <div class="section-title" style="margin-top:4px">学习统计</div>
      <div class="stat-tabs">
        <button class="stat-tab active" data-panel="forgetting">遗忘曲线</button>
        <button class="stat-tab" data-panel="learning">学习情况</button>
        <button class="stat-tab" data-panel="memory">记忆持久度</button>
      </div>
      <div class="chart-placeholder" id="panel-forgetting">
        <svg class="chart-svg" viewBox="0 0 320 180">
          <line x1="40" y1="20" x2="40" y2="150" stroke="#e6ebe7" stroke-width="1"/>
          <line x1="40" y1="150" x2="300" y2="150" stroke="#e6ebe7" stroke-width="1"/>
          <path d="M40,35 Q80,100 140,125 T300,142" fill="none" stroke="#c5d1c9" stroke-width="1.5" stroke-dasharray="5,4"/>
          <path d="M40,35 Q75,85 130,108 T300,130" fill="none" stroke="#5b8c6f" stroke-width="2.5" stroke-linecap="round"/>
          <text x="160" y="172" text-anchor="middle" font-size="9" fill="#a8b5ad">复习间隔（天）</text>
          <text x="12" y="90" text-anchor="middle" font-size="9" fill="#a8b5ad" transform="rotate(-90,12,90)">记忆保留率</text>
        </svg>
        <div class="chart-caption">实线：你的记忆保留率 · 虚线：艾宾浩斯参考曲线</div>
      </div>
      <div class="chart-placeholder" id="panel-learning" style="display:none">
        <div style="font-size:12px;font-weight:600;color:var(--text-secondary);width:100%;text-align:left;margin-bottom:8px">近 7 日反馈</div>
        <div class="bar-chart" id="learningBarChart"></div>
        <div class="legend-row"><span><span class="legend-dot" style="background:#5b8c6f"></span>认识</span><span><span class="legend-dot" style="background:#d4a86a"></span>模糊</span><span><span class="legend-dot" style="background:#d47a6a"></span>忘记</span></div>
      </div>
      <div class="chart-placeholder" id="panel-memory" style="display:none">
        <div class="memory-grid">
          <div class="memory-card"><div class="mc-num" id="memStable">0</div><div class="mc-label">记忆稳定</div></div>
          <div class="memory-card"><div class="mc-num" id="memFragile">0</div><div class="mc-label">记忆脆弱</div></div>
          <div class="memory-card"><div class="mc-num" id="memAvg">0%</div><div class="mc-label">平均保留率</div></div>
          <div class="memory-card"><div class="mc-num" id="memMastered">0</div><div class="mc-label">长期记忆</div></div>
        </div>
      </div>
    </section>
    <!-- 我的 -->
    <section class="screen" id="screen-profile">
      <div class="profile-header"><div class="avatar">🦉</div><div class="profile-info"><h3>墨墨学习者</h3><p>六级词库 6700 词 · 回顾循环版</p></div></div>
      <div class="settings-group">
        <div class="settings-row"><span class="sr-label"><span class="sr-icon">📚</span>复习上限</span><span class="sr-value" id="pReviewLimit">100 词</span></div>
        <div class="settings-row"><span class="sr-label"><span class="sr-icon">🌱</span>每日新词</span><span class="sr-value" id="pNewLimit">20 词</span></div>
        <div class="settings-row"><span class="sr-label"><span class="sr-icon">📖</span>当前词书</span><span class="sr-value">六级核心词汇</span></div>
        <div class="settings-row"><span class="sr-label"><span class="sr-icon">📊</span>词库总量</span><span class="sr-value" id="pBankSize">6700 词</span></div>
        <div class="settings-row"><span class="sr-label"><span class="sr-icon">ℹ️</span>关于</span><span class="sr-value">v3.0</span></div>
      </div>
    </section>
  </div>
  <nav class="tab-bar" id="tabBar">
    <button class="tab-item active" data-screen="review"><span class="tab-icon">📖</span>复习</button>
    <button class="tab-item" data-screen="choose"><span class="tab-icon">📚</span>选词</button>
    <button class="tab-item" data-screen="stats"><span class="tab-icon">📈</span>统计</button>
    <button class="tab-item" data-screen="profile"><span class="tab-icon">👤</span>我的</button>
  </nav>

  <!-- 学习覆盖层 -->
  <div class="study-overlay" id="studyOverlay">
    <div class="study-top" id="studyTop">
      <button class="icon-btn" id="closeStudyBtn">✕</button>
      <button class="icon-btn" id="prevBtn" style="visibility:hidden">←</button>
      <span class="phase-label" id="phaseLabel">复习</span>
      <div class="study-progress-bar"><div class="study-progress-fill" id="studyProgressFill"></div></div>
      <span class="study-count" id="studyCount">0/0</span>
    </div>
    <div class="card-stage" id="cardStage">
      <div class="word-card" id="wordCard">
        <div class="wc-front">
          <div class="wc-word" id="wcWord">word</div>
          <div class="wc-phon" id="wcPhon"></div>
          <div class="wc-taphint"><span class="th-icon">👆</span><span>轻点卡片查看释义</span></div>
        </div>
        <div class="wc-reveal">
          <div class="wc-divider"></div>
          <div class="wc-meaning" id="wcMeaning"></div>
          <div class="wc-example" id="wcExample"></div>
          <div class="wc-mnemonic" id="wcMnemonic"></div>
        </div>
      </div>
    </div>
    <div class="fb-row" id="fbRow">
      <button class="fb-btn fb-forget" data-fb="forget"><span class="fb-name">忘记</span><span class="fb-int" id="intForget">1天后</span></button>
      <button class="fb-btn fb-fuzzy" data-fb="fuzzy"><span class="fb-name">模糊</span><span class="fb-int" id="intFuzzy">2天后</span></button>
      <button class="fb-btn fb-know" data-fb="know"><span class="fb-name">认识</span><span class="fb-int" id="intKnow">3天后</span></button>
    </div>
    <div class="study-panel" id="transitionPanel">
      <div class="sp-emoji" id="tsEmoji">🎯</div>
      <div class="sp-title" id="tsTitle">复习完成</div>
      <div class="sp-desc" id="transitionDesc"></div>
      <div class="sp-stats" id="tsStats"></div>
      <button class="btn btn-primary" id="startNewBtn">继续</button>
    </div>
    <div class="study-panel" id="donePanel">
      <div class="sp-emoji">🎉</div>
      <div class="sp-title">今日任务完成</div>
      <div class="sp-desc" id="doneDesc">已自动打卡</div>
      <div class="sp-stats">
        <div class="sp-stat"><div class="n" id="dsTotal">0</div><div class="l">总反馈</div></div>
        <div class="sp-stat"><div class="n" id="dsKnow">0</div><div class="l">认识</div></div>
        <div class="sp-stat"><div class="n" id="dsFuzzy">0</div><div class="l">模糊</div></div>
        <div class="sp-stat"><div class="n" id="dsForget">0</div><div class="l">忘记</div></div>
      </div>
      <button class="btn btn-primary" id="backHomeBtn">返回首页</button>
    </div>
  </div>
  <div class="toast" id="toast"></div>
</div>

<script>
/* ===== 工具 ===== */
const $=(s,c=document)=>c.querySelector(s);
const $$=(s,c=document)=>[...c.querySelectorAll(s)];
const pad=n=>String(n).padStart(2,'0');
const randInt=(a,b)=>Math.floor(Math.random()*(b-a+1))+a;
function shuffle(a){a=[...a];for(let i=a.length-1;i>0;i--){const j=Math.floor(Math.random()*(i+1));[a[i],a[j]]=[a[j],a[i]]}return a}
function fmtDate(d){return `${d.getFullYear()}-${pad(d.getMonth()+1)}-${pad(d.getDate())}`}
function todayStr(){return fmtDate(new Date())}
function addDays(b,n){const d=new Date(b);d.setDate(d.getDate()+n);return d}

/* ===== 词库生成 ===== */
const CORE=[
{w:"return",p:"/rɪˈtɜːrn/",pos:"v.",m:"返回；归还；回报",en:"I need to return these books to the library.",zh:"我需要把这些书还给图书馆。",mn:"re（向后）+ turn（转动）→ 返回"},
{w:"abandon",p:"/əˈbændən/",pos:"v.",m:"放弃；抛弃",en:"They had to abandon the car and walk.",zh:"他们不得不弃车步行。",mn:"a + band（乐队）+ on → 乐队解散了 → 放弃"},
{w:"resilient",p:"/rɪˈzɪliənt/",pos:"adj.",m:"有弹性的；适应力强的",en:"She is resilient and recovers quickly from setbacks.",zh:"她适应力强，能从挫折中迅速恢复。",mn:"re + sil（跳）+ ient → 再次跳起来 → 有弹性的"},
{w:"ambiguous",p:"/æmˈbɪɡjuəs/",pos:"adj.",m:"模棱两可的；含糊不清的",en:"The wording of the agreement is ambiguous.",zh:"协议的措辞含糊不清。",mn:"ambi（两边）+ guous → 两边都说得通 → 模棱两可"},
{w:"meticulous",p:"/məˈtɪkjələs/",pos:"adj.",m:"一丝不苟的；极其仔细的",en:"He is meticulous about keeping records.",zh:"他对做记录非常仔细。",mn:"metic（害怕）+ ulous → 因怕出错而极其仔细"},
{w:"procrastinate",p:"/prəˈkræstɪneɪt/",pos:"v.",m:"拖延；耽搁",en:"Stop procrastinating and start working.",zh:"别拖延了，开始工作吧。",mn:"pro（向前）+ crastin（明天）+ ate → 推到明天 → 拖延"},
{w:"inevitable",p:"/ɪnˈevɪtəbl/",pos:"adj.",m:"不可避免的；必然发生的",en:"Change is inevitable in a growing company.",zh:"在成长中的公司里，变化不可避免。",mn:"in（不）+ evit（避免）+ able（能）→ 不能避免的"},
{w:"transparent",p:"/trænsˈpærənt/",pos:"adj.",m:"透明的；清晰的",en:"The process should be transparent to everyone.",zh:"这个过程应该对所有人透明。",mn:"trans（穿过）+ parent（看见）→ 透明的"},
{w:"substantial",p:"/səbˈstænʃl/",pos:"adj.",m:"大量的；实质的",en:"The company made a substantial profit.",zh:"公司获得了可观的利润。",mn:"sub（下面）+ stant（站立）+ ial → 实质的"},
{w:"cognitive",p:"/ˈkɑːɡnətɪv/",pos:"adj.",m:"认知的；感知的",en:"Exercise can improve cognitive function.",zh:"锻炼可以改善认知功能。",mn:"cogn（知道）+ itive → 认知的"},
{w:"deteriorate",p:"/dɪˈtɪriəreɪt/",pos:"v.",m:"恶化；退化",en:"Her health began to deteriorate.",zh:"她的健康状况开始恶化。",mn:"deterior（更坏）+ ate → 变得更坏 → 恶化"},
{w:"comprehensive",p:"/ˌkɑːmprɪˈhensɪv/",pos:"adj.",m:"全面的；综合的",en:"The report gives a comprehensive analysis.",zh:"这份报告给出了全面的分析。",mn:"com（全部）+ prehens（抓住）+ ive → 全面的"},
{w:"persistent",p:"/pərˈsɪstənt/",pos:"adj.",m:"坚持不懈的；持续的",en:"Her persistent efforts finally paid off.",zh:"她坚持不懈的努力终于得到了回报。",mn:"per（一直）+ sist（站立）+ ent → 坚持不懈的"},
{w:"fluctuate",p:"/ˈflʌktʃueɪt/",pos:"v.",m:"波动；起伏",en:"Prices fluctuate according to demand.",zh:"价格随需求而波动。",mn:"fluct（流动）+ uate → 波动"},
{w:"accumulate",p:"/əˈkjuːmjəleɪt/",pos:"v.",m:"积累；积聚",en:"Dust had accumulated on the shelves.",zh:"架子上积了灰尘。",mn:"ac（朝向）+ cumul（堆）+ ate → 积累"},
{w:"diminish",p:"/dɪˈmɪnɪʃ/",pos:"v.",m:"减少；降低",en:"His influence has diminished over time.",zh:"他的影响力随着时间减弱了。",mn:"di + min（小）+ ish → 减少"},
{w:"elaborate",p:"/ɪˈlæbərət/",pos:"adj.",m:"精心制作的；复杂的",en:"They made elaborate preparations for the event.",zh:"他们为这次活动做了精心的准备。",mn:"e（出）+ labor（劳动）+ ate → 精心的"},
{w:"compensate",p:"/ˈkɑːmpenseɪt/",pos:"v.",m:"补偿；弥补",en:"Nothing can compensate for the loss of a friend.",zh:"失去朋友是任何东西都无法弥补的。",mn:"com（一起）+ pens（称重）+ ate → 补偿"},
{w:"deliberate",p:"/dɪˈlɪbərət/",pos:"adj.",m:"故意的；深思熟虑的",en:"It was a deliberate attempt to mislead us.",zh:"这是故意误导我们的行为。",mn:"de（加强）+ liber（权衡）+ ate → 深思熟虑的"},
{w:"advocate",p:"/ˈædvəkeɪt/",pos:"v.",m:"提倡；拥护",en:"She advocates a healthy lifestyle.",zh:"她提倡健康的生活方式。",mn:"ad（朝向）+ voc（声音）+ ate → 提倡"},
{w:"facilitate",p:"/fəˈsɪlɪteɪt/",pos:"v.",m:"促进；使便利",en:"The new system facilitates communication.",zh:"新系统促进了沟通。",mn:"facil（容易）+ itate → 促进"},
{w:"initiate",p:"/ɪˈnɪʃieɪt/",pos:"v.",m:"发起；开始",en:"They initiated a new project.",zh:"他们发起了一个新项目。",mn:"in（进入）+ it（走）+ iate → 开始"},
{w:"manipulate",p:"/məˈnɪpjuleɪt/",pos:"v.",m:"操纵；控制",en:"He tried to manipulate the situation.",zh:"他试图操纵局面。",mn:"mani（手）+ pul（拉）+ ate → 操纵"},
{w:"negotiate",p:"/nɪˈɡoʊʃieɪt/",pos:"v.",m:"谈判；协商",en:"They negotiated a better deal.",zh:"他们谈成了一笔更好的交易。",mn:"neg（不）+ oti（闲暇）+ ate → 谈判"},
{w:"participate",p:"/pɑːrˈtɪsɪpeɪt/",pos:"v.",m:"参加；参与",en:"Everyone is encouraged to participate.",zh:"鼓励所有人参与。",mn:"part（部分）+ cip（拿）+ ate → 参与"},
{w:"perceive",p:"/pərˈsiːv/",pos:"v.",m:"察觉；认为",en:"I perceived a change in his mood.",zh:"我察觉到他情绪的变化。",mn:"per（完全）+ ceive（抓住）→ 察觉"},
{w:"pursue",p:"/pərˈsuː/",pos:"v.",m:"追求；追赶",en:"She decided to pursue a career in law.",zh:"她决定从事法律职业。",mn:"pur（向前）+ sue（跟随）→ 追求"},
{w:"reinforce",p:"/ˌriːɪnˈfɔːrs/",pos:"v.",m:"加强；巩固",en:"The evidence reinforced his opinion.",zh:"证据加强了他的观点。",mn:"re + in + force（力量）→ 加强"},
{w:"restrain",p:"/rɪˈstreɪn/",pos:"v.",m:"抑制；克制",en:"He could hardly restrain his anger.",zh:"他几乎无法抑制愤怒。",mn:"re（向后）+ strain（拉紧）→ 抑制"},
{w:"retain",p:"/rɪˈteɪn/",pos:"v.",m:"保留；保持",en:"The town retains its old charm.",zh:"小镇保留了旧日的魅力。",mn:"re（向后）+ tain（握住）→ 保留"},
{w:"reveal",p:"/rɪˈviːl/",pos:"v.",m:"揭示；展现",en:"The study revealed some surprising results.",zh:"这项研究揭示了一些令人惊讶的结果。",mn:"re（去掉）+ veal（面纱）→ 揭示"},
{w:"sacrifice",p:"/ˈsækrɪfaɪs/",pos:"v.",m:"牺牲；献出",en:"She sacrificed her career for the family.",zh:"她为了家庭牺牲了自己的事业。",mn:"sacri（神圣）+ fice（做）→ 牺牲"},
{w:"stimulate",p:"/ˈstɪmjuleɪt/",pos:"v.",m:"刺激；激励",en:"The exhibition stimulated interest in art.",zh:"这次展览激发了人们对艺术的兴趣。",mn:"stim（刺）+ ulate → 刺激"},
{w:"tolerate",p:"/ˈtɑːləreɪt/",pos:"v.",m:"容忍；忍受",en:"I can't tolerate that kind of behavior.",zh:"我无法容忍那种行为。",mn:"toler（承受）+ ate → 容忍"},
{w:"transmit",p:"/trænsˈmɪt/",pos:"v.",m:"传输；传播",en:"The disease is transmitted by mosquitoes.",zh:"这种疾病由蚊子传播。",mn:"trans（穿过）+ mit（送）→ 传输"},
{w:"verify",p:"/ˈverɪfaɪ/",pos:"v.",m:"核实；证实",en:"Please verify your email address.",zh:"请核实你的电子邮箱地址。",mn:"ver（真实）+ ify（使）→ 核实"},
{w:"vulnerable",p:"/ˈvʌlnərəbl/",pos:"adj.",m:"脆弱的；易受伤害的",en:"Children are vulnerable to infections.",zh:"儿童容易受到感染。",mn:"vulner（受伤）+ able（能）→ 脆弱的"},
{w:"withdraw",p:"/wɪðˈdrɔː/",pos:"v.",m:"撤回；提取",en:"He decided to withdraw from the race.",zh:"他决定退出比赛。",mn:"with（向后）+ draw（拉）→ 撤回"},
{w:"anticipate",p:"/ænˈtɪsɪpeɪt/",pos:"v.",m:"预期；预料",en:"We anticipate a rise in prices.",zh:"我们预计价格会上涨。",mn:"anti（前）+ cip（拿）+ ate → 预期"},
{w:"coherent",p:"/koʊˈhɪrənt/",pos:"adj.",m:"连贯的；条理清楚的",en:"She gave a coherent explanation.",zh:"她给出了条理清楚的解释。",mn:"co（共同）+ her（粘）+ ent → 连贯的"}
];

const EXTRA=[
["abundant","adj.","丰富的；充裕的"],["accelerate","v.","加速；促进"],["accommodate","v.","容纳；适应"],["acknowledge","v.","承认；致谢"],
["acquire","v.","获得；学到"],["adequate","adj.","足够的；适当的"],["adjust","v.","调整；适应"],["administer","v.","管理；执行"],
["adopt","v.","采用；收养"],["adverse","adj.","不利的；相反的"],["aggregate","v.","聚集；合计"],["allocate","v.","分配；拨出"],
["alternative","n.","替代品；选择"],["analogy","n.","类比；类似"],["apparent","adj.","明显的；表面的"],["appliance","n.","器具；装置"],
["applicable","adj.","适用的；可应用的"],["arbitrary","adj.","任意的；武断的"],["assess","v.","评估；估价"],["assign","v.","分配；指派"],
["assume","v.","假定；承担"],["attain","v.","达到；获得"],["attribute","v.","归因于；属性"],["authentic","adj.","真实的；可靠的"],
["authority","n.","权威；当局"],["available","adj.","可用的；可获得的"],["aware","adj.","意识到的；知道的"],["beneficial","adj.","有益的"],
["capable","adj.","有能力的"],["capacity","n.","容量；能力"],["category","n.","类别；范畴"],["cease","v.","停止；终止"],
["challenge","n.","挑战；质疑"],["circumstance","n.","环境；情况"],["cite","v.","引用；举例"],["classify","v.","分类；归类"],
["collapse","v.","倒塌；崩溃"],["commence","v.","开始；着手"],["commodity","n.","商品；日用品"],["compact","adj.","紧凑的；简洁的"],
["compatible","adj.","兼容的；一致的"],["compel","v.","强迫；迫使"],["competent","adj.","有能力的；胜任的"],["compile","v.","编译；汇编"],
["complement","v.","补充；补足"],["complex","adj.","复杂的；合成的"],["comply","v.","遵守；服从"],["component","n.","组件；成分"],
["comprise","v.","包含；构成"],["concentrate","v.","集中；浓缩"],["concept","n.","概念；观念"],["conclude","v.","得出结论；结束"],
["concurrent","adj.","并发的；同时的"],["conduct","v.","进行；指挥"],["confer","v.","授予；商议"],["confine","v.","限制；禁闭"],
["confirm","v.","确认；证实"],["conflict","n.","冲突；矛盾"],["conform","v.","符合；遵守"],["confront","v.","面对；对抗"],
["consecutive","adj.","连续的；连贯的"],["consensus","n.","共识；一致意见"],["consequence","n.","后果；结果"],["conserve","v.","保存；节约"],
["considerable","adj.","相当大的；重要的"],["consist","v.","组成；在于"],["constant","adj.","不变的；恒定的"],["constitute","v.","构成；组成"],
["constrain","v.","约束；限制"],["construct","v.","建造；构建"],["consult","v.","咨询；商议"],["consume","v.","消耗；消费"],
["contemporary","adj.","当代的；同时代的"],["contend","v.","争辩；主张"],["context","n.","上下文；语境"],["contract","n.","合同；契约"],
["contradict","v.","反驳；矛盾"],["contrary","adj.","相反的；对立的"],["contrast","v.","对比；对照"],["contribute","v.","贡献；捐助"],
["controversial","adj.","有争议的"],["convene","v.","召集；开会"],["convert","v.","转换；改变信仰"],["convey","v.","传达；运输"],
["convict","v.","定罪；宣判有罪"],["cope","v.","应对；处理"],["corporate","adj.","公司的；法人的"],["correspond","v.","通信；符合"],
["corrupt","adj.","腐败的；贪污的"],["crucial","adj.","关键的；决定性的"],["cultivate","v.","培养；耕种"],["cumulative","adj.","累积的；渐增的"],
["currency","n.","货币；流通"],["curriculum","n.","课程；全部课程"],["dedicate","v.","奉献；致力于"],["deficit","n.","赤字；不足"],
["delegate","n.","代表；委派"],["demonstrate","v.","证明；演示"],["denote","v.","表示；意味着"],["derive","v.","源自；获得"],
["designate","v.","指定；命名"],["detect","v.","发现；察觉"],["deviate","v.","偏离；背离"],["device","n.","装置；方法"],
["devote","v.","致力于；奉献"],["diagnose","v.","诊断；判断"],["dilemma","n.","困境；两难"],["discipline","n.","纪律；学科"],
["discrepancy","n.","差异；不一致"],["displace","v.","取代；迫使离开"],["dispose","v.","处理；处置"],["disrupt","v.","扰乱；中断"],
["distinct","adj.","明显的；独特的"],["distinguish","v.","区分；辨别"],["distort","v.","扭曲；歪曲"],["diverse","adj.","多样的；不同的"],
["domain","n.","领域；范围"],["domestic","adj.","国内的；家庭的"],["dominate","v.","支配；占优势"],["draft","n.","草稿；草案"],
["dramatic","adj.","戏剧性的；显著的"],["drastic","adj.","激烈的；极端的"],["dual","adj.","双重的；双的"],["duration","n.","持续时间；期间"],
["dynamic","adj.","动态的；有活力的"],["efficient","adj.","高效的；有能力的"],["element","n.","要素；元素"],["eliminate","v.","消除；淘汰"],
["embody","v.","体现；包含"],["emerge","v.","出现；浮现"],["empirical","adj.","经验的；实证的"],["enable","v.","使能够；启用"],
["encounter","v.","遭遇；遇到"],["enhance","v.","增强；提高"],["enormous","adj.","巨大的；庞大的"],["ensure","v.","确保；保证"]
];

const TPL=[
{en:'The word "{w}" often appears in CET-6 reading passages.',zh:'单词“{w}”常出现在六级阅读文章中。'},
{en:'Try to use "{w}" in your next composition.',zh:'下次作文中试着使用“{w}”。'},
{en:'Many students find "{w}" difficult to remember.',zh:'很多学生觉得“{w}”很难记。'},
{en:'She wrote down "{w}" in her vocabulary notebook.',zh:'她在词汇本上写下了“{w}”。'},
{en:'Understanding "{w}" helps improve your vocabulary.',zh:'理解“{w}”有助于提升词汇量。'}
];

const PRE=[
{p:"re",m:"再"},{p:"un",m:"不"},{p:"in",m:"不/内"},{p:"im",m:"不/内"},
{p:"dis",m:"否定/分开"},{p:"pre",m:"前"},{p:"pro",m:"向前"},{p:"con",m:"共同"},
{p:"com",m:"共同"},{p:"sub",m:"下"},{p:"trans",m:"穿过"},{p:"inter",m:"之间"},
{p:"anti",m:"反"},{p:"auto",m:"自"},{p:"bio",m:"生命"},{p:"co",m:"共同"},
{p:"de",m:"向下/去除"},{p:"e",m:"出"},{p:"ex",m:"出"},{p:"extra",m:"额外"},
{p:"fore",m:"前"},{p:"hyper",m:"超"},{p:"il",m:"不"},{p:"ir",m:"不"},
{p:"macro",m:"大"},{p:"micro",m:"小"},{p:"mono",m:"单"},{p:"multi",m:"多"},
{p:"non",m:"非"},{p:"out",m:"超出"},{p:"over",m:"过度"},{p:"post",m:"后"},
{p:"semi",m:"半"},{p:"super",m:"超"},{p:"tele",m:"远"},{p:"thermo",m:"热"},
{p:"ultra",m:"极"},{p:"under",m:"下"},{p:"up",m:"上"},{p:"counter",m:"反"}
];

const ROOT=[
{r:"act",m:"做"},{r:"audi",m:"听"},{r:"bio",m:"生命"},{r:"ced",m:"走"},
{r:"cept",m:"拿"},{r:"cid",m:"切"},{r:"circ",m:"圆"},{r:"claim",m:"喊"},
{r:"clud",m:"关"},{r:"cogn",m:"知道"},{r:"corp",m:"身体"},{r:"cred",m:"信"},
{r:"cur",m:"跑"},{r:"dic",m:"说"},{r:"duc",m:"引导"},{r:"fac",m:"做"},
{r:"fer",m:"带"},{r:"fid",m:"信"},{r:"flu",m:"流"},{r:"form",m:"形状"},
{r:"fort",m:"强"},{r:"gen",m:"产生"},{r:"grad",m:"走"},{r:"graph",m:"写"},
{r:"hab",m:"有"},{r:"ject",m:"扔"},{r:"jud",m:"判断"},{r:"junct",m:"连接"},
{r:"lex",m:"词"},{r:"loc",m:"地方"},{r:"log",m:"说"},{r:"luc",m:"光"},
{r:"man",m:"手"},{r:"mand",m:"命令"},{r:"mar",m:"海"},{r:"mit",m:"送"},
{r:"mob",m:"动"},{r:"mort",m:"死"},{r:"nat",m:"出生"},{r:"nom",m:"名"},
{r:"nov",m:"新"},{r:"ped",m:"脚"},{r:"pel",m:"推"},{r:"pend",m:"挂"},
{r:"port",m:"带"},{r:"pos",m:"放"},{r:"press",m:"压"},{r:"prim",m:"第一"},
{r:"pul",m:"拉"},{r:"quer",m:"问"},{r:"rupt",m:"断"},{r:"scrib",m:"写"},
{r:"sect",m:"切"},{r:"sens",m:"感觉"},{r:"sequ",m:"跟"},{r:"serv",m:"服务"},
{r:"sist",m:"站"},{r:"sol",m:"太阳"},{r:"spect",m:"看"},{r:"spir",m:"呼吸"},
{r:"sta",m:"站"},{r:"struct",m:"建"},{r:"tact",m:"触"},{r:"ten",m:"握"},
{r:"tend",m:"伸"},{r:"terr",m:"地"},{r:"test",m:"证"},{r:"text",m:"编织"},
{r:"therm",m:"热"},{r:"tract",m:"拉"},{r:"urb",m:"城市"},{r:"vac",m:"空"},
{r:"ven",m:"来"},{r:"ver",m:"真"},{r:"vert",m:"转"},{r:"vid",m:"看"},
{r:"vinc",m:"胜"},{r:"viv",m:"活"},{r:"voc",m:"叫"},{r:"vol",m:"意愿"},
{r:"volv",m:"卷"},{r:"cap",m:"拿"},{r:"card",m:"心"},{r:"celer",m:"快"}
];

const SUF=[
{s:"tion",pos:"n.",m:"行为/结果"},{s:"sion",pos:"n.",m:"行为/结果"},
{s:"ment",pos:"n.",m:"状态/结果"},{s:"ness",pos:"n.",m:"性质/状态"},
{s:"ity",pos:"n.",m:"性质/状态"},{s:"ance",pos:"n.",m:"状态/行为"},
{s:"ence",pos:"n.",m:"状态/性质"},{s:"er",pos:"n.",m:"人/物"},
{s:"or",pos:"n.",m:"人/物"},{s:"ist",pos:"n.",m:"人"},
{s:"ism",pos:"n.",m:"主义/学说"},{s:"able",pos:"adj.",m:"可…的"},
{s:"ible",pos:"adj.",m:"可…的"},{s:"ive",pos:"adj.",m:"有…性质的"},
{s:"ous",pos:"adj.",m:"多…的"},{s:"al",pos:"adj.",m:"…的"},
{s:"ic",pos:"adj.",m:"…的"},{s:"ful",pos:"adj.",m:"充满…的"},
{s:"less",pos:"adj.",m:"无…的"},{s:"ify",pos:"v.",m:"使…"},
{s:"ize",pos:"v.",m:"使…"},{s:"ate",pos:"v.",m:"使…"},
{s:"en",pos:"v.",m:"使…"},{s:"ing",pos:"n.",m:"…的行为"},
{s:"ed",pos:"adj.",m:"…的"},{s:"ly",pos:"adv.",m:"以…方式"}
];

function makeMeaning(pre,root,suf){
  let core;
  if(suf.pos==="n.")core=`${root.m}的${suf.m}`;
  else if(suf.pos==="v.")core=`${suf.m}${root.m}`;
  else if(suf.pos==="adj.")core=suf.m.includes("…")?suf.m.replace("…",root.m):root.m+"的";
  else core=`${root.m}地`;
  if(pre)core=`${pre.m}${core}`;
  return core;
}
function makeGen(id,word,pre,root,suf){
  const meaning=makeMeaning(pre,root,suf);
  const parts=[];if(pre)parts.push(`${pre.p}（${pre.m}）`);
  parts.push(`${root.r}（${root.m}）`);parts.push(`${suf.s}（${suf.pos}）`);
  const mnemonic=parts.join(" + ")+` → ${meaning}`;
  const t=TPL[id%TPL.length];
  return{id,word,phonetic:"",pos:suf.pos,meaning,exampleEn:t.en.replace("{w}",word),exampleZh:t.zh.replace("{w}",word),mnemonic};
}

const TOTAL=6700;
function buildBank(){
  const bank=[],used=new Set();let id=1;
  CORE.forEach(c=>{if(used.has(c.w))return;used.add(c.w);bank.push({id:id++,word:c.w,phonetic:c.p,pos:c.pos,meaning:c.m,exampleEn:c.en,exampleZh:c.zh,mnemonic:c.mn})});
  EXTRA.forEach(([w,pos,m])=>{if(used.has(w)||!w)return;used.add(w);const t=TPL[id%TPL.length];bank.push({id:id++,word:w,phonetic:"",pos,meaning:m,exampleEn:t.en.replace("{w}",w),exampleZh:t.zh.replace("{w}",w),mnemonic:`联想记忆：${w} → ${m}`})});
  const local=new Set(used);let attempts=0,max=(TOTAL-bank.length)*40;
  while(bank.length<TOTAL&&attempts<max){
    attempts++;
    const pre=PRE[randInt(0,PRE.length-1)],root=ROOT[randInt(0,ROOT.length-1)],suf=SUF[randInt(0,SUF.length-1)];
    const wp=Math.random()<0.7;
    const word=(wp?pre.p:"")+root.r+suf.s;
    if(word.length<4||word.length>18)continue;
    if(local.has(word))continue;
    local.add(word);
    bank.push(makeGen(id++,word,wp?pre:null,root,suf));
  }
  return bank;
}
const WORD_BANK=buildBank();
const WORD_MAP=new Map(WORD_BANK.map(w=>[w.id,w]));

/* ===== 状态 ===== */
const state={
  settings:{reviewLimit:100,newLimit:20},
  wordStates:{},learnedIds:new Set(),checkIns:{},
  stats:{streak:0,total:0,dailyFeedback:[]},
  session:null
};

/* ===== DSR ===== */
function intervalFromS(S){return Math.max(1,Math.min(365,Math.round(S)))}
function ensureWS(id){
  if(!state.wordStates[id])state.wordStates[id]={stability:0,difficulty:randInt(4,7),lastReview:null,nextReview:null,reviewCount:0,history:[]};
  return state.wordStates[id];
}
function scheduleFeedback(id,fb){
  const ws=ensureWS(id),today=todayStr();
  if(ws.stability===0&&fb!=="forget")ws.stability=1;
  let interval;
  if(fb==="forget"){ws.stability=Math.max(0.3,ws.stability*0.3);ws.difficulty=Math.min(10,ws.difficulty+0.8);interval=1}
  else if(fb==="fuzzy"){ws.stability=Math.min(365,Math.max(1,ws.stability)*1.2+0.5);ws.difficulty=Math.min(10,ws.difficulty+0.2);interval=Math.max(1,Math.round(intervalFromS(ws.stability)*0.6))}
  else{const df=Math.max(0.5,1.2-ws.difficulty*0.1);ws.stability=Math.min(365,Math.round(Math.max(1,ws.stability)*(1.9*df)+1));interval=intervalFromS(ws.stability)}
  ws.lastReview=today;ws.reviewCount++;
  ws.nextReview=fmtDate(addDays(new Date(),interval));
  ws.history.push({date:today,feedback:fb,interval});
  return interval;
}
function previewInterval(id,fb){
  const ws=ensureWS(id);let S=ws.stability||0,D=ws.difficulty;
  if(fb==="forget")return 1;
  if(S===0)S=1;
  if(fb==="fuzzy"){S=Math.min(365,S*1.2+0.5);return Math.max(1,Math.round(intervalFromS(S)*0.6))}
  const df=Math.max(0.5,1.2-D*0.1);
  S=Math.min(365,Math.round(S*(1.9*df)+1));
  return intervalFromS(S);
}
function fmtInterval(d){
  if(d>=365)return"1年后";
  if(d>=30)return Math.round(d/30)+"个月后";
  return d+"天后";
}
function isDue(id){const ws=state.wordStates[id];if(!ws)return false;if(!ws.nextReview)return ws.stability===0;return ws.nextReview<=todayStr()}
function isLongTerm(id){const ws=state.wordStates[id];return ws&&ws.stability>=60}

/* ===== 初始化 ===== */
function initState(){
  const preLearned=25;
  for(let i=0;i<preLearned&&i<WORD_BANK.length;i++){
    const w=WORD_BANK[i],ws=ensureWS(w.id);
    ws.stability=randInt(1,12);ws.reviewCount=randInt(1,4);
    ws.lastReview=fmtDate(addDays(new Date(),-randInt(1,8)));
    if(i<15)ws.nextReview=fmtDate(addDays(new Date(),randInt(-3,0)));
    else ws.nextReview=fmtDate(addDays(new Date(),randInt(1,6)));
    state.learnedIds.add(w.id);
  }
  const now=new Date(),y=now.getFullYear(),m=now.getMonth();
  for(let d=1;d<now.getDate();d++){
    if(Math.random()<0.75)state.checkIns[`${y}-${pad(m+1)}-${pad(d)}`]=["owl","sprout","star","clover","fire"][randInt(0,4)];
  }
  state.stats.total=Object.keys(state.checkIns).length;
  state.stats.streak=calcStreak();
  state.stats.dailyFeedback=Array.from({length:7},(_,i)=>({date:addDays(new Date(),-(6-i)),know:randInt(8,35),fuzzy:randInt(2,14),forget:randInt(1,7)}));
}
function calcStreak(){let s=0;const d=new Date();while(state.checkIns[fmtDate(d)]){s++;d.setDate(d.getDate()-1)}return s}

/* ===== 页面 ===== */
function switchTab(tab){
  $$(".screen").forEach(s=>s.classList.remove("active"));
  const sc=$(`#screen-${tab}`);if(sc)sc.classList.add("active");
  $$(".tab-item").forEach(t=>t.classList.toggle("active",t.dataset.screen===tab));
  if(tab==="review")renderHome();
  if(tab==="choose")renderBooks();
  if(tab==="stats")renderStats();
  if(tab==="profile")renderProfile();
}
function renderHome(){
  const h=new Date().getHours();
  $("#greetingText").textContent=`${h<6?"夜深了":h<12?"早上好":h<18?"下午好":"晚上好"}，学习者`;
  const due=[...state.learnedIds].filter(id=>isDue(id)&&!isLongTerm(id)).length;
  $("#dueCount").textContent=Math.min(due,state.settings.reviewLimit);
  const un=WORD_BANK.length-state.learnedIds.size;
  $("#newCount").textContent=Math.min(state.settings.newLimit,un);
  $("#bookProgress").textContent=state.learnedIds.size;
  $("#reviewLimitLabel").textContent=state.settings.reviewLimit+" 词";
  $("#newLimitLabel").textContent=state.settings.newLimit+" 词";
  $("#reviewLimitSlider").value=state.settings.reviewLimit;
  $("#newLimitSlider").value=state.settings.newLimit;
  $("#streakDays").textContent=state.stats.streak;
  $("#totalDays").textContent=state.stats.total;
  $("#masteredCount").textContent=[...state.learnedIds].filter(id=>isLongTerm(id)).length;
  renderCalendar();
}
const STAMPS={owl:"🦉",sprout:"🌱",star:"⭐",clover:"🍀",fire:"🔥"};
function renderCalendar(){
  const now=new Date(),y=now.getFullYear(),m=now.getMonth();
  $("#calendarMonthLabel").textContent=`${y}年${m+1}月`;
  const grid=$("#calendarGrid");grid.innerHTML="";
  const fd=new Date(y,m,1).getDay(),dim=new Date(y,m+1,0).getDate(),pd=new Date(y,m,0).getDate();
  ["日","一","二","三","四","五","六"].forEach(d=>{const el=document.createElement("div");el.className="cal-dow";el.textContent=d;grid.appendChild(el)});
  for(let i=fd-1;i>=0;i--){const el=document.createElement("div");el.className="cal-day other-month";el.textContent=pd-i;grid.appendChild(el)}
  for(let d=1;d<=dim;d++){
    const key=`${y}-${pad(m+1)}-${pad(d)}`,el=document.createElement("div");
    el.className="cal-day";
    if(key===todayStr())el.classList.add("today");
    if(state.checkIns[key]){el.classList.add("checked");el.innerHTML=`<span>${d}</span><span class="stamp">${STAMPS[state.checkIns[key]]||"🦉"}</span>`}
    else el.textContent=d;
    grid.appendChild(el);
  }
  const total=fd+dim,rest=(7-(total%7))%7;
  for(let i=1;i<=rest;i++){const el=document.createElement("div");el.className="cal-day other-month";el.textContent=i;grid.appendChild(el)}
}
function renderBooks(){
  const list=$("#bookList");list.innerHTML="";
  [{n:"四级核心词汇",c:"四",col:"#5b8c6f",t:1284,en:false},{n:"六级核心词汇",c:"六",col:"#3e6b50",t:6700,en:true},{n:"考研英语词汇",c:"研",col:"#7a6b5b",t:2284,en:false},{n:"托福核心词汇",c:"托",col:"#6b7a8c",t:3421,en:false}].forEach(b=>{
    const learned=b.en?state.learnedIds.size:0;
    const el=document.createElement("div");el.className="book-item";
    el.innerHTML=`<div class="book-cover" style="background:${b.col}">${b.c}</div><div class="book-info"><div class="book-name">${b.n}${b.en?"":" 🔒"}</div><div class="book-meta">${b.t} 词 · ${b.en?"已加载":"演示版未开放"}</div></div><div class="book-progress">${b.en?learned+"/"+b.t:"未开放"}</div>`;
    el.addEventListener("click",()=>toast(b.en?"当前词书：六级核心词汇（6700 词）":"演示版仅开放六级词库"));
    list.appendChild(el);
  });
}
function renderStats(){
  const chart=$("#learningBarChart");chart.innerHTML="";
  const mx=Math.max(...state.stats.dailyFeedback.map(d=>d.know+d.fuzzy+d.forget),1);
  state.stats.dailyFeedback.forEach(d=>{
    const t=d.know+d.fuzzy+d.forget,h=Math.max(4,(t/mx)*120);
    const col=document.createElement("div");col.className="bar-col";
    col.innerHTML=`<div class="bar-stack" style="height:${h}px"><div class="bar-seg" style="height:${d.know/t*100}%;background:#5b8c6f"></div><div class="bar-seg" style="height:${d.fuzzy/t*100}%;background:#d4a86a"></div><div class="bar-seg" style="height:${d.forget/t*100}%;background:#d47a6a"></div></div><span class="bar-label">${d.date.getMonth()+1}/${d.date.getDate()}</span>`;
    chart.appendChild(col);
  });
  const learned=[...state.learnedIds].map(id=>state.wordStates[id]).filter(Boolean).filter(s=>s.stability>0);
  const stable=learned.filter(s=>s.stability>=7).length;
  const fragile=learned.filter(s=>s.stability<7).length;
  let avg=0;
  if(learned.length)avg=learned.reduce((sum,s)=>{const e=s.lastReview?Math.max(0,(Date.now()-new Date(s.lastReview))/86400000):0;return sum+Math.pow(1+e/(9*Math.max(1,s.stability)),-1)},0)/learned.length;
  $("#memStable").textContent=stable;
  $("#memFragile").textContent=fragile;
  $("#memAvg").textContent=Math.round(avg*100)+"%";
  $("#memMastered").textContent=[...state.learnedIds].filter(id=>isLongTerm(id)).length;
}
function renderProfile(){
  $("#pReviewLimit").textContent=state.settings.reviewLimit+" 词";
  $("#pNewLimit").textContent=state.settings.newLimit+" 词";
  $("#pBankSize").textContent=WORD_BANK.length+" 词";
}
$$(".stat-tab").forEach(tab=>{
  tab.addEventListener("click",()=>{
    $$(".stat-tab").forEach(t=>t.classList.remove("active"));
    tab.classList.add("active");
    ["forgetting","learning","memory"].forEach(p=>{$(`#panel-${p}`).style.display=p===tab.dataset.panel?"flex":"none"});
  });
});
$("#reviewLimitSlider").addEventListener("input",e=>{state.settings.reviewLimit=+e.target.value;renderHome()});
$("#newLimitSlider").addEventListener("input",e=>{state.settings.newLimit=+e.target.value;renderHome()});

/* ===== 学习会话 ===== */
const overlay=$("#studyOverlay"),stageEl=$("#cardStage"),wordCard=$("#wordCard"),fbRow=$("#fbRow");
function makeStats(){return{forget:0,fuzzy:0,know:0}}

function startStudy(){
  let due=[...state.learnedIds].filter(id=>isDue(id)&&!isLongTerm(id));
  due.sort((a,b)=>{
    const sa=state.wordStates[a],sb=state.wordStates[b];
    const na=sa.nextReview||"0000",nb=sb.nextReview||"0000";
    if(na!==nb)return na.localeCompare(nb);
    return sa.stability-sb.stability;
  });
  due=due.slice(0,state.settings.reviewLimit);
  const newIds=[];
  for(let i=0;i<WORD_BANK.length&&newIds.length<state.settings.newLimit;i++){
    const w=WORD_BANK[i];
    if(!state.learnedIds.has(w.id))newIds.push(w.id);
  }
  if(due.length===0&&newIds.length===0){toast("今日没有需要学习的单词 🎉");return}
  const stages=[];
  if(due.length)stages.push({type:"review",queue:due.map(id=>({id})),index:0,stats:makeStats()});
  if(newIds.length)stages.push({type:"new",queue:newIds.map(id=>({id})),index:0,stats:makeStats()});
  state.session={stages,currentStageIndex:0,history:[],accumulator:[],view:"card",transitionData:null};
  overlay.classList.add("active");
  renderSession();
}
function currentStage(){const s=state.session;return s?s.stages[s.currentStageIndex]:null}
function renderSession(){
  const s=state.session;if(!s)return;
  if(s.view==="done"){showDone();return}
  if(s.view==="transition"){showTransition();return}
  const st=currentStage();
  if(!st){s.view="done";showDone();return}
  if(st.index>=st.queue.length){onStageComplete();return}
  showCard();
  renderCardContent(st);
}
function showCard(){
  stageEl.style.display="flex";fbRow.style.display="grid";
  $("#transitionPanel").classList.remove("active");
  $("#donePanel").classList.remove("active");
  $("#studyTop").style.display="flex";
}
function renderCardContent(st){
  const item=st.queue[st.index],word=WORD_MAP.get(item.id);
  if(!word){st.index++;renderSession();return}
  let name=st.type==="review"?"复习":st.type==="new"?"新学":`回顾 ${st.roundNum}`;
  $("#phaseLabel").textContent=name;
  $("#studyCount").textContent=`${st.index+1}/${st.queue.length}`;
  $("#studyProgressFill").style.width=`${st.index/Math.max(1,st.queue.length)*100}%`;
  $("#prevBtn").style.visibility=state.session.history.length?"visible":"hidden";
  $("#wcWord").textContent=word.word;
  $("#wcPhon").textContent=word.phonetic||"";
  $("#wcMeaning").innerHTML=`<span class="pos">${word.pos}</span>${word.meaning}`;
  $("#wcExample").innerHTML=`<div class="ex-en">${word.exampleEn}</div><div class="ex-zh">${word.exampleZh}</div>`;
  $("#wcMnemonic").innerHTML=`<div class="mn-label">助记</div>${word.mnemonic}`;
  wordCard.classList.remove("revealed");
  fbRow.classList.remove("active");
  wordCard.scrollTop=0;
  $("#intForget").textContent=fmtInterval(previewInterval(item.id,"forget"));
  $("#intFuzzy").textContent=fmtInterval(previewInterval(item.id,"fuzzy"));
  $("#intKnow").textContent=fmtInterval(previewInterval(item.id,"know"));
}
function onStageComplete(){
  const s=state.session,st=currentStage();
  if(st.type==="review"){
    const ni=s.stages.findIndex(x=>x.type==="new");
    if(ni!==-1){
      const total=st.queue.length,rate=total?Math.round(st.stats.know/total*100):0;
      s.transitionData={type:"to-new",emoji:"🎯",title:"复习完成",desc:`本轮复习了 ${total} 个单词，认识率 ${rate}%`,stats:[{n:total,l:"复习词数"},{n:rate+"%",l:"认识率"}],nextLabel:"开始学习新词"};
      s.view="transition";renderSession();return;
    }
    proceedToRound();return;
  }
  if(st.type==="new"||st.type==="round")proceedToRound();
}
function proceedToRound(){
  const s=state.session;
  if(s.accumulator.length===0){s.view="done";renderSession();return}
  s.history=[];
  const roundNum=s.stages.filter(x=>x.type==="round").length+1;
  const queue=s.accumulator.map(x=>({id:x.id,fromFeedback:x.feedback}));
  s.accumulator=[];
  s.stages.push({type:"round",roundNum,queue,index:0,stats:makeStats()});
  s.currentStageIndex=s.stages.length-1;
  const desc=roundNum===1?`有 ${queue.length} 个单词需要回顾`:`第 ${roundNum-1} 轮后还有 ${queue.length} 个单词需要回顾`;
  s.transitionData={type:"to-round",emoji:"🔄",title:roundNum===1?"进入回顾":`第 ${roundNum} 轮回顾`,desc,stats:[{n:queue.length,l:"待回顾"}],nextLabel:roundNum===1?"开始回顾":"继续回顾"};
  s.view="transition";renderSession();
}
function showTransition(){
  const s=state.session,data=s.transitionData;
  if(!data){s.view="card";renderSession();return}
  stageEl.style.display="none";fbRow.style.display="none";
  $("#transitionPanel").classList.add("active");
  $("#donePanel").classList.remove("active");
  $("#studyTop").style.display="flex";
  $("#tsEmoji").textContent=data.emoji||"🎯";
  $("#tsTitle").textContent=data.title;
  $("#transitionDesc").textContent=data.desc;
  $("#tsStats").innerHTML=(data.stats||[]).map(x=>`<div class="sp-stat"><div class="n">${x.n}</div><div class="l">${x.l}</div></div>`).join("");
  $("#startNewBtn").textContent=data.nextLabel;
  $("#studyProgressFill").style.width="100%";
  $("#phaseLabel").textContent=data.type==="to-new"?"复习完成":`回顾 ${s.stages.filter(x=>x.type==="round").length}`;
  $("#studyCount").textContent="";
  $("#prevBtn").style.visibility="hidden";
}
function showDone(){
  const s=state.session;
  stageEl.style.display="none";fbRow.style.display="none";
  $("#transitionPanel").classList.remove("active");
  $("#donePanel").classList.add("active");
  $("#studyTop").style.display="none";
  const total=makeStats();
  s.stages.forEach(st=>{total.forget+=st.stats.forget;total.fuzzy+=st.stats.fuzzy;total.know+=st.stats.know});
  const sum=total.forget+total.fuzzy+total.know;
  $("#dsTotal").textContent=sum;
  $("#dsKnow").textContent=total.know;
  $("#dsFuzzy").textContent=total.fuzzy;
  $("#dsForget").textContent=total.forget;
  const rc=s.stages.filter(x=>x.type==="round").length;
  const fr=s.stages.find(x=>x.type==="review"),fn=s.stages.find(x=>x.type==="new");
  const uniq=(fr?fr.queue.length:0)+(fn?fn.queue.length:0);
  $("#doneDesc").textContent=rc>0?`共 ${uniq} 个单词 · 经过 ${rc} 轮回顾后全部掌握`:`共 ${uniq} 个单词 · 一次通过`;
  if(!state.checkIns[todayStr()]){
    state.checkIns[todayStr()]=["owl","sprout","star","clover","fire"][randInt(0,4)];
    state.stats.total=Object.keys(state.checkIns).length;
    state.stats.streak=calcStreak();
  }
}
function continueFromTransition(){
  const s=state.session;if(!s||!s.transitionData)return;
  const data=s.transitionData;s.transitionData=null;s.view="card";
  if(data.type==="to-new"){
    const i=s.stages.findIndex(x=>x.type==="new");
    if(i!==-1)s.currentStageIndex=i;
  }
  renderSession();
}
function handleFeedback(fb){
  const s=state.session;
  if(!s||s.view!=="card")return;
  const st=currentStage();
  if(!st||st.index>=st.queue.length)return;
  const item=st.queue[st.index],id=item.id;
  const ws=state.wordStates[id];
  const wasNew=!state.learnedIds.has(id);
  const snap=ws?JSON.parse(JSON.stringify(ws)):null;
  scheduleFeedback(id,fb);
  if(wasNew)state.learnedIds.add(id);
  let added=false;
  if(fb==="forget"||fb==="fuzzy"){s.accumulator.push({id,feedback:fb});added=true}
  st.stats[fb]++;
  const df=state.stats.dailyFeedback[state.stats.dailyFeedback.length-1];
  if(df)df[fb]++;
  s.history.push({stageIndex:s.currentStageIndex,queueIndex:st.index,id,feedback:fb,snapshot:snap,wasNew,added});
  st.index++;
  renderSession();
}
function goBack(){
  const s=state.session;
  if(!s||!s.history.length||s.view!=="card")return;
  const last=s.history.pop();
  const st=s.stages[last.stageIndex];
  if(!st)return;
  if(last.snapshot)state.wordStates[last.id]=last.snapshot;else delete state.wordStates[last.id];
  if(last.wasNew)state.learnedIds.delete(last.id);
  if(last.added){
    for(let i=s.accumulator.length-1;i>=0;i--){
      if(s.accumulator[i].id===last.id){s.accumulator.splice(i,1);break}
    }
  }
  s.currentStageIndex=last.stageIndex;
  st.index=last.queueIndex;
  st.stats[last.feedback]=Math.max(0,st.stats[last.feedback]-1);
  const df=state.stats.dailyFeedback[state.stats.dailyFeedback.length-1];
  if(df)df[last.feedback]=Math.max(0,df[last.feedback]-1);
  renderSession();
}

/* ===== 交互 ===== */
stageEl.addEventListener("click",e=>{
  if(!state.session||state.session.view!=="card")return;
  if(e.target.closest(".fb-btn"))return;
  wordCard.classList.add("revealed");
  fbRow.classList.add("active");
});
let tx=0,ty=0,ta=false;
stageEl.addEventListener("touchstart",e=>{if(e.touches.length!==1)return;tx=e.touches[0].clientX;ty=e.touches[0].clientY;ta=true},{passive:true});
stageEl.addEventListener("touchend",e=>{if(!ta)return;ta=false;const dx=e.changedTouches[0].clientX-tx,dy=e.changedTouches[0].clientY-ty;if(dx<-55&&Math.abs(dx)>Math.abs(dy)*1.4)goBack()},{passive:true});
$$(".fb-btn").forEach(b=>b.addEventListener("click",e=>{e.stopPropagation();handleFeedback(b.dataset.fb)}));
$("#closeStudyBtn").addEventListener("click",()=>{overlay.classList.remove("active");state.session=null;renderHome()});
$("#prevBtn").addEventListener("click",goBack);
$("#startNewBtn").addEventListener("click",continueFromTransition);
$("#backHomeBtn").addEventListener("click",()=>{overlay.classList.remove("active");state.session=null;renderHome()});
$("#tabBar").addEventListener("click",e=>{const t=e.target.closest(".tab-item");if(t)switchTab(t.dataset.screen)});
$("#startStudyBtn").addEventListener("click",startStudy);

/* ===== Toast / 状态栏 ===== */
let tt=null;
function toast(msg){const el=$("#toast");el.textContent=msg;el.classList.add("show");clearTimeout(tt);tt=setTimeout(()=>el.classList.remove("show"),1800)}
function updateTime(){const d=new Date();$("#statusTime").textContent=`${pad(d.getHours())}:${pad(d.getMinutes())}`}
setInterval(updateTime,10000);

/* ===== 启动 ===== */
initState();
updateTime();
renderHome();
renderBooks();
</script>
</body>
</html>