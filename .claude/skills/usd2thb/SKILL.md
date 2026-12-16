---
name: usd2thb
description: Converts US dollars to Thai baht (or baht to dollars) using today's live exchange rate, e.g. "/usd2thb 100" or "/usd2thb 5000 baht". Use when the user runs /usd2thb or asks how much dollars are in baht, or baht in dollars.
argument-hint: <amount> [usd|baht]
allowed-tools: Bash(curl -s https://open.er-api.com/v6/latest/USD*)
---

Convert this amount: $ARGUMENTS

Steps:
1. Get the live rate by running exactly:
   `curl -s https://open.er-api.com/v6/latest/USD`
   Read `rates.THB` (baht per 1 USD) and `time_last_update_utc`.
2. Work out the direction:
   - A plain number, or one marked "$", "usd", "dollar", "ดอลลาร์" → USD to THB.
   - Marked "฿", "thb", "baht", "บาท" → THB to USD.
3. Calculate. Round baht to 2 decimals and dollars to 2 decimals, with thousands separators.

Reply in this format, and nothing else:

💵 **<amount> USD** = **<result> THB** 🇹🇭
(or 🇹🇭 **<amount> THB** = **<result> USD** 💵)

อัตรา / Rate: 1 USD = <rate> THB · 1 THB = <inverse> USD
อัปเดต / Updated: <time_last_update_utc>
หมายเหตุ: อัตรากลางตลาด ธนาคารหรือร้านแลกเงินจริงจะต่างไปเล็กน้อย (มีค่าธรรมเนียม/ส่วนต่าง)

Rules:
- Accept numbers like "1,500", "1.5k", "20$", "฿300", "ร้อยดอลลาร์".
- If no amount is given, show the rate for 1 USD and some quick examples (1, 10, 100, 1,000 USD).
- If the API call fails, say the live rate could not be fetched. Do NOT guess a rate from memory.
