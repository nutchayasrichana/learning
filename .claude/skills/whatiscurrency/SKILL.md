---
name: whatiscurrency
description: Returns the currency of a country given as the argument, with its ISO code and symbol, e.g. "/whatiscurrency Japan". Use when the user runs /whatiscurrency or asks what money or currency a country uses.
argument-hint: <country>
---

Give the currency of this country: $ARGUMENTS

Reply in this format, and nothing else:

**<Country>** → **<Currency name>** (<ISO code>, <symbol>)

Rules:
- Accept any spelling, language or abbreviation of the country name (e.g. "jp", "ญี่ปุ่น", "USA") and use its common English name in the reply.
- If the country officially uses more than one currency, or uses another country's currency (e.g. Ecuador → US dollar, Montenegro → euro), list them / add one short note.
- Do NOT give exchange rates (they change daily) unless the user asks; if asked, say rates must be checked live.
- If no country was given, ask: "Which country? Usage: /whatiscurrency <country>".
- If the name isn't a recognized country, say so and suggest the closest match.
