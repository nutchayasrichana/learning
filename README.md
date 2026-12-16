# learning

ชุด [Claude Code](https://claude.com/claude-code) skills สำหรับฝึกภาษาอังกฤษ (สำหรับคนไทย) และเครื่องมือเล็กๆ ที่ใช้บ่อย

A set of Claude Code skills that help Thai speakers learn English, plus a few handy everyday tools.

## Skills

### ภาษาอังกฤษ / English learning

| Command | ทำอะไร |
|---|---|
| `/fix-english <text>` | ตรวจและแก้ประโยคภาษาอังกฤษ พร้อมอธิบายเป็นภาษาไทย |
| `/thai-to-eng <ข้อความ>` | แปลไทยเป็นอังกฤษ ทั้งแบบสบายๆ และแบบสุภาพ |
| `/pronounce <word>` | วิธีออกเสียง: IPA, เสียงหนัก, คำอ่านภาษาไทย |
| `/word-of-day [level] [topic]` | สอนคำศัพท์ใหม่วันละคำ พร้อมแบบทดสอบ |
| `/synonyms <word>` | คำพ้องความหมายและคำตรงข้าม |
| `/confusing-words <w1> <w2>` | อธิบายความต่างของคำที่สับสนง่าย เช่น affect/effect |
| `/phrasal-verb <verb>` | ความหมายของ phrasal verb เช่น give up |
| `/idiom-thai <idiom>` | สำนวนอังกฤษ พร้อมสำนวนไทยที่ใกล้เคียง |
| `/slang-thai <slang>` | แปลคำสแลงอังกฤษเป็นไทย |
| `/short-words <abbr>` | คำย่อ เช่น BRB, ASAP, gonna |

### เครื่องมือ / Tools

| Command | ทำอะไร |
|---|---|
| `/dollar` | อัตราแลกเปลี่ยน 1 USD เป็นบาทวันนี้ |
| `/usd2thb <amount> [usd\|baht]` | แปลงดอลลาร์ ↔ บาท |
| `/timein <city>` | เวลาท้องถิ่น และส่วนต่างจากเวลาไทย |
| `/whatiscap <country>` | เมืองหลวงของประเทศ |
| `/whatiscurrency <country>` | สกุลเงินของประเทศ |

## เอกสาร / Docs

- [แผนการสอน 8 คาบ](docs/lesson-plan.md) — นำ skill เหล่านี้ไปใช้สอนในห้องเรียน / an 8-lesson teaching plan using these skills
- [Worksheet และสื่อการสอน](docs/worksheets/README.md) — ใบงานพร้อมเฉลยสำหรับทั้ง 8 คาบ / printable worksheets with answer keys

## วิธีใช้ / Usage

skill อยู่ในโฟลเดอร์ `.claude/skills/` เปิด Claude Code ในโฟลเดอร์นี้แล้วพิมพ์คำสั่งได้เลย

To use them in every project, copy them to your user skills folder:

```bash
cp -r .claude/skills/* ~/.claude/skills/
```

### อัปเดต skill จาก `~/.claude/skills` / Sync

```bash
./sync-skills.sh --dry-run   # ดูก่อนว่าจะเปลี่ยนอะไร
./sync-skills.sh             # คัดลอกจริง
git add .claude/skills && git commit -m "Sync skills" && git push
```

`/dollar` and `/usd2thb` fetch live rates from [open.er-api.com](https://open.er-api.com) (no API key needed).
