const { contextBridge, ipcRenderer } = require('electron');
contextBridge.exposeInMainWorld('thBaza', {
  yukla: (id) => ipcRenderer.invoke('yukla', id),
  saqla: (json, id) => ipcRenderer.invoke('saqla', json, id),
  eskiBaza: () => ipcRenderer.invoke('eskiBaza'),
  asosOl: (id) => ipcRenderer.invoke('asosOl', id),
  asosYoz: (json, id) => ipcRenderer.invoke('asosYoz', json, id),
  eskiOl: (id) => ipcRenderer.invoke('eskiOl', id),
  papka: () => ipcRenderer.invoke('papka'),
  hujjat: (nom, baytlar) => ipcRenderer.invoke('hujjat', nom, baytlar),
  eslatma: (sarlavha, matn) => ipcRenderer.invoke('eslatma', sarlavha, matn),
  tashqi: (url) => ipcRenderer.invoke('tashqi', url),
  qurilmaNomi: () => ipcRenderer.invoke('qurilmaNomi'),
  hisobKir: () => ipcRenderer.invoke('hisobKir'),
  hisobBekor: () => ipcRenderer.invoke('hisobBekor'),
  api: (yol, o) => ipcRenderer.invoke('api', yol, o),
  diskKir: (hint) => ipcRenderer.invoke('diskKir', hint),
  diskBekor: () => ipcRenderer.invoke('diskBekor'),
  diskSorov: (usul, url, sarlavha, tana) => ipcRenderer.invoke('diskSorov', usul, url, sarlavha, tana),
  kabinetOch: (kod, bolim) => ipcRenderer.invoke('kabinetOch', kod, bolim),
  onNozik: (fn) => ipcRenderer.on('nozik', (e, v) => fn(v)),
  onKabYopildi: (fn) => ipcRenderer.on('kabYopildi', () => fn())
});
