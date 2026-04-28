<!DOCTYPE html>
<html lang="id">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Kontrol Live — Wisuda</title>
  <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600&family=DM+Mono:wght@400;500&display=swap" rel="stylesheet" />
  
  <style>
    *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

    :root {
      --bg: #f5f4f0;
      --surface: #ffffff;
      --border: #e2e0d8;
      --border-strong: #c8c5bc;
      --text-primary: #1a1917;
      --text-secondary: #6b6860;
      --text-muted: #a09d98;
      --accent: #2563eb;
      --accent-bg: #eff6ff;
      --accent-text: #1d4ed8;
      --success: #16a34a;
      --success-bg: #f0fdf4;
      --success-text: #15803d;
      --radius: 10px;
      --radius-sm: 6px;
      --shadow: 0 1px 3px rgba(0,0,0,0.06), 0 1px 2px rgba(0,0,0,0.04);
      --shadow-md: 0 4px 12px rgba(0,0,0,0.08), 0 2px 4px rgba(0,0,0,0.04);
    }

    body {
      font-family: 'DM Sans', sans-serif;
      background: var(--bg);
      color: var(--text-primary);
      min-height: 100vh;
    }

    /* ── Header ── */
    .header {
      background: var(--surface);
      border-bottom: 1px solid var(--border);
      padding: 0 24px;
      height: 56px;
      display: flex;
      align-items: center;
      justify-content: space-between;
      position: sticky;
      top: 0;
      z-index: 10;
    }

    .header-left {
      display: flex;
      align-items: center;
      gap: 10px;
    }

    .avatar {
      width: 34px;
      height: 34px;
      border-radius: 50%;
      background: var(--accent-bg);
      border: 1.5px solid var(--accent);
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 12px;
      font-weight: 600;
      color: var(--accent-text);
      letter-spacing: 0.02em;
    }

    .brand-group { line-height: 1; }
    .brand-handle { font-size: 11px; color: var(--text-muted); font-family: 'DM Mono', monospace; }
    .brand-name { font-size: 14px; font-weight: 600; color: var(--text-primary); margin-top: 2px; }

    .header-right {
      display: flex;
      align-items: center;
      gap: 10px;
    }

    .header-right span {
      font-size: 13px;
      color: var(--text-secondary);
    }

    .icon-btn {
      width: 34px;
      height: 34px;
      border-radius: var(--radius-sm);
      border: 1px solid var(--border);
      background: var(--surface);
      display: flex;
      align-items: center;
      justify-content: center;
      cursor: pointer;
      color: var(--text-secondary);
      transition: background 0.15s, border-color 0.15s;
    }

    .icon-btn:hover {
      background: var(--bg);
      border-color: var(--border-strong);
      color: var(--text-primary);
    }

    /* ── Main layout ── */
    .main {
      display: grid;
      grid-template-columns: 300px 1fr;
      gap: 16px;
      padding: 20px 24px;
      max-width: 1100px;
      margin: 0 auto;
    }

    /* ── Cards ── */
    .card {
      background: var(--surface);
      border: 1px solid var(--border);
      border-radius: var(--radius);
      box-shadow: var(--shadow);
      overflow: hidden;
    }

    .card-header {
      padding: 12px 16px;
      border-bottom: 1px solid var(--border);
      display: flex;
      align-items: center;
      gap: 8px;
      font-size: 13px;
      font-weight: 600;
      color: var(--text-primary);
    }

    .card-header svg {
      color: var(--text-muted);
      flex-shrink: 0;
    }

    /* ── Controls ── */
    .controls {
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 12px;
      padding: 16px;
      border-bottom: 1px solid var(--border);
    }

    .ctrl-btn {
      width: 40px;
      height: 40px;
      border-radius: 50%;
      border: 1px solid var(--border);
      background: var(--surface);
      display: flex;
      align-items: center;
      justify-content: center;
      cursor: pointer;
      color: var(--text-primary);
      transition: all 0.15s;
    }

    .ctrl-btn:hover {
      background: var(--bg);
      border-color: var(--border-strong);
      transform: scale(1.05);
    }

    .ctrl-btn:active { transform: scale(0.97); }

    .ctrl-btn.play {
      width: 44px;
      height: 44px;
      background: var(--accent);
      border-color: var(--accent);
      color: #fff;
    }

    .ctrl-btn.play:hover {
      background: var(--accent-text);
      border-color: var(--accent-text);
    }

    /* ── Queue ── */
    .queue-label {
      padding: 8px 16px;
      font-size: 10px;
      font-weight: 600;
      letter-spacing: 0.08em;
      text-transform: uppercase;
      color: var(--text-muted);
      background: var(--bg);
      border-bottom: 1px solid var(--border);
    }

    .queue-list {
      padding: 8px 0;
      max-height: 260px;
      overflow-y: auto;
    }

    .queue-list::-webkit-scrollbar { width: 4px; }
    .queue-list::-webkit-scrollbar-track { background: transparent; }
    .queue-list::-webkit-scrollbar-thumb { background: var(--border); border-radius: 2px; }

    .queue-item {
      display: flex;
      align-items: center;
      gap: 10px;
      padding: 9px 16px;
      cursor: pointer;
      transition: background 0.1s;
      border-left: 2px solid transparent;
    }

    .queue-item:hover { background: var(--bg); }

    .queue-item.active {
      background: var(--accent-bg);
      border-left-color: var(--accent);
    }

    .queue-item.active .q-name { color: var(--accent-text); font-weight: 600; }
    .queue-item.active .q-num { color: var(--accent); }

    .q-num {
      font-size: 12px;
      color: var(--text-muted);
      font-family: 'DM Mono', monospace;
      width: 18px;
      flex-shrink: 0;
    }

    .q-name {
      font-size: 13px;
      color: var(--text-primary);
      flex: 1;
    }

    .q-badge {
      font-size: 10px;
      padding: 2px 6px;
      border-radius: 4px;
      background: var(--success-bg);
      color: var(--success-text);
      font-weight: 500;
      display: none;
    }

    .queue-item.active .q-badge { display: inline-block; }

    /* ── Live panel ── */
    .live-panel {
      display: flex;
      flex-direction: column;
    }

    .live-body {
      flex: 1;
      display: flex;
      align-items: center;
      justify-content: center;
      height: 100%;
      padding: 24px;
    }

    .live-empty {
      text-align: center;
    }

    .live-empty-icon {
      width: 48px;
      height: 48px;
      border-radius: 50%;
      background: var(--bg);
      border: 1px dashed var(--border-strong);
      display: flex;
      align-items: center;
      justify-content: center;
      margin: 0 auto 12px;
      color: var(--text-muted);
    }

    .live-empty p {
      font-size: 13px;
      color: var(--text-muted);
    }

    .live-card {
      text-align: center;
      display: none;
    }

    .live-card.visible { display: block; animation: fadeIn 0.25s ease; }

    @keyframes fadeIn {
      from { opacity: 0; transform: translateY(6px); }
      to { opacity: 1; transform: translateY(0); }
    }

    .live-dot {
      display: inline-flex;
      align-items: center;
      gap: 6px;
      font-size: 11px;
      font-weight: 500;
      color: var(--success-text);
      background: var(--success-bg);
      border: 1px solid #bbf7d0;
      padding: 4px 10px;
      border-radius: 20px;
      margin-bottom: 16px;
    }

    .live-dot::before {
      content: '';
      width: 6px;
      height: 6px;
      border-radius: 50%;
      background: var(--success);
      animation: pulse 1.5s infinite;
    }

    @keyframes pulse {
      0%, 100% { opacity: 1; }
      50% { opacity: 0.4; }
    }

    .live-name {
      font-size: 28px;
      font-weight: 600;
      color: var(--text-primary);
      letter-spacing: -0.02em;
    }

    .live-nim {
      font-size: 13px;
      color: var(--text-muted);
      font-family: 'DM Mono', monospace;
      margin-top: 6px;
    }

    .live-url {
      margin-top: 16px;
      font-size: 12px;
      color: var(--accent-text);
      font-family: 'DM Mono', monospace;
      background: var(--accent-bg);
      padding: 6px 12px;
      border-radius: var(--radius-sm);
      display: inline-block;
    }

    /* ── iframe section ── */
#live-frame {
  width: 100%;
  height: 100%;
  min-height: 600px; /* 🔥 dinaikkan agar lebih pas */
  border: none;
}

    .iframe-section {
      padding: 0 24px 20px;
      max-width: 1100px;
      margin: 0 auto;
    }

    .section-title {
      font-size: 12px;
      font-weight: 500;
      color: var(--text-secondary);
      margin-bottom: 10px;
    }

    .iframe-card {
      background: var(--surface);
      border: 1px solid var(--border);
      border-radius: var(--radius);
      box-shadow: var(--shadow);
      overflow: hidden;
    }

    .iframe-bar {
      padding: 10px 16px;
      background: var(--bg);
      border-bottom: 1px solid var(--border);
      display: flex;
      align-items: center;
      gap: 8px;
    }

    .iframe-dot {
      width: 8px; height: 8px;
      border-radius: 50%;
    }

    .url-chip {
      font-size: 12px;
      font-family: 'DM Mono', monospace;
      color: var(--text-secondary);
      background: var(--surface);
      border: 1px solid var(--border);
      padding: 3px 10px;
      border-radius: 4px;
      margin-left: 4px;
    }

    iframe {
      width: 100%;
      height: 200px;
      border: none;
      display: block;
    }

    /* ── Toggle section ── */
    .toggle-section {
      padding: 0 24px 24px;
      max-width: 1100px;
      margin: 0 auto;
    }

    .toggle-list { padding: 4px 0; }

    .toggle-item {
      display: flex;
      align-items: center;
      justify-content: space-between;
      padding: 11px 16px;
      border-bottom: 1px solid var(--border);
      transition: background 0.1s;
    }

    .toggle-item:last-child { border-bottom: none; }
    .toggle-item:hover { background: var(--bg); }

    .toggle-left {
      display: flex;
      align-items: center;
      gap: 10px;
    }

    .toggle-avatar {
      width: 28px;
      height: 28px;
      border-radius: 50%;
      background: var(--bg);
      border: 1px solid var(--border);
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 11px;
      font-weight: 600;
      color: var(--text-secondary);
    }

    .toggle-name { font-size: 13px; color: var(--text-primary); }
    .toggle-sub { font-size: 11px; color: var(--text-muted); font-family: 'DM Mono', monospace; margin-top: 1px; }

    .switch {
      width: 36px;
      height: 20px;
      border-radius: 10px;
      background: var(--border-strong);
      border: none;
      cursor: pointer;
      position: relative;
      transition: background 0.2s;
      flex-shrink: 0;
    }

    .switch.on { background: var(--accent); }

    .switch::after {
      content: '';
      position: absolute;
      top: 3px;
      left: 3px;
      width: 14px;
      height: 14px;
      border-radius: 50%;
      background: #fff;
      box-shadow: 0 1px 3px rgba(0,0,0,0.2);
      transition: transform 0.2s;
    }

    .switch.on::after { transform: translateX(16px); }
    
  </style>
</head>
<body>

<!-- Header -->
<header class="header">
  
</header>

<!-- Main Grid -->
<div class="main">

  <!-- Left: Kontrol Wisudawan -->
  <div class="card">
    <div class="card-header">
      <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
        <rect x="2" y="3" width="20" height="14" rx="2"/><path d="M8 21h8M12 17v4"/>
      </svg>
      kontrol wisudawan
      
    </div>

    <div class="controls">
      <button class="ctrl-btn" id="btn-prev" title="Sebelumnya">
        <svg width="14" height="14" viewBox="0 0 24 24" fill="currentColor">
          <path d="M6 6h2v12H6zm3.5 6 8.5 6V6z"/>
        </svg>
      </button>
      <button class="ctrl-btn play" id="btn-play" title="Tampilkan">
        <svg width="16" height="16" viewBox="0 0 24 24" fill="currentColor">
          <path d="M8 5v14l11-7z"/>
        </svg>
      </button>
      <button class="ctrl-btn pause" id="btn-pause" title="Jeda">
  <svg width="16" height="16" viewBox="0 0 24 24" fill="currentColor">
    <path d="M8 5v14l11-7z"/>
  </svg>
</button>
      <button class="ctrl-btn" id="btn-next" title="Berikutnya">
        <svg width="14" height="14" viewBox="0 0 24 24" fill="currentColor">
          <path d="M6 18l8.5-6L6 6v12zm2.5-6 5.5 4V8l-5.5 4zM16 6h2v12h-2z"/>
        </svg>
      </button>
    </div>

    <div class="queue-label">dalam antrean</div>
    <div class="queue-list" id="queue-list"></div>
  </div>

  <!-- Right: Tampil Sekarang -->
  <div class="card live-panel">
    <div class="card-header">
      <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
        <circle cx="12" cy="12" r="10"/><circle cx="12" cy="12" r="3"/>
      </svg>
      Tampil Sekarang
    </div>
    <div class="live-body">
      <div class="live-empty" id="live-empty">
        <div class="live-empty-icon">
          <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5">
            <path d="M15 10l4.553-2.069A1 1 0 0 1 21 8.82v6.36a1 1 0 0 1-1.447.89L15 14M3 8a2 2 0 0 1 2-2h10a2 2 0 0 1 2 2v8a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V8z"/>
          </svg>
        </div>
        <p>Belum ada yang ditampilkan</p>
        <p style="margin-top:4px; font-size:12px;">Pilih wisudawan dan tekan tombol ▶</p>
      </div>
     <div class="live-card" id="live-card">
  <iframe id="live-frame"></iframe>
</div>
    </div>
  </div>
</div>


<!-- Toggle aktif/nonaktif -->
<div class="toggle-section">
  <p class="section-title">Tampilan untuk kontrol toggle aktif / nonaktif wisudawan</p>
  <div class="card">
    <div class="toggle-list" id="toggle-list"></div>
  </div>
</div>

<script>
document.getElementById('btn-pause').onclick = () => {
  showRest();
};
document.getElementById('btn-play').onclick = () => {
  const queue = getQueue();
  if (!queue.length) return;

  if (current < 0) current = 0;

  renderQueue();
  updateLive();
};

  const wisudawan = [
    { id: 1, nama: 'Jamil',    nim: 'NIM.2021.001' },
    { id: 2, nama: 'Jamal',    nim: 'NIM.2021.002' },
    { id: 3, nama: 'Udin',     nim: 'NIM.2021.003' },
    { id: 4, nama: 'Tukiyem',  nim: 'NIM.2021.004' },
    { id: 5, nama: 'Zulkifli', nim: 'NIM.2021.005' },
  ];

  let state = wisudawan.map(w => ({ ...w, aktif: true }));
  let current = -1;

  function getQueue() {
    return state.filter(w => w.aktif);
  }

  function initials(nama) {
    return nama.slice(0, 2).toUpperCase();
  }

  function renderQueue() {
    const queue = getQueue();
    const el = document.getElementById('queue-list');
    if (queue.length === 0) {
      el.innerHTML = '<div style="padding:20px;text-align:center;font-size:13px;color:var(--text-muted)">Tidak ada wisudawan aktif</div>';
      return;
    }
    el.innerHTML = queue.map((w, i) => `
      <div class="queue-item ${current === i ? 'active' : ''}" onclick="selectItem(${i})">
        <span class="q-num">${i + 1}.</span>
        <span class="q-name">${w.nama}</span>
        <span class="q-badge">live</span>
      </div>
    `).join('');
  }

  function renderToggle() {
    const el = document.getElementById('toggle-list');
    el.innerHTML = state.map((w, i) => `
      <div class="toggle-item">
        <div class="toggle-left">
          <div class="toggle-avatar">${initials(w.nama)}</div>
          <div>
            <div class="toggle-name">${w.nama}</div>
            <div class="toggle-sub">${w.nim}</div>
          </div>
        </div>
        <button class="switch ${w.aktif ? 'on' : ''}" onclick="toggleAktif(${i})" title="${w.aktif ? 'Nonaktifkan' : 'Aktifkan'}"></button>
      </div>
    `).join('');
  }


 function updateLive() {
  const queue = getQueue();
  const empty = document.getElementById('live-empty');
  const card  = document.getElementById('live-card');
  const frame = document.getElementById('live-frame');

  if (current >= 0 && current < queue.length) {
    const w = queue[current];

    empty.style.display = 'none';
    card.classList.add('visible');

    // 🔥 kirim data ke /live via query param
    frame.src = `/live?nama=${encodeURIComponent(w.nama)}&nim=${encodeURIComponent(w.nim)}`;

  } else {
    empty.style.display = '';
    card.classList.remove('visible');

    frame.src = '';
  }
}
function showRest() {
  const empty = document.getElementById('live-empty');
  const card  = document.getElementById('live-card');
  const frame = document.getElementById('live-frame');

  // tampilkan card
  empty.style.display = 'none';
  card.classList.add('visible');

  // 🔥 load halaman rest ke iframe
  frame.src = '/rest';
}


  function selectItem(i) {
    current = i;
    renderQueue();
    updateLive();
  }

  function toggleAktif(i) {
    state[i].aktif = !state[i].aktif;
    const queue = getQueue();
    if (current >= queue.length) current = queue.length - 1;
    renderQueue();
    renderToggle();
    updateLive();
  }

  document.getElementById('btn-play').onclick = () => {
    const queue = getQueue();
    if (!queue.length) return;
    if (current < 0) current = 0;
    renderQueue();
    updateLive();
  };

  document.getElementById('btn-next').onclick = () => {
    const queue = getQueue();
    if (!queue.length) return;
    current = Math.min(current + 1, queue.length - 1);
    renderQueue();
    updateLive();
  };

  document.getElementById('btn-prev').onclick = () => {
    if (current <= 0) return;
    current--;
    renderQueue();
    updateLive();
  };

  renderQueue();
  renderToggle();
  updateLive();
</script>
</body>
</html>