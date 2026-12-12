# 🌙 IftarBoard — your family's Ramadan, on one board

Built during **BuildGood, the Ramadan Global Buildathon** (LaunchGood × Replit), 7–13 December 2026 — **Productivity track**.

**Live app:** https://sdwous.github.io/iftarboard/ · try it with sample data: https://sdwous.github.io/iftarboard/?demo=1

## The problem
Every Ramadan, families juggle the same questions in five different apps and one chaotic WhatsApp thread:
*What time is iftar? Who is cooking? How much zakat do we owe? Are we on track with the Quran? What are we eating this week?*
The people who struggle most — parents, new Muslims, students far from home — are the least served by subscription paywalls and account walls.

## What IftarBoard does
One free page, **no sign-in, no tracking, works offline** after first load. Everything is stored on the device.

- **Today** — live countdown to iftar (or suhoor), Fajr/Maghrib calculated in-browser from the sun's position for 14 preset cities or your GPS location, fast-length bar, a six-deed daily checklist with streak, and a configurable Ramadan start date for moon-sighting differences.
- **Zakat & Sadaqah** — zakat calculator (cash, gold by gram, business goods, debts, 85 g nisab, multi-currency), zakat al-fitr estimator, a 30-night sadaqah plan generator (even / double in the last ten / triple on odd nights for Laylatul Qadr), and a giving log.
- **Quran plan** — pages-per-day and pages-per-prayer to finish 604 pages in the days left, plus a tap-to-complete 30-juz tracker.
- **Family board** — iftar task board (who cooks, who shops, who sets the table), one-tap WhatsApp-ready summary with tonight's iftar time, and a warm invite generator for a neighbour or someone breaking fast alone.
- **Meals** — 7-day suhoor/iftar rotation (Indonesian home cooking, light & healthy, or budget), scaled shopping list with tick-off and copy.

## Honesty notes
- Prayer times are **solar estimates** calculated client-side (NOAA approximation, Fajr at 18° depression) — the app tells users to confirm with their local masjid timetable.
- Zakat figures are an aid, not a fatwa.
- Deep links (`?tab=zakat`, `?demo=1`) let judges see every feature alive instantly.

## Tech
Single static `index.html` (30 KB), vanilla JS, zero dependencies, zero external requests. Built with AI assistance during build week; commit history shows the build.

## Who it's for
A parent in Demak coordinating iftar for four. A student in London breaking fast alone who wants the checklist and the countdown. Anyone who wants Ramadan organised without another account.
