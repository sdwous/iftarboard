set -e
FONT=/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf
seg(){ # $1 idx $2 image $3 caption $4 narration
  printf '%s' "$3" > vid/cap$1.txt
  ffmpeg -y -v error -loop 1 -i "$2" -f lavfi -i "flite=text='$4':voice=slt" \
    -filter_complex "[0:v]scale=1280:620:force_original_aspect_ratio=decrease,pad=1280:620:(ow-iw)/2:(oh-ih)/2:color=0x0b1026,pad=1280:720:0:0:color=0x0b1026,drawtext=fontfile=$FONT:textfile=vid/cap$1.txt:fontsize=30:fontcolor=0xf6d47c:x=(w-text_w)/2:y=655[v]" \
    -map "[v]" -map 1:a -c:v libx264 -pix_fmt yuv420p -r 30 -c:a aac -shortest vid/seg$1.mp4
}
seg 1 shot-today.png "IftarBoard - your family's Ramadan, on one board" "Assalamu alaikum. This is IftarBoard. Every Ramadan, families juggle the same questions in five apps and one chaotic chat thread. What time is iftar? Who is cooking? How much zakat do we owe? IftarBoard answers all of it on one free page. No sign in. No tracking."
seg 2 shot-today.png "Live iftar countdown, calculated on your device" "The Today tab counts down to iftar, or to suhoor. Fajr and Maghrib are calculated in your browser from the sun position, for fourteen cities or your own location. Below it, a six deed daily checklist with a streak, because small consistent deeds win Ramadan."
seg 3 shot-zakat.png "Zakat calculator + 30-night sadaqah plan" "The Zakat tab does the maths most people dread. Cash, gold by the gram, business goods and debts, against the eighty five gram nisab, in your currency. Then it splits your sadaqah budget across all thirty nights, heavier in the last ten, triple on the odd nights when we seek Laylatul Qadr."
seg 4 shot-quran.png "Quran plan: pages per day, pages per prayer" "Want to finish the Quran this Ramadan? Tell IftarBoard how far you are and how many days are left. It gives you pages per day, and pages after each prayer, so twenty pages never feels heavy. Tap each juz as you complete it."
seg 5 shot-family.png "Family board: who cooks, who shops, settled before Maghrib" "The family board settles who cooks, who shops, and who sets the table, before Maghrib, not during it. One tap copies a ready message for the family WhatsApp group, iftar time included. It even writes a warm invite for a neighbour breaking fast alone."
seg 6 shot-meals.png "Meal planner + shopping list. Try it free, no sign in" "Finally, a seven day suhoor and iftar planner with a scaled shopping list. IftarBoard is live now, free, and works offline. Built during BuildGood for the families who carry Ramadan. May Allah accept our fast."
printf "file 'seg1.mp4'\nfile 'seg2.mp4'\nfile 'seg3.mp4'\nfile 'seg4.mp4'\nfile 'seg5.mp4'\nfile 'seg6.mp4'\n" > vid/list.txt
ffmpeg -y -v error -f concat -safe 0 -i vid/list.txt -c copy -movflags +faststart iftarboard-demo.mp4
ffprobe -v error -show_entries format=duration,size -of default=noprint_wrappers=1 iftarboard-demo.mp4
