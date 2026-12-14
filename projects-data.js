/**
 * Daftar proyek portofolio Ghuamisho.
 * Untuk menambah proyek baru, cukup tambahkan objek baru ke dalam array ini,
 * lalu jalankan `git add . && git commit -m "Tambah proyek" && git push`
 * atau `npx vercel --prod` di terminal.
 *
 * Kategori yang tersedia:
 * - "desain-grafis" -> Desain Grafis
 * - "ui-ux"         -> UI/UX Design
 * - "web-dev"       -> Web Development
 */
window.PORTFOLIO_PROJECTS = [
  {
    id: 'proj_flychat',
    title: 'FLYchat — Real-Time Web Messenger',
    category: 'web-dev',
    year: '2026',
    tag: 'WEB APP',
    role: 'UI/UX Designer & Web Developer',
    result:
      'Aplikasi pesan real-time responsif dengan fitur chat 1-on-1, grup, riwayat panggilan, berbagi lokasi, kontak, dan mode gelap/terang.',
    link: 'https://flychatweb1.vercel.app/',
    image: 'assets/flychat.svg',
  },
];
