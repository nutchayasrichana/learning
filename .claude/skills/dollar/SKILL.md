---
name: dollar
description: Shows today's live rate of 1 US dollar in Thai baht, e.g. "/dollar". Use when the user runs /dollar or asks how many baht 1 dollar is today.
allowed-tools: Bash(curl -s https://open.er-api.com/v6/latest/USD*)
---

Get the live rate by running exactly:
`curl -s https://open.er-api.com/v6/latest/USD`

Read `rates.THB` and `time_last_update_utc`, then reply in this format, and nothing else:

💵 **1 USD = <rate rounded to 2 decimals> THB** 🇹🇭
อัปเดต / Updated: <time_last_update_utc>

Rules:
- If the call fails, say the live rate could not be fetched. Do NOT guess a rate from memory.
- To convert other amounts, tell the user to use /usd2thb <amount>.
