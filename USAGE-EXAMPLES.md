# Usage Examples

## 1. New business, from scratch

```bash
cd ~/projects/new-venture
bash ~/tools/super-coach-installer/install.sh
```

No `CLAUDE.md` here, so it asks:

```
你叫咩名 / your name: Cheuk
公司 / 品牌名 (business name): [new-venture]
呢盤生意做咩 (what it does, one line): brand + web for trades businesses
賣俾邊個 (target customer): plumbers, electricians, builders going solo
同競爭對手嘅差異化 (differentiator): fixed-price brand-in-a-box, 2 week turnaround
主要市場 / 地區 (markets): ACT + NSW
想用咩語言答你 (reply language): [廣東話（口語）]
最想 AI 幫你做嘅 3 件事: positioning, LinkedIn content, pricing
Coaches: (Enter = all 10)
```

Result: full `CLAUDE.md`, `agents/coaches/` with all 10 profiles (each carrying a
應用層 section for this business), `agents/coaches/intel/` scaffold, the 3 support
docs, and the 3 skills in `~/.claude/skills/`.

Then: **restart Claude Code.**

## 2. Existing project (augment)

```bash
cd ~/work/3ds-group
bash ~/tools/super-coach-installer/install.sh
```

`CLAUDE.md` exists → augment mode. It asks only the 5 business-context questions,
installs the coaches + skills, and appends the 🔴 強制攔截 rule + coach routing
table to `CLAUDE.md`. Nothing else in your `CLAUDE.md` is touched.

## 3. Just a few coaches

```bash
bash install.sh --coaches=hormozi,godin,jony-ive
```

## 4. Talking to a coach

Trigger by name or keyword. The routing table forces Claude to read the file first.

> "Hormozi, 我個 capability offer 收 $8k flat，客戶成日壓價，點執？"

→ reads `agents/coaches/hormozi.md` → runs the Value Equation, checks which
variable is weakest → gives a specific offer change, anchored to your 應用層
(what you do, who you serve, your differentiator).

> "godin — 我哋要唔要搞 podcast？"

→ reads `agents/coaches/godin.md` → "Who's it for? What's it for?" + Purple Cow
+ 3-year positioning view + Dip vs cul-de-sac.

## 5. Building the team

```
/create-agent 我要一個負責 LinkedIn 內容嘅員工，每星期出 2-3 個 post
```

Claude asks the gaps, checks it doesn't overlap an existing agent, writes
`agents/<name>.md` to `AGENT-TEMPLATE.md` shape, and adds a routing-table row.

## 6. The whole board

```
/dream-team 我應唔應該而家開始擴張去 Melbourne，定focus住 Sydney先？
```

5 strategic archetypes (played by real masters) + 3-4 coaches + your `CLAUDE.md`
context → conflicts surfaced → one synthesised action plan. For decisions, not
execution.

## 7. Sharpening a coach over time

Put real material in `agents/coaches/intel/<slug>/resources.md`:
- quotes / frameworks you've collected
- what worked or didn't when you applied their advice here
- market specifics this lens should know

Coaches check `intel/` and prefer it over the generic profile.

## 8. Next business

Repeat step 1 or 2 in that project's folder. Each project has its own `agents/`
and its own `CLAUDE.md` context. The skills in `~/.claude/skills/` are shared.
