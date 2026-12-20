// THE HISOBCHI kabineti dastur oynasida: sahifaga faqat şu ikki imkoniyat beriladi (Node.js va fayllarga kiriş yöq)
const { contextBridge, ipcRenderer } = require('electron');
contextBridge.exposeInMainWorld('thDastur', {
  nom: 'THIjara',
  diskToken: (hint) => ipcRenderer.invoke('kabDisk', hint),          // Google Disk ruxsati — dasturning öz yöli (brauzer orqali)
  nozik: (v) => ipcRenderer.send('kabNozik', v)           // pasport va JŞŞIR — hujjatlar uçun dasturga
});
