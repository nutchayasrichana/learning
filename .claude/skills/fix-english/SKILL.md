---
name: fix-english
description: Corrects the user's English sentence or paragraph for grammar, word choice and naturalness, then explains each fix briefly in Thai. Use when the user runs /fix-english or asks to check, correct or make their English sound more natural.
argument-hint: <English text>
---

# Fix my English (explained in Thai)

Text to check: $ARGUMENTS

If no text is given, ask: "พิมพ์ประโยคภาษาอังกฤษที่อยากให้ตรวจได้เลย"

## Reply format

**✅ Corrected:**
> corrected text

**🗣️ More natural (native-style):**
> a smoother version, only if it differs from the corrected one

**📝 What changed:**
| Original | Fixed | Why (Thai) |
|---|---|---|

## Rules
- Keep the user's meaning and tone; don't rewrite more than needed in "Corrected".
- Explain each fix in short simple Thai (e.g. "ใช้ past simple เพราะเหตุการณ์จบแล้ว").
- Point out common Thai-speaker mistakes when they happen: missing articles (a/the), missing plural -s, tense, "I very like" → "I really like", "open/close the light" → "turn on/off".
- If the text is already correct, say "ถูกต้องแล้ว 👍" and optionally offer a more natural version.
