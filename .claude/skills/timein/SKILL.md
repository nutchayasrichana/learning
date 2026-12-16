---
name: timein
description: Tells the current local time and date in a city or country, and the difference from Thailand time (ICT, UTC+7), e.g. "/timein London". Use when the user runs /timein or asks what time it is somewhere.
argument-hint: <city or country>
allowed-tools: Bash(date:*), Bash(TZ=*)
---

Place: $ARGUMENTS

1. Map the place to its IANA time zone (e.g. London → Europe/London, New York → America/New_York, ญี่ปุ่น → Asia/Tokyo).
2. Get the real current time by running: `TZ=<zone> date '+%a %d %b %Y, %H:%M (%Z, UTC%:z)'` and also `TZ=Asia/Bangkok date '+%H:%M'`. Never guess the time.
3. Reply in this format, and nothing else:

🕐 **<Place>** — <weekday, date, HH:MM> (<zone abbr>, UTC±X)
🇹🇭 Bangkok: HH:MM → <Place> is **X h ahead/behind** Thailand

Rules:
- If the country spans several time zones (USA, Russia, Australia, Brazil, Canada, Indonesia…) and no city was given, show the main zones (up to 4) on separate lines.
- Mention if daylight saving time is currently in effect there.
- If no place was given, ask: "Which city or country? Usage: /timein <place>".
