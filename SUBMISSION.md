# BuildGood Ramadan Global Buildathon — paket submit IftarBoard
- Deadline submit: **13 Des 2026 23:59 EST = 14 Des 2026 11:59 WIB** (FAQ + guide resmi)
- Pool: $10.000 (≈ Rp184,1 jt) = $2.000 kredit Replit per track × 5 track (Social Good, Quran, Productivity, Physical Product, Moonshot). Kredit butuh Replit Core aktif, kedaluwarsa 3 bulan.
- Track dipilih: **Productivity**
- Gratis, online dari mana saja, solo boleh, tanpa KYC/X/berbayar/suara asli. Wajib akun Discord untuk ikut build week/team room/mentor.
- Apply: https://build.launchgood.com/apply — form: nama, email, kota, track (opsional), ide (opsional ≤1.200 char), tempat build (opsional). Sesudah apply: klik link di email + jawab onboarding = registrasi selesai. Diterima rolling, email either way.
- Catatan: sumber sekunder menyebut applications close 6 Des 23:59 ET + perks 1.000 builder pertama sudah habis ("All perks are now accounted for. You can still join to build or follow along."). Form apply resmi masih tampil hidup 12 Des 18:33 WIB.

## Isi apply siap paste
- Name: Widodo Saputro
- Email: asuukowe14@gmail.com
- City: Demak, Indonesia
- Track: Productivity
- Where you'll build: Online
- Idea:
```
IftarBoard — your family's Ramadan on one board. One free page, no sign-in: live iftar/suhoor countdown calculated on-device, zakat calculator + 30-night sadaqah plan, Quran completion plan with juz tracker, family iftar task board with one-tap WhatsApp summary, and a 7-day meal planner with shopping list. Built for parents coordinating iftar and students far from home. Live: https://sdwous.github.io/iftarboard/?demo=1
```

## Submission (portal, sesudah diterima)
- Live app: https://sdwous.github.io/iftarboard/ (demo data: ?demo=1)
- Code: https://github.com/sdwous/iftarboard
- Demo video (1:38 ≤ 4:00): https://github.com/sdwous/iftarboard/releases/download/demo-video-v1/iftarboard-demo.mp4
- Tools used: AI coding assistant + vanilla JS, GitHub Pages. No sign-in in app, so no test account needed.
- Pitch: Families juggle Ramadan across five apps and one chaotic WhatsApp thread — iftar time, who cooks, zakat owed, Quran pace, weekly meals. IftarBoard answers all of it on one free page that works offline, stores everything on-device, and needs no account. Judges can try every feature instantly via ?demo=1.

## Audit 12 Des 2026
- JS syntax OK; harness fungsional 14/14 lulus (solar times Demak Fajr 03:59 Maghrib 17:46, zakat Rp6,2 jt dari Rp248 jt, fitr, sadaqah 30 malam, Quran 20,2 hal/hari, task board, invite, gift log, juz, checklist).
- Screenshot headless Chrome desktop 1280×900 + mobile 390×844 + 5 tab demo: bersih, tidak overflow.
- Nol request eksternal saat load (hanya link wa.me saat tombol diklik). 30 KB single file.
- Video 97,8 dtk, 1,9 MB, caption terbakar, voiceover TTS (bukan suara asli), audio mean −16,3 dB max −3,2 dB, frame dicek visual.
- Pages live terverifikasi via fetch 12 Des 18:39 WIB.
