// THIjara — kompyuter (.exe) qobig'i. Ma'lumot: %APPDATA%\THIjara\baza.json, har saqlashda kunlik zaxira (oxirgi 30 kun).
const { app, BrowserWindow, ipcMain, Menu, shell, Notification } = require('electron');
const path = require('path'), fs = require('fs');

const papka = path.join(app.getPath('appData'), 'THIjara');
const baza = path.join(papka, 'baza.json'), zax = path.join(papka, 'zaxira');
fs.mkdirSync(zax, { recursive: true });

// Hisoblar böyiça (2026-12-17, Bratan qarori): bitta kompyuterda bir neçta odam işlasa, har bir THE HISOBCHI hisobining
// bazasi alohida: %APPDATA%\THIjara\hisoblar\<id>\baza.json (+ zaxira). Eski umumiy baza.json — «egasi belgilanmagan»:
// birinçi bölib biriktirgan hisobga ko'çiriladi, boşqalarga körinmaydi.
const hId = (id) => { id = Number(id); return Number.isInteger(id) && id > 0 ? id : 0; };
const hYol = (id) => { const d = path.join(papka, 'hisoblar', String(id)); fs.mkdirSync(path.join(d, 'zaxira'), { recursive: true }); return { baza: path.join(d, 'baza.json'), zax: path.join(d, 'zaxira') }; };
function oqi(f, z) {
  for (const x of [f, f + '.tmp']) { try { const t = fs.readFileSync(x, 'utf8'); JSON.parse(t); return t; } catch (e) {} }
  let l = []; try { l = fs.readdirSync(z).filter((x) => x.endsWith('.json')).sort().reverse(); } catch (e) {}
  for (const x of l) { try { const t = fs.readFileSync(path.join(z, x), 'utf8'); JSON.parse(t); return t; } catch (e) {} }
  return null;
}
ipcMain.handle('yukla', (e, id) => { id = hId(id); if (!id) return null; const y = hYol(id); return oqi(y.baza, y.zax); });
ipcMain.handle('saqla', (e, json, id) => {
  id = hId(id); if (!id) throw new Error('Hisobga kirilmagan');
  JSON.parse(json);                                    // buzuq ma'lumot yozilmaydi
  const y = hYol(id);
  fs.writeFileSync(y.baza + '.tmp', json, 'utf8');
  fs.renameSync(y.baza + '.tmp', y.baza);              // yarim yozilgan fayl qolmaydi
  const kun = new Date().toISOString().slice(0, 10);
  fs.writeFileSync(path.join(y.zax, 'baza-' + kun + '.json'), json, 'utf8');
  const z = fs.readdirSync(y.zax).filter(x => x.endsWith('.json')).sort();
  while (z.length > 30) fs.unlinkSync(path.join(y.zax, z.shift()));
  return true;
});
// Google Disk sinxroni uçun asos (oxirgi sinxron holati) — hisob papkasida
ipcMain.handle('asosOl', (e, id) => { id = hId(id); if (!id) return null; try { return fs.readFileSync(path.join(path.dirname(hYol(id).baza), 'sinx-asos.json'), 'utf8'); } catch (x) { return null; } });
ipcMain.handle('asosYoz', (e, json, id) => { id = hId(id); if (!id || typeof json !== 'string') return false; try { JSON.parse(json); const f = path.join(path.dirname(hYol(id).baza), 'sinx-asos.json'); fs.writeFileSync(f + '.tmp', json); fs.renameSync(f + '.tmp', f); return true; } catch (x) { return false; } });
ipcMain.handle('eskiBaza', () => {   // egasi belgilanmagan eski umumiy baza: bor bölsa — qisqa hisobi
  const t = oqi(baza, zax); if (!t) return null;
  try { const b = JSON.parse(t); return { obyekt: (b.obyektlar || []).length, shartnoma: (b.shartnomalar || []).length, shaxs: (b.shaxslar || []).length }; } catch (e) { return null; }
});
ipcMain.handle('eskiOl', (e, id) => {   // eski bazani şu hisobga ko'çiriş (hisobning öz bazasi böş bölsa)
  id = hId(id); if (!id) return { xato: 'kirilmagan' }; const y = hYol(id), t = oqi(baza, zax); if (!t) return { xato: 'yoq' };
  if (fs.existsSync(y.baza)) return { xato: 'band' };
  fs.writeFileSync(y.baza, t, 'utf8');
  const arx = path.join(papka, 'eski-biriktirilgan-' + id + '-' + Date.now()); fs.mkdirSync(arx, { recursive: true });
  for (const f of [baza, baza + '.tmp']) { try { if (fs.existsSync(f)) fs.renameSync(f, path.join(arx, path.basename(f))); } catch (x) {} }
  try { if (fs.existsSync(zax)) fs.renameSync(zax, path.join(arx, 'zaxira')); } catch (x) {}
  fs.mkdirSync(zax, { recursive: true });
  return { ok: true };
});
ipcMain.handle('papka', () => shell.openPath(papka));
// Word hujjat: Hujjatlar\THIjara papkasiga yoziladi va THOffice'da ochiladi (THOffice topilmasa — Windows tanlagan dasturda)
const THOFFICE = path.join(process.env.LOCALAPPDATA || '', 'Programs', 'THE HISOBCHI Office', 'program', 'THE HISOBCHI Office.exe');
ipcMain.handle('hujjat', (e, nom, baytlar) => {
  const dir = path.join(app.getPath('documents'), 'THIjara', 'Hujjatlar');
  fs.mkdirSync(dir, { recursive: true });
  nom = String(nom).replace(/[\\/:*?"<>|]+/g, ' ').trim() || 'hujjat.docx';
  let f = path.join(dir, nom), i = 2;
  const ext = path.extname(nom), asos = nom.slice(0, nom.length - ext.length);
  while (true) { try { fs.writeFileSync(f, Buffer.from(baytlar)); break; } catch (err) { if (i > 20) throw err; f = path.join(dir, asos + ' (' + i++ + ')' + ext); } }  // ochiq (band) fayl ustiga yozilmaydi
  if (ext.toLowerCase() !== '.pdf' && fs.existsSync(THOFFICE)) { const c = require('child_process').spawn(THOFFICE, [f], { detached: true, stdio: 'ignore' }); c.on('error', () => shell.openPath(f)); c.unref(); }
  else shell.openPath(f);
  return f;
});

if (!app.requestSingleInstanceLock()) app.quit();
let oyna;
app.on('second-instance', () => { if (oyna) { if (oyna.isMinimized()) oyna.restore(); oyna.focus(); } });
// Birinchi ishga tushganda Ish stoli va Start menyusida yorliq yaratiladi (keyin foydalanuvchi öchirsa, qayta yaratilmaydi)
function yorliqlar() {
  if (process.platform !== 'win32') return;
  const belgi = path.join(papka, 'yorliq-yaratildi');
  if (fs.existsSync(belgi)) return;
  const opt = { target: process.execPath, cwd: path.dirname(process.execPath), description: 'THE HISOBCHI Ijara — ijara hisobi', icon: process.execPath, iconIndex: 0, appUserModelId: 'uz.thehisobchi.thijara' };
  for (const dir of [app.getPath('desktop'), path.join(app.getPath('appData'), 'Microsoft', 'Windows', 'Start Menu', 'Programs')]) {
    try { shell.writeShortcutLink(path.join(dir, 'THIjara.lnk'), 'create', opt); } catch (e) {}
  }
  fs.writeFileSync(belgi, new Date().toISOString());
}
ipcMain.handle('eslatma', (e, sarlavha, matn) => { if (Notification.isSupported()) { const n = new Notification({ title: sarlavha, body: matn, icon: path.join(__dirname, 'src', 'belgi-256.png') }); n.on('click', () => { if (oyna) { oyna.show(); oyna.focus(); } }); n.show(); } return true; });
ipcMain.handle('qurilmaNomi', () => require('os').hostname());
ipcMain.handle('tashqi', (e, url) => { if (/^(https?:|tg:)/.test(url)) shell.openExternal(url); return true; });
// THE HISOBCHI hisobiga kiriş (Google'ning kompyuter dasturlari usuli): faqat şu kompyuterda (127.0.0.1) vaqtinçalik qabul nuqtasi oçiladi,
// brauzerda kabinet oçiladi; foydalanuvçi saytda kirgan bölsa, sayt belgini şu nuqtaga qaytaradi. «holat» — tasodifiy, boşqa sahifa soxta belgi yubora olmaydi.
let kirish = null;
function kirishYop(natija) { if (!kirish) return; const k = kirish; kirish = null; clearTimeout(k.taymer); try { k.server.close(); } catch (e) {} k.tayyor(natija); }
ipcMain.handle('hisobKir', () => new Promise((tayyor) => {
  kirishYop({ xato: 'bekor' });
  const http = require('http'), crypto = require('crypto'), holat = crypto.randomBytes(24).toString('hex');
  const BET = (sarlavha, matn) => `<!doctype html><html lang="uz"><meta charset="utf-8"><title>THE HISOBCHI Ijara</title><style>body{margin:0;min-height:100vh;display:grid;place-items:center;background:#f4f4ee;font:16px/1.5 system-ui,Segoe UI,Arial,sans-serif;color:#23251a}div{background:#fff;border:1px solid #dcdccb;border-radius:20px;padding:32px 36px;max-width:440px;text-align:center}h1{font-size:22px;font-weight:600;margin:0 0 8px;color:#155058}p{margin:0;color:#66684f}</style><div><h1>${sarlavha}</h1><p>${matn}</p></div><script>setTimeout(function(){window.close()},1500)</script></html>`;
  const server = http.createServer((req, res) => {
    const u = new URL(req.url, 'http://127.0.0.1');
    if (u.pathname !== '/th-hisob') { res.writeHead(404); res.end(); return; }
    const b = u.searchParams.get('belgi') || '', h = u.searchParams.get('holat') || '';
    const ok = h.length === holat.length && crypto.timingSafeEqual(Buffer.from(h), Buffer.from(holat)) && /^q_[0-9a-f]{64}$/.test(b);
    res.writeHead(ok ? 200 : 400, { 'content-type': 'text/html; charset=utf-8', 'cache-control': 'no-store' });
    res.end(ok ? BET('✓ THE HISOBCHI Ijara’ga kirdingiz', 'Dasturga qayting. Bu sahifani yopişingiz mumkin.<br><br>Дастурга қайтинг. · Вернитесь в программу. · Return to the program.') : BET('Kirib bölmadi', 'Dasturda «Kiriş»ni qayta bosing.<br><br>Дастурда «Кириш»ни қайта босинг. · Нажмите «Войти» в программе ещё раз. · Press “Sign in” in the program again.'));
    if (ok) { kirishYop({ belgi: b }); if (oyna) { if (oyna.isMinimized()) oyna.restore(); oyna.show(); oyna.focus(); } }
  });
  server.on('error', () => kirishYop({ xato: 'server' }));
  server.listen(0, '127.0.0.1', () => {
    const port = server.address().port;
    kirish = { server, tayyor, taymer: setTimeout(() => kirishYop({ xato: 'muddat' }), 10 * 60 * 1000) };
    const nom = 'THE HISOBCHI Ijara — ' + require('os').hostname();
    shell.openExternal(`https://thehisobchi.uz/kabinet.html?dastur=thijara&port=${port}&holat=${holat}&nom=${encodeURIComponent(nom)}`);
  });
}));
// Google Diskka zaxira (foydalanuvçi ixtiyori bilan): brauzerda thehisobchi.uz/thijara/disk.html oçiladi, Google ruxsati (faqat drive.file —
// dastur özi yaratgan fayllar) olingaç, qisqa muddatli kalit faqat şu kompyuterdagi 127.0.0.1 nuqtasiga qaytadi. Kalit diskka yozilmaydi.
let disk = null;
function diskYop(natija) { if (!disk) return; const k = disk; disk = null; clearTimeout(k.taymer); try { k.server.close(); } catch (e) {} k.tayyor(natija); }
const diskKirish = (hint) => new Promise((tayyor) => {
  diskYop({ xato: 'bekor' });
  const http = require('http'), crypto = require('crypto'), holat = crypto.randomBytes(24).toString('hex');
  const BET = (sarlavha, matn) => `<!doctype html><html lang="uz"><meta charset="utf-8"><title>THE HISOBCHI Ijara</title><style>body{margin:0;min-height:100vh;display:grid;place-items:center;background:#f4f4ee;font:16px/1.5 system-ui,Segoe UI,Arial,sans-serif;color:#23251a}div{background:#fff;border:1px solid #dcdccb;border-radius:20px;padding:32px 36px;max-width:440px;text-align:center}h1{font-size:22px;font-weight:600;margin:0 0 8px;color:#155058}p{margin:0;color:#66684f}</style><div><h1>${sarlavha}</h1><p>${matn}</p></div><script>history.replaceState(null,'','/');setTimeout(function(){window.close()},1500)</script></html>`;
  const server = http.createServer((req, res) => {
    const u = new URL(req.url, 'http://127.0.0.1');
    if (u.pathname !== '/th-disk') { res.writeHead(404); res.end(); return; }
    const t = u.searchParams.get('token') || '', h = u.searchParams.get('holat') || '', mud = Math.max(60, Math.min(3600, Number(u.searchParams.get('muddat')) || 3600));
    const ok = h.length === holat.length && crypto.timingSafeEqual(Buffer.from(h), Buffer.from(holat)) && /^[\w.\-~+/]{20,4096}$/.test(t);
    res.writeHead(ok ? 200 : 400, { 'content-type': 'text/html; charset=utf-8', 'cache-control': 'no-store' });
    res.end(ok ? BET('✓ Google Disk ulandi', 'Dasturga qayting — zaxira saqlanmoqda. Bu sahifani yopişingiz mumkin.<br><br>Google Диск уланди. · Google Диск подключён. · Google Drive connected.') : BET('Ulab bölmadi', 'Dasturda tugmani qayta bosing.<br><br>Дастурда тугмани қайта босинг. · Нажмите кнопку в программе ещё раз. · Press the button in the program again.'));
    if (ok) { diskYop({ token: t, muddat: mud }); if (oyna) { if (oyna.isMinimized()) oyna.restore(); oyna.show(); oyna.focus(); } }
  });
  server.on('error', () => diskYop({ xato: 'server' }));
  server.listen(0, '127.0.0.1', async () => {
    disk = { server, tayyor, taymer: setTimeout(() => diskYop({ xato: 'muddat' }), 10 * 60 * 1000) };
    hint = /^[^\s@<>"'&?#]+@[^\s@<>"'&?#]+$/.test(String(hint || '')) ? String(hint) : '';   // qaysi poçtaning Diskiga (kabinetda tanlangan)
    let til = '';   // ruxsat sahifasi dastur tilida oçilsin (2026-12-21)
    try { if (oyna && !oyna.isDestroyed()) til = String(await oyna.webContents.executeJavaScript("localStorage.getItem('thijaraTil') || ''", true) || ''); } catch (e) {}
    if (!['uz', 'kiril', 'ru', 'en'].includes(til)) til = '';
    shell.openExternal(`https://thehisobchi.uz/thijara/disk.html?port=${server.address().port}&holat=${holat}` + (hint ? '&hint=' + encodeURIComponent(hint) : '') + (til ? '&til=' + til : ''));
  });
});
ipcMain.handle('diskKir', (e, hint) => diskKirish(hint));
ipcMain.handle('diskBekor', () => { diskYop({ xato: 'bekor' }); return true; });
// Google Drive so'rovlari asosiy jarayondan: faqat Drive API manzillariga
ipcMain.handle('diskSorov', async (e, usul, url, sarlavha, tana) => {
  if (typeof url !== 'string' || !/^https:\/\/www\.googleapis\.com\/(upload\/)?drive\/v3\/files/.test(url)) return { xato: 'manzil' };
  if (!['GET', 'POST', 'PATCH'].includes(usul)) return { xato: 'usul' };
  try {
    const { net } = require('electron');
    const r = await net.fetch(url, { method: usul, headers: sarlavha || {}, body: usul === 'GET' ? undefined : tana, signal: AbortSignal.timeout(60000) });
    return { kod: r.status, matn: await r.text() };
  } catch (x) { return { xato: String(x && x.message || x) }; }
});
// THE HISOBCHI hisobi so'rovlari asosiy jarayondan (Chromium tarmog'i, CORS va sahifa cheklovlarisiz): tarmoq bir lahza uzilsa — qayta urinadi
const API_MANZIL = ['https://api.thehisobchi.uz', 'https://thehisobchi-api.netlify.app', 'https://api.thehisobchi.uz'];   // asosiy, zaxira (Netlify), yana asosiy
function apiJurnal(m) {   // ulanish xatolari — dastur papkasida qisqa jurnal (oxirgi 100 qator), sababini topish uçun
  try { const f = path.join(papka, 'ulanish-jurnali.txt'); let q = []; try { q = fs.readFileSync(f, 'utf8').split('\n').filter(Boolean).slice(-99); } catch (e) {} q.push(new Date().toISOString() + ' ' + m); fs.writeFileSync(f, q.join('\n') + '\n'); } catch (e) {}
}
ipcMain.handle('api', async (e, yol, o) => {
  if (typeof yol !== 'string' || !/^\/hisob\/[a-z/-]+$/.test(yol)) return { xato: 'yol' };
  const { net } = require('electron'); o = o || {}; let oxirgi = '';
  for (let i = 0; i < API_MANZIL.length; i++) {
    try {
      const r = await net.fetch(API_MANZIL[i] + yol, { method: o.method === 'POST' ? 'POST' : 'GET', headers: o.headers || {}, body: o.body, signal: AbortSignal.timeout(15000) });
      const t = await r.text(); let j = {}; try { j = JSON.parse(t); } catch (x) {}
      apiJurnal(yol + ' ' + r.status + ' ' + (r.status === 200 ? '' : t.slice(0, 200)).replace(/\s+/g, ' '));
      return { kod: r.status, j };
    } catch (x) { oxirgi = String(x && x.message || x); apiJurnal(yol + ' XATO ' + API_MANZIL[i] + ' ' + oxirgi); if (i === 1) await new Promise((r) => setTimeout(r, 1500)); }
  }
  return { xato: oxirgi || 'tarmoq' };
});
ipcMain.handle('hisobBekor', () => { kirishYop({ xato: 'bekor' }); return true; });
// ---- Kabinet dastur içida (Bratan, 2026-12-20: «kabinet hamma dasturlarda bir xil, hatto körinişi ham»): saytdagi kabinetning özi alohida oynada.
// Kiriş — bir martalik kod (renderer dastur belgisi bilan oladi). Oyna faqat thehisobchi.uz da qoladi; boşqa havolalar brauzerda oçiladi.
// Kabinet sahifasiga faqat ikkita imkoniyat beriladi (preload-kabinet.js): Google Disk ruxsati (dastur yöli bilan) va pasport/JŞŞIR ni dasturga uzatiş.
const KAB_SAYT = /^https:\/\/(www\.)?thehisobchi\.uz(\/|$)/;
let kabOyna = null;
ipcMain.handle('kabinetOch', (e, kod, bolim) => {
  kod = /^[0-9a-f]{16,128}$/.test(String(kod || '')) ? String(kod) : ''; bolim = /^[a-z-]{0,20}$/.test(String(bolim || '')) ? String(bolim || '') : '';
  const url = 'https://thehisobchi.uz/kabinet.html' + (kod ? '?dk=' + kod : '') + (bolim ? '#' + bolim : '');
  if (kabOyna && !kabOyna.isDestroyed()) { kabOyna.loadURL(url); if (kabOyna.isMinimized()) kabOyna.restore(); kabOyna.show(); kabOyna.focus(); return true; }
  kabOyna = new BrowserWindow({ width: 1240, height: 880, minWidth: 420, minHeight: 500, title: 'THE HISOBCHI kabineti', backgroundColor: '#f4f4ee', autoHideMenuBar: true,
    icon: path.join(__dirname, 'src', 'belgi.ico'),
    webPreferences: { preload: path.join(__dirname, 'preload-kabinet.js'), partition: 'persist:th-kabinet', contextIsolation: true, nodeIntegration: false, sandbox: true } });
  const wc = kabOyna.webContents;
  wc.setWindowOpenHandler(({ url: u }) => {
    if (/^https:\/\/oauth\.telegram\.org\//.test(u)) return { action: 'allow', overrideBrowserWindowOptions: { parent: kabOyna, width: 560, height: 640, autoHideMenuBar: true, webPreferences: { partition: 'persist:th-kabinet', contextIsolation: true, sandbox: true } } };   // Telegram ulash oynasi
    if (/^(https?:|tg:)/.test(u)) shell.openExternal(u); return { action: 'deny' };
  });
  wc.on('will-navigate', (ev, u) => { if (!KAB_SAYT.test(u)) { ev.preventDefault(); if (/^(https?:|tg:)/.test(u)) shell.openExternal(u); } });
  wc.session.setPermissionRequestHandler((w, ruxsat, javob) => javob(ruxsat === 'clipboard-sanitized-write'));
  kabOyna.on('closed', () => { kabOyna = null; if (oyna && !oyna.isDestroyed()) oyna.webContents.send('kabYopildi'); });
  kabOyna.loadURL(url);
  return true;
});
const kabdan = (e) => { try { return kabOyna && e.sender === kabOyna.webContents && KAB_SAYT.test(e.senderFrame.url); } catch (x) { return false; } };
ipcMain.handle('kabDisk', (e, hint) => kabdan(e) ? diskKirish(hint) : { xato: 'ruxsat' });
ipcMain.on('kabNozik', (e, v) => {
  if (!kabdan(e) || !v || typeof v !== 'object') return;
  const ps = String(v.pasport || '').toUpperCase().replace(/\s+/g, '').slice(0, 12), js = String(v.jshshir || '').replace(/\D/g, '').slice(0, 14);
  if (oyna && !oyna.isDestroyed()) oyna.webContents.send('nozik', { pasport: /^[A-Z]{2}\d{7}$/.test(ps) ? ps : '', jshshir: js.length === 14 ? js : '' });
});



app.whenReady().then(() => {
  if (process.platform === 'win32') app.setAppUserModelId('uz.thehisobchi.thijara');
  yorliqlar();
  Menu.setApplicationMenu(null);
  oyna = new BrowserWindow({
    width: 1320, height: 860, minWidth: 900, minHeight: 600, title: 'THE HISOBCHI Ijara', backgroundColor: '#f4f4ee',
    icon: path.join(__dirname, 'src', 'belgi.ico'), show: false,
    webPreferences: { preload: path.join(__dirname, 'preload.js'), contextIsolation: true, nodeIntegration: false, sandbox: true }
  });
  oyna.once('ready-to-show', () => { oyna.maximize(); oyna.show(); });
  oyna.on('closed', () => { oyna = null; if (kabOyna && !kabOyna.isDestroyed()) kabOyna.destroy(); });   // asosiy oyna yopilsa — kabinet oynasi ham (dastur to'liq yopiladi)
  oyna.webContents.setWindowOpenHandler(({ url }) => { if (/^https?:/.test(url)) shell.openExternal(url); return { action: 'deny' }; });
  oyna.webContents.on('before-input-event', (e, i) => { if (i.type === 'keyDown' && i.key === 'F5') oyna.reload(); if (i.type === 'keyDown' && i.key === 'F12' && i.control && i.shift) oyna.webContents.toggleDevTools(); });
  // xavfsizlik: oyna faqat o'z sahifasida qoladi — tashqi havolalar brauzerda oçiladi; kamera, mikrofon va boşqa ruxsatlar berilmaydi
  oyna.webContents.on('will-navigate', (e, url) => { if (!url.startsWith('file:')) { e.preventDefault(); if (/^https?:/.test(url)) shell.openExternal(url); } });
  oyna.webContents.session.setPermissionRequestHandler((wc, ruxsat, javob) => javob(ruxsat === 'notifications' || ruxsat === 'clipboard-sanitized-write'));
  oyna.loadFile(path.join(__dirname, 'src', 'index.html'));
});
app.on('window-all-closed', () => app.quit());
