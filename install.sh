#!/bin/bash

# Super Coach Installer v4.0
# Installs a framework-anchored AI coaching board + the 3 skills into the CURRENT
# project folder, then customises the coaches to this one business.
#
# Model (same as the EdwardAI 外國教練團 pack):
#   routing table in CLAUDE.md  ->  forced Read of the agent file  ->  answer in
#   that coach's framework + voice, anchored to this project's CLAUDE.md.
#
# Run it once per business, from that business's project folder:
#   cd ~/projects/my-other-business
#   bash /path/to/super-coach-installer/install.sh
#
# On Cheuk's Mac there is a launcher on PATH, so from any project folder just run:
#   super-coach                 (add --yes / --coaches=a,b / --force as needed)
# The launcher lives at ~/.local/bin/super-coach and points at the local clone,
# so the private GitHub repo is never contacted.
#
# Nothing about any person is baked into this script. Compatible with bash 3.2
# (stock macOS). No `set -e` (it would abort the questionnaire on the last read).

VERSION="4.0"
SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEST="$(pwd)"
SKILLS_DIR="$HOME/.claude/skills"

FORCE=0
ASSUME_YES=0
COACHES_ARG=""
for a in "$@"; do
    case "$a" in
        --force) FORCE=1 ;;
        --yes|-y) ASSUME_YES=1 ;;
        --coaches=*) COACHES_ARG="${a#--coaches=}" ;;
        -h|--help)
            awk 'NR==1{next}
                 /^#/{sub(/^# ?/,""); print; seen=1; next}
                 !seen && /^[[:space:]]*$/{next}
                 {exit}' "$0"
            exit 0 ;;
    esac
done

if [ -t 1 ]; then
    C='\033[0;36m'; G='\033[0;32m'; B='\033[0;34m'; Y='\033[1;33m'; D='\033[2m'; N='\033[0m'
else
    C=''; G=''; B=''; Y=''; D=''; N=''
fi
say()  { printf "%b\n" "$1"; }
head() { printf "\n%b\n%b\n%b\n" "${C}────────────────────────────────────────────${N}" "${C}▶ $1${N}" "${C}────────────────────────────────────────────${N}"; }
ok()   { printf "%b\n" "${G}✓ $1${N}"; }
skip() { printf "%b\n" "${D}• skipped (exists): $1${N}"; }

ask() {
    local q="$1" def="$2" ans
    if [ "$ASSUME_YES" = 1 ]; then printf "%s" "$def"; return; fi
    if [ -n "$def" ]; then printf "%b [%b]: " "$q" "$def" >&2; else printf "%b: " "$q" >&2; fi
    IFS= read -r ans
    [ -z "$ans" ] && ans="$def"
    printf "%s" "$ans"
}
yesno() {
    local q="$1" def="$2" ans
    if [ "$ASSUME_YES" = 1 ]; then case "$def" in [Yy]*) return 0;; *) return 1;; esac; fi
    printf "%b (y/n) [%s]: " "$q" "$def" >&2
    IFS= read -r ans; [ -z "$ans" ] && ans="$def"
    case "$ans" in [Yy]*) return 0;; *) return 1;; esac
}
read_field() {
    [ -f "$1" ] || return 0
    grep -m1 -E "^\*\*$2:\*\*" "$1" 2>/dev/null | sed -E "s/^\*\*$2:\*\*[[:space:]]*//"
}

# slug -> display name
coach_name() {
    case "$1" in
        cardone) echo "Grant Cardone" ;;
        hormozi) echo "Alex Hormozi" ;;
        gary-vee) echo "Gary Vee" ;;
        brunson) echo "Russell Brunson" ;;
        kennedy) echo "Dan Kennedy" ;;
        belfort) echo "Jordan Belfort" ;;
        godin) echo "Seth Godin" ;;
        tony-robbins) echo "Tony Robbins" ;;
        sahil-bloom) echo "Sahil Bloom" ;;
        jony-ive) echo "Jony Ive" ;;
        *) echo "$1" ;;
    esac
}

ALL_COACHES="cardone hormozi gary-vee brunson kennedy belfort godin tony-robbins sahil-bloom jony-ive"
ALL_SKILLS="dream-team create-agent setup-my-company"

# ----------------------------------------------------------------------------
clear 2>/dev/null || true
cat << 'EOF'
╔════════════════════════════════════════════════════════╗
║        SUPER COACH INSTALLER  v4.0                      ║
║   Framework-anchored AI coaching board + skills         ║
║   installed into THIS project, tuned to THIS business   ║
╚════════════════════════════════════════════════════════╝
EOF
say ""
say "Target folder: ${B}$DEST${N}"
if [ "$SRC" = "$DEST" ]; then
    say "${Y}You're in the installer's own folder.${N} cd into your business's"
    say "project folder first, then run this script by its full path."
    exit 1
fi

# ----------------------------------------------------------------------------
# Identity / business context
# ----------------------------------------------------------------------------
CLAUDE_FILE="$DEST/CLAUDE.md"
MODE="fresh"
YOU_NAME=""; LANG_PREF="廣東話（口語）"; GOAL3=""
BIZ_NAME=""; BIZ_WHAT=""; BIZ_WHO=""; BIZ_EDGE=""; BIZ_GEO=""

if [ -f "$CLAUDE_FILE" ]; then
    MODE="augment"
    ok "Found CLAUDE.md — augment mode"
    say "  I'll add the coaches + skills + routing rules."
    say "  I will NOT rewrite your identity, preferences, or existing sections."
    YOU_NAME=$(read_field "$CLAUDE_FILE" "Name")
    BIZ_NAME=$(read_field "$CLAUDE_FILE" "Business Name"); [ -z "$BIZ_NAME" ] && BIZ_NAME=$(read_field "$CLAUDE_FILE" "Business")
    head "Business context for the coaches (應用層)"
    say "These fill each coach's 應用層 section. Keep them short."
    BIZ_NAME=$(ask "Business / brand name" "$BIZ_NAME")
    BIZ_WHAT=$(ask "What this business does (one line)" "")
    BIZ_WHO=$(ask "Who it sells to (target customer)" "")
    BIZ_EDGE=$(ask "Your differentiator vs a competitor" "")
    BIZ_GEO=$(ask "Main markets / regions" "")
else
    head "Set up this project (no CLAUDE.md yet)"
    YOU_NAME=$(ask "你叫咩名 / your name" "")
    BIZ_NAME=$(ask "公司 / 品牌名 (business name)" "$YOU_NAME")
    BIZ_WHAT=$(ask "呢盤生意做咩 (what it does, one line)" "")
    BIZ_WHO=$(ask "賣俾邊個 (target customer)" "")
    BIZ_EDGE=$(ask "同競爭對手嘅差異化 (differentiator)" "")
    BIZ_GEO=$(ask "主要市場 / 地區 (markets)" "")
    LANG_PREF=$(ask "想用咩語言答你 (reply language)" "$LANG_PREF")
    GOAL3=$(ask "最想 AI 幫你做嘅 3 件事 (comma separated)" "策略, 內容, 執行 roadmap")
fi

# ----------------------------------------------------------------------------
# Coach selection
# ----------------------------------------------------------------------------
head "Coaches"
COACHES=""
if [ -n "$COACHES_ARG" ]; then
    COACHES=$(printf "%s" "$COACHES_ARG" | tr ',' ' ')
elif [ "$ASSUME_YES" = 1 ]; then
    COACHES="$ALL_COACHES"
else
    i=1
    for s in $ALL_COACHES; do
        printf "  %2d) %-14s %s\n" "$i" "$s" "$(coach_name "$s")" >&2
        i=$((i + 1))
    done
    printf "Numbers separated by commas (Enter = all 10): " >&2
    IFS= read -r pick
    if [ -z "$pick" ]; then
        COACHES="$ALL_COACHES"
    else
        set -- $ALL_COACHES
        oldIFS="$IFS"; IFS=','
        for n in $pick; do
            n=$(printf "%s" "$n" | tr -d '[:space:]')
            case "$n" in ''|*[!0-9]*) continue ;; esac
            eval "c=\${$n}"
            [ -n "$c" ] && COACHES="$COACHES $c"
        done
        IFS="$oldIFS"
    fi
fi
COACHES=$(printf "%s" "$COACHES" | tr -s ' ' | sed 's/^ //;s/ $//')
[ -z "$COACHES" ] && { say "${Y}No coaches selected. Nothing to do.${N}"; exit 1; }
ok "Selected: $COACHES"

# ----------------------------------------------------------------------------
# Generate
# ----------------------------------------------------------------------------
head "Installing into $DEST/agents/"
mkdir -p "$DEST/agents/coaches/intel"

APP_TMP=$(mktemp)
for slug in $COACHES; do
    cn=$(coach_name "$slug")
    dest_coach="$DEST/agents/coaches/$slug.md"
    if [ -f "$dest_coach" ] && [ "$FORCE" != 1 ]; then
        skip "agents/coaches/$slug.md"
    else
        {
            printf '## 應用層 — %s\n\n' "${BIZ_NAME:-（未填）}"
            printf -- '- 盤生意做咩：%s\n' "${BIZ_WHAT:-（未填，去 CLAUDE.md 補）}"
            printf -- '- 賣俾邊個：%s\n' "${BIZ_WHO:-（未填）}"
            printf -- '- 差異化：%s\n' "${BIZ_EDGE:-（未填）}"
            printf -- '- 主要市場：%s\n' "${BIZ_GEO:-（未填）}"
            printf -- '- %s 會點切入：每個建議由「%s 而家最痛係咩」開始，扣返「%s」呢個差異化嚟拆。\n' \
                "$cn" "${BIZ_WHO:-目標客戶}" "${BIZ_EDGE:-你嘅差異化}"
            printf -- '- 呢段係安裝時填嘅骨架，用得多就自己 edit，或者喺 `intel/%s/resources.md` 補。\n\n' "$slug"
        } > "$APP_TMP"
        awk 'FNR==NR{app=app $0 ORS; next}
             /^## When to route here/ && !d{printf "%s", app; d=1}
             {print}' "$APP_TMP" "$SRC/assets/coaches/$slug.md" > "$dest_coach"
        ok "agents/coaches/$slug.md"
    fi
    mkdir -p "$DEST/agents/coaches/intel/$slug"
    intel="$DEST/agents/coaches/intel/$slug/resources.md"
    if [ ! -f "$intel" ]; then
        {
            printf '# %s — intel（你累積嘅素材）\n\n' "$cn"
            printf '放喺度嘅嘢，教練回應時會優先引用：\n\n'
            printf -- '- 真實金句 / framework / 例子\n'
            printf -- '- 你試過用佢建議之後，喺 %s 度 work 唔 work\n' "${BIZ_NAME:-呢盤生意}"
            printf -- '- 呢個 lens 應該知道嘅市場細節\n'
        } > "$intel"
    fi
done
rm -f "$APP_TMP"

cp "$SRC/assets/templates/AGENT-TEMPLATE.md"   "$DEST/agents/AGENT-TEMPLATE.md"
cp "$SRC/assets/templates/BUILD-YOUR-AGENTS.md" "$DEST/agents/BUILD-YOUR-AGENTS.md"
cp "$SRC/assets/templates/CLAUDE-ROUTING.md"    "$DEST/agents/CLAUDE-ROUTING.md"
ok "agents/AGENT-TEMPLATE.md, BUILD-YOUR-AGENTS.md, CLAUDE-ROUTING.md"

{
    printf '# Coaches installed here\n\n'
    printf 'Mention a name or a keyword and Claude reads the file first, then answers\n'
    printf 'in that framework, anchored to this project'"'"'s CLAUDE.md.\n\n'
    for slug in $COACHES; do
        printf -- '- **%s** — `%s.md`\n' "$(coach_name "$slug")" "$slug"
    done
    printf '\nSharpen any coach over time by adding to `intel/<slug>/resources.md`.\n'
} > "$DEST/agents/coaches/README.md"
ok "agents/coaches/README.md"

# ----------------------------------------------------------------------------
# Skills
# ----------------------------------------------------------------------------
head "Installing skills into ~/.claude/skills/"
for sk in $ALL_SKILLS; do
    mkdir -p "$SKILLS_DIR/$sk"
    tgt="$SKILLS_DIR/$sk/SKILL.md"
    if [ -f "$tgt" ] && [ "$FORCE" != 1 ]; then
        skip "~/.claude/skills/$sk/SKILL.md"
    else
        cp "$SRC/skills/$sk.SKILL.md" "$tgt"
        ok "~/.claude/skills/$sk/SKILL.md"
    fi
done

# ----------------------------------------------------------------------------
# CLAUDE.md
# ----------------------------------------------------------------------------
head "Wiring CLAUDE.md"

ROUTE_RULE='## 🔴 強制攔截（Routing Rule）

路由關鍵字觸發之後，第一步唔准直接開工。
必須先用 Read 工具讀晒對應嘅 `agents/coaches/<slug>.md`（教練）或 `agents/<name>.md`（員工），
實際讀完先准行動。Agent 檔嘅規則永遠覆寫預設行為。
所有建議必須 anchor 喺呢個 project 嘅 CLAUDE.md，唔准 generic。'

build_routing_table() {
    printf '## 快速路由表 — 教練\n\n'
    printf '| 觸發關鍵字 | 教練 | 動作 |\n|---|---|---|\n'
    for slug in $COACHES; do
        kw=$(grep -m1 '觸發關鍵字：' "$SRC/assets/coaches/$slug.md" | sed 's/^觸發關鍵字：//')
        printf '| %s | %s | 讀 agents/coaches/%s.md |\n' "$kw" "$(coach_name "$slug")" "$slug"
    done
    printf '\n### 員工\n\n| 觸發關鍵字 | 員工 | 動作 |\n|---|---|---|\n| （用 `/create-agent` 加行） | | |\n'
    printf '\n### 全員上陣\n\n| 情況 | 動作 |\n|---|---|\n'
    printf '| 高 stakes、要戰略 + 戰術整合 | `/dream-team [問題]` |\n'
    printf '| 1 位教練夠搞掂 | 直接喚名 |\n'
}

if [ "$MODE" = "fresh" ]; then
    {
        printf '# %s · CLAUDE.md\n\n' "${BIZ_NAME:-$YOU_NAME}"
        printf '**Generated by:** Super Coach Installer v%s · %s\n\n---\n\n' "$VERSION" "$(date +%Y-%m-%d)"
        printf '## 我係邊個\n\n'
        printf '我叫 %s。呢個係 %s 嘅 AI 公司 project。\n\n' "${YOU_NAME:-（填名）}" "${BIZ_NAME:-呢盤生意}"
        printf '## 盤生意\n\n'
        printf '**Business Name:** %s\n' "${BIZ_NAME:-}"
        printf '**做咩:** %s\n' "${BIZ_WHAT:-}"
        printf '**賣俾邊個:** %s\n' "${BIZ_WHO:-}"
        printf '**差異化:** %s\n' "${BIZ_EDGE:-}"
        printf '**主要市場:** %s\n\n' "${BIZ_GEO:-}"
        printf '## 我嘅偏好\n\n'
        printf -- '- 用%s答我\n' "$LANG_PREF"
        printf -- '- 簡潔、可以即刻行動；唔確定嘅嘢要講明，唔好靠估\n'
        printf -- '- 唔好 corporate jargon / hedging / generic template\n'
        printf -- '- 唔好 em dash，用逗號句號括號\n\n'
        printf '## 我最想 AI 幫我做嘅\n\n%s\n\n' "${GOAL3:-策略, 內容, 執行}"
        printf '## 組織圖\n\n```\n        🧑‍💼 %s（CEO）\n              ↓\n   agents/coaches/  ← 10 位教練（顧問）\n   agents/          ← AI 員工（用 /create-agent 加）\n```\n\n' "${YOU_NAME:-我}"
        printf '%s\n\n' "$ROUTE_RULE"
        build_routing_table
        printf '\n## 守則\n\n'
        printf -- '- 刪檔 / 覆蓋檔之前一定要問我\n'
        printf -- '- Secrets 只放 `.env`，永遠唔好寫入 markdown\n'
        printf -- '- 唔准作 case study / 客戶名 / 數字\n'
        printf -- '- 加 agent 之後要重開 Claude Code 先生效\n'
    } > "$CLAUDE_FILE"
    ok "CLAUDE.md created"
else
    added=0
    if ! grep -q '強制攔截' "$CLAUDE_FILE"; then
        printf '\n\n%s\n' "$ROUTE_RULE" >> "$CLAUDE_FILE"
        added=1
    fi
    if ! grep -q '快速路由表 — 教練' "$CLAUDE_FILE"; then
        printf '\n' >> "$CLAUDE_FILE"
        build_routing_table >> "$CLAUDE_FILE"
        added=1
    fi
    if [ "$added" = 1 ]; then
        ok "CLAUDE.md — appended forced-read rule + coach routing table"
    else
        skip "CLAUDE.md already has the routing rule + coach table (edit by hand to change)"
    fi
fi

# ----------------------------------------------------------------------------
# .gitignore
# ----------------------------------------------------------------------------
if [ ! -f "$DEST/.gitignore" ]; then
    printf '.env\n.env.local\n*.secret\n.DS_Store\nnode_modules/\n' > "$DEST/.gitignore"
    ok ".gitignore created"
elif ! grep -q '^\.env$' "$DEST/.gitignore"; then
    printf '\n.env\n.env.local\n*.secret\n' >> "$DEST/.gitignore"
    ok ".gitignore — added .env rules"
fi

# ----------------------------------------------------------------------------
head "Done"
say ""
say "  agents/coaches/         $(printf '%s\n' $COACHES | grep -c .) coach file(s) + intel/ scaffold"
say "  agents/                 AGENT-TEMPLATE, BUILD-YOUR-AGENTS, CLAUDE-ROUTING"
say "  ~/.claude/skills/       dream-team, create-agent, setup-my-company"
say "  CLAUDE.md               ${MODE} — routing table + 🔴 強制攔截 rule"
say ""
say "${Y}Next:${N}"
say "  1. ${Y}Restart Claude Code${N} so the skills and agents load."
say "  2. Open CLAUDE.md, check the 盤生意 section reads right."
say "  3. Fill in each coach's 應用層 as you learn what lands; drop material in"
say "     agents/coaches/intel/<slug>/resources.md."
say "  4. Build your team: ${B}/create-agent [role]${N}"
say "  5. Big decision: ${B}/dream-team [question]${N}"
say ""
