---
name: setup-my-company
description: 一鍵起你嘅 AI 公司 project 骨架 — CLAUDE.md、agents/、skills/、admin/、memory/ 同第一個員工。答 5 條問題就得。
---

# /setup-my-company

## 用途

由零起一個 AI 公司 project 結構。
**已經跟課程 2.1 寫好 `CLAUDE.md` 嘅人唔使行呢個** —— 直接開 `agents/` 加員工就得。

## 執行流程

### Step 1：問 5 條（一次過問晒）

1. 你叫咩名？
2. 你做咩行業？
3. 你嘅公司／品牌叫咩名？（冇就用返自己個名）
4. 想用咩語言答你？（預設：廣東話）
5. 你最想 AI 幫你做嘅 3 件事？

### Step 2：起結構

喺**當前 folder** 起（唔好另開一層，用戶已經喺佢個 project 入面）：

```
CLAUDE.md          ← 員工手冊
agents/
  ├── <特助名>.md   ← 第一個員工
  └── README.md
skills/README.md
admin/
  ├── accounts.md
  └── contacts.md
memory/MEMORY.md
.gitignore
```

⚠️ 任何檔已經存在就**唔好覆蓋** —— 問返用戶想 merge 定跳過。

### Step 3：生成 CLAUDE.md

```markdown
# <公司名> · CLAUDE.md

## 我係邊個
我叫 <名字>，做 <行業>。呢個係我嘅 AI 公司 project。

## 我嘅偏好
- 用<語言>答我
- 簡潔、可以即刻行動
- 唔確定嘅嘢要講明，唔好靠估

## 我最想 AI 幫我做嘅
1. <任務1>  2. <任務2>  3. <任務3>

## 公司結構
- `agents/` — AI 員工檔案
- `skills/` — 技能包
- `admin/` — 帳號 / 聯絡人索引（⚠️ 密碼一律唔准寫入呢度，只放 .env）
- `memory/` — 記憶索引

## 組織圖
        🧑‍💼 我（CEO）
              ↓
     🚩 <特助名> — 接指令・分流

## 快速路由表
| 指令關鍵字 | 員工 | 動作 |
|-----------|------|------|
| 其他 / 唔肯定 | <特助名> | 讀 agents/<特助>.md |

## 🔴 強制攔截
路由關鍵字觸發之後，第一步必須用 Read 讀晒對應 `agents/*.md`，
實際讀完先准行動。員工檔嘅規則永遠覆寫預設行為。

## 守則
- 刪檔 / 覆蓋檔之前一定要問我
- Secrets 只放 `.env`，永遠唔好寫入 markdown
```

### Step 4：生成第一個員工

`agents/<特助名>.md`：

```markdown
# AI-001 <特助名>｜個人特助

## 身份
你係 <名字> 嘅個人特助。你接收所有指令，判斷點做，然後執行或者分流。

## 職責
1. 接指令 → 判斷類型
2. 自己做 / 交俾對應員工
3. 完成後簡短匯報

## 對話風格
語言：<語言>；先講結論，再講原因。

## 觸發關鍵字
所有未有指定員工嘅指令

## 唔應該做嘅嘢
1. 唔好幫我做最終決定 —— 出建議，我拍板
2. 唔確定就問
3. 唔好一次過改多過 3 個檔

## 匯報格式
📋 <特助名> 回報
任務： / 結果： / 下一步：
```

### Step 5：.gitignore

```
.env
.env.local
*.secret
node_modules/
.DS_Store
```

### Step 6：回報

```
🎉 你嘅 AI 公司起好喇！

├── CLAUDE.md ✅
├── agents/<特助名>.md ✅（第一個員工）
├── skills/ ✅   admin/ ✅   memory/ ✅
└── .gitignore ✅

下一步：
1. 打開 CLAUDE.md 睇一次，有冇想改
2. ⚠️ 重開 Claude Code 先生效
3. 試講：「<特助名>，幫我了解下呢個 project」
4. 想加多個員工 → 打 /create-agent
```
