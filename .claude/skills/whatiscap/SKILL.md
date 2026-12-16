---
name: whatiscap
description: Returns the capital city of a country given as the argument, e.g. "/whatiscap Thailand". Use when the user runs /whatiscap or asks for a country's capital.
argument-hint: <country>
---

Give the capital city of this country: $ARGUMENTS

Reply in this format, and nothing else:

**<Country>** → **<Capital>**

Rules:
- Accept any spelling, language or abbreviation of the country name (e.g. "thai", "ไทย", "USA", "uk") and use its common English name in the reply.
- If the country has more than one capital (e.g. South Africa, Bolivia), list them all with a few words on each one's role.
- If the official capital differs from the city people often assume (e.g. Myanmar → Naypyidaw, not Yangon), add one short note.
- If no country was given, ask: "Which country? Usage: /whatiscap <country>".
- If the name isn't a recognized country, say so and suggest the closest match.
