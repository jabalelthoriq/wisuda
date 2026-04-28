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

    .main {
  display: grid;
  grid-template-columns: 280px 320px 1fr;
  gap: 16px;
  padding: 20px 24px;
  max-width: 1600px;
  margin: 0 auto;
}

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
      max-height: 500px;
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

    .live-panel {
      display: flex;
      flex-direction: column;
    }

    .live-body {
      flex: 1;
      display: flex;
      align-items: stretch;
      justify-content: stretch;
      height: 100%;
      padding: 0;
      min-height: 600px;
    }

    #live-frame {
      width: 100%;
      height: 100%;
      border: none;
      display: block;
    }

    .filter-section {
      padding: 12px 16px;
      border-bottom: 1px solid var(--border);
    }

    select {
      padding: 6px 8px;
      border: 1px solid var(--border);
      border-radius: var(--radius-sm);
      background: var(--surface);
      color: var(--text-primary);
      font-size: 12px;
      cursor: pointer;
      width: 100%;
    }

    select option {
      color: var(--text-primary);
    }
  </style>
</head>
<body>

<!-- Header -->
<header class="header">
  <div style="font-weight: 600; font-size: 14px;">Kontrol Live Wisuda</div>
</header>

<!-- Main Grid -->
<div class="main">

 <div class="card">
     <div class="card-header">
      <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
        <rect x="2" y="3" width="20" height="14" rx="2"/><path d="M8 21h8M12 17v4"/>
      </svg>
      Management Database
    </div>
   
  </div>

  <!-- Left: Kontrol Wisudawan -->
  <div class="card">
    <div class="card-header">
      <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
        <rect x="2" y="3" width="20" height="14" rx="2"/><path d="M8 21h8M12 17v4"/>
      </svg>
      Kontrol Wisudawan
    </div>

    <div class="filter-section">
      <label style="display: block; font-size: 11px; font-weight: 600; margin-bottom: 6px;">Pilih Program Studi:</label>
      <select id="filter-prodi">
        <option value="">Semua Program Studi</option>
        @foreach ($data['prodi'] as $p)
        <option value="{{ $p->id }}">{{ $p->jurusanModel->singkatan }} - {{ $p->prodi }}</option>
        @endforeach
        <option value="best">Best Graduates</option>
      </select>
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
      <button class="ctrl-btn" id="btn-next" title="Berikutnya">
        <svg width="14" height="14" viewBox="0 0 24 24" fill="currentColor">
          <path d="M6 18l8.5-6L6 6v12zm2.5-6 5.5 4V8l-5.5 4zM16 6h2v12h-2z"/>
        </svg>
      </button>
    </div>

    <div class="queue-label">Daftar Wisudawan</div>
    <div class="queue-list" id="queue-list"></div>
  </div>

  <!-- Right: Live Preview -->
  <div class="card live-panel">
    <div class="card-header">
      <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
        <circle cx="12" cy="12" r="10"/><circle cx="12" cy="12" r="3"/>
      </svg>
      Tampilan Live
    </div>
    <div class="live-body">
      <iframe id="live-frame" src="/live"></iframe>
    </div>
  </div>
</div>

<script>
  /**
   * Data dari server - structure: prodi dengan wisudawan
   */
  const SERVER_DATA = {
    prodi: @json($data['prodi']),
    terbaik: @json($data['terbaik']),
  };
console.log('RAW PRODI:', SERVER_DATA.prodi[0]);
  let currentIndex = -1;
  let filteredItems = [];
  let selectedFilter = null; // null for all, 'prodi_id' for specific prodi, 'best' for terbaik

  /**
   * Format inisial nama
   */
  function initials(nama) {
    return nama.slice(0, 2).toUpperCase();
  }

  /**
   * Flatten dan filter items dari struktur prodi dengan intro
   */
  function flattenItems() {
  if (selectedFilter === 'best') {
    return SERVER_DATA.terbaik.map(t => ({ ...t, type: 'terbaik' }));
  }

  let all = [];
  let lastJurusanId = null;

  SERVER_DATA.prodi.forEach(p => {
    if (!selectedFilter || p.id == selectedFilter) {

      // Tambah intro saat jurusan berubah
      if (p.jurusan !== lastJurusanId) {

        const jurusanData = {
          singkatan: p.jurusan_model?.singkatan 
                      || p.jurusan_model?.jurusan 
                      || 'Jurusan',
          jurusan: p.jurusan_model?.jurusan 
                    || p.jurusan_model?.singkatan 
                    || 'Jurusan'
        };

        all.push({
          type: 'intro',
          jurusan: jurusanData
        });

        lastJurusanId = p.jurusan;
      }

      if (p.wisudawan && Array.isArray(p.wisudawan)) {
        all = all.concat(
          p.wisudawan.map(w => ({ ...w, type: 'wisudawan' }))
        );
      }
    }
  });

  return all;
}

  /**
   * Filter dan render list items
   */
  function filterAndRender() {
    filteredItems = flattenItems();
    currentIndex = Math.max(-1, Math.min(currentIndex, filteredItems.length - 1));
    renderQueue();
  }

  /**
   * Render queue list (hanya wisudawan, tanpa intro)
   */
  function renderQueue() {
    const el = document.getElementById('queue-list');
    
    // Filter hanya wisudawan items untuk ditampilkan
    const wisudawanItems = filteredItems.filter(item => item.type !== 'intro');
    
    if (wisudawanItems.length === 0) {
      el.innerHTML = '<div style="padding:20px;text-align:center;font-size:13px;color:var(--text-muted)">Tidak ada item</div>';
      return;
    }

    el.innerHTML = wisudawanItems.map((item, i) => {
      let name = '';
      if (item.type === 'terbaik') {
        name = item.name;
      } else {
        name = item.nama;
      }
      // Check jika item ini active berdasarkan index di filteredItems
      const isActive = currentIndex >= 0 && currentIndex < filteredItems.length && filteredItems[currentIndex] === item;
      return `
        <div class="queue-item ${isActive ? 'active' : ''}" onclick="selectItemByObject(this)">
          <span class="q-num">${i + 1}.</span>
          <span class="q-name">${name}</span>
          <span class="q-badge">live</span>
        </div>
      `;
    }).join('');
  }

  /**
   * Select item di queue - by object reference
   */
  function selectItemByObject(element) {
    const wisudawanItems = filteredItems.filter(item => item.type !== 'intro');
    const index = Array.from(element.parentElement.children).indexOf(element);
    const selected = wisudawanItems[index];
    
    // Cari index di filteredItems
    currentIndex = filteredItems.indexOf(selected);
    renderQueue();
  }

  /**
   * Select item di queue
   */
  function selectItem(index) {
    currentIndex = index;
    renderQueue();
  }

  /**
   * Broadcast Channel untuk komunikasi antar-tab
   */
  const controlChannel = new BroadcastChannel('live-control-channel');

  /**
   * Send command ke iframe dan ke live tab lain
   */
  function sendToLive(command) {
    // Kirim ke iframe di control panel
    const frame = document.getElementById('live-frame');
    if (frame && frame.contentWindow) {
      frame.contentWindow.postMessage(command, '*');
    }
    
    // Kirim ke live tab lain via Broadcast Channel
    controlChannel.postMessage(command);
  }

  /**
   * Send command ke live berdasarkan item
   */
  function sendCommandForItem(item) {
    if (item.type === 'intro') {
      sendToLive({
        action: 'intro',
        jurusan: item.jurusan.singkatan?.toLowerCase().replace(/\s+/g, ''),
      });
    } else if (item.type === 'terbaik') {
      sendToLive({
        action: 'slide_terbaik',
        index: filteredItems.indexOf(item),
      });
    } else {
      sendToLive({
        action: 'slide',
        nama: item.nama,
        nim: item.nim,
        prodi: item.prodi,
      });
    }
  }

  /**
   * Handle button play
   */
  document.getElementById('btn-play').addEventListener('click', () => {
    if (currentIndex >= 0 && currentIndex < filteredItems.length) {
      const item = filteredItems[currentIndex];
      sendCommandForItem(item);
    }
  });

  /**
   * Handle button next
   */
  document.getElementById('btn-next').addEventListener('click', () => {
    if (currentIndex < filteredItems.length - 1) {
      currentIndex++;
      renderQueue();
      // Langsung kirim ke live
      if (currentIndex >= 0 && currentIndex < filteredItems.length) {
        const item = filteredItems[currentIndex];
        sendCommandForItem(item);
         console.log('CURRENT ITEM:', filteredItems[currentIndex]);
      }
    }
  });

  /**
   * Handle button prev
   */
  document.getElementById('btn-prev').addEventListener('click', () => {
    if (currentIndex > 0) {
      currentIndex--;
      renderQueue();
      // Langsung kirim ke live
      if (currentIndex >= 0 && currentIndex < filteredItems.length) {
        const item = filteredItems[currentIndex];
        sendCommandForItem(item);
         console.log('CURRENT ITEM:', filteredItems[currentIndex]);
      }
    }
  });

  /**
   * Handle filter prodi
   */
  document.getElementById('filter-prodi').addEventListener('change', (e) => {
    selectedFilter = e.target.value ? e.target.value : null;
    currentIndex = -1;
    filterAndRender();
  });

  /**
   * Initialize
   */
  filterAndRender();
</script>
</body>
</html>
