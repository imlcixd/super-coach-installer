# CLAUDE-ROUTING

The installer writes a routing block into your project's `CLAUDE.md`. This file
explains it and holds the canonical text of the forced-read rule so you can
paste it back if it ever gets lost.

---

## The forced-read rule (🔴 強制攔截)

This must stay in `CLAUDE.md`. Without it, Claude answers from memory instead of
reading the agent file, and the whole system degrades to generic advice.

```markdown
## 🔴 強制攔截（Routing Rule）

路由關鍵字觸發之後，第一步唔准直接開工。
必須先用 Read 工具讀晒對應嘅 `agents/coaches/<slug>.md`（教練）
或 `agents/<name>.md`（員工），實際讀完先准行動。
Agent 檔嘅規則永遠覆寫預設行為。
所有建議必須 anchor 喺呢個 project 嘅 CLAUDE.md（你盤生意嘅真實情況），唔准 generic。
```

---

## The routing table

One row per installed coach and per employee. The installer builds the coach rows
from each coach file's `觸發關鍵字：` line. Add employee rows via `/create-agent`.

```markdown
## 快速路由表

### 教練（顧問 — 俾視角）

| 觸發關鍵字 | 教練 | 動作 |
|---|---|---|
| cardone, 10x, outreach, 冇 inbound, 曝光, follow-up, scale | Grant Cardone | 讀 agents/coaches/cardone.md |
| hormozi, offer, 定價, value proposition, package, 報價 | Alex Hormozi | 讀 agents/coaches/hormozi.md |
| gary vee, content strategy, LinkedIn, 演算法, repurpose | Gary Vee | 讀 agents/coaches/gary-vee.md |
| brunson, funnel, customer journey, lead magnet, dream 100 | Russell Brunson | 讀 agents/coaches/brunson.md |
| kennedy, proposal, EOI, capability doc, headline, 定位 | Dan Kennedy | 讀 agents/coaches/kennedy.md |
| belfort, discovery call, pitch, objection, tonality | Jordan Belfort | 讀 agents/coaches/belfort.md |
| godin, differentiation, positioning, SVA, owned audience | Seth Godin | 讀 agents/coaches/godin.md |
| robbins, state, energy, 拖延, consistency, nerves | Tony Robbins | 讀 agents/coaches/tony-robbins.md |
| bloom, five types of wealth, energy calendar, 兩份工, burnout | Sahil Bloom | 讀 agents/coaches/sahil-bloom.md |
| ive, design craft, simplicity, deck, saying no, 出品質素 | Jony Ive | 讀 agents/coaches/jony-ive.md |

### 員工（做嘢 — 交付）

| 觸發關鍵字 | 員工 | 動作 |
|---|---|---|
| （用 /create-agent 加行） | | |

### 全員上陣

| 情況 | 動作 |
|---|---|
| 高 stakes、要戰略 + 戰術整合 | /dream-team [問題] |
| 1 位教練夠搞掂 | 直接喚名，唔使開 dream-team |
```

---

## How the pieces connect

```
你講嘢
  └─ 關鍵字 match 路由表
       └─ 🔴 強制攔截：Read agents/coaches/<slug>.md（或 agents/<name>.md）
            └─ 讀埋 agents/coaches/intel/<slug>/resources.md（如有）
                 └─ 用該 agent 嘅 framework + voice + 匯報格式
                      └─ anchor 喺 CLAUDE.md 嘅生意 context
```
