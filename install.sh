#!/bin/bash

# Super Coach Installer v3.0
# Generates a personalised Claude Code coaching setup for ANY person + ANY business.
# Run it once per business/project. Nothing about you is baked into this script.
#
# GitHub: github.com/imlcixd/super-coach-installer
# Compatible with bash 3.2 (stock macOS) and newer.

# Note: we deliberately do NOT use `set -e`. `read` returns non-zero at EOF and
# that would abort the questionnaire on the last answer.

# ----------------------------------------------------------------------------
# Colours
# ----------------------------------------------------------------------------
if [ -t 1 ]; then
    CYAN='\033[0;36m'; GREEN='\033[0;32m'; BLUE='\033[0;34m'
    YELLOW='\033[1;33m'; RED='\033[0;31m'; NC='\033[0m'
else
    CYAN=''; GREEN=''; BLUE=''; YELLOW=''; RED=''; NC=''
fi

VERSION="3.0"
PROJECT_DIR="$(pwd)"
CLAUDE_FILE="$PROJECT_DIR/CLAUDE.md"
SETUP_DIR="$PROJECT_DIR/super-coach-setup"
COACHES_DIR="$SETUP_DIR/agents/coaches"
EMPLOYEES_DIR="$SETUP_DIR/agents/employees"

# ----------------------------------------------------------------------------
# Helpers
# ----------------------------------------------------------------------------

say()      { printf "%b\n" "$1"; }
heading()  { printf "\n%b\n%b\n%b\n" "${CYAN}────────────────────────────────────────────${NC}" "${CYAN}▶ $1${NC}" "${CYAN}────────────────────────────────────────────${NC}"; }
ok()       { printf "%b\n" "${GREEN}✓ $1${NC}"; }

# ask "Question" "default"  -> echoes the answer (prompt goes to stderr)
ask() {
    local q="$1" def="$2" ans
    if [ -n "$def" ]; then
        printf "%b [%b]: " "$q" "$def" >&2
    else
        printf "%b: " "$q" >&2
    fi
    IFS= read -r ans
    [ -z "$ans" ] && ans="$def"
    printf "%s" "$ans"
}

# yesno "Question" "Y|N"  -> returns 0 for yes, 1 for no
yesno() {
    local q="$1" def="$2" ans
    printf "%b (y/n) [%s]: " "$q" "$def" >&2
    IFS= read -r ans
    [ -z "$ans" ] && ans="$def"
    case "$ans" in
        [Yy]*) return 0 ;;
        *)     return 1 ;;
    esac
}

# pick_many "Prompt" opt1 opt2 ...  -> echoes chosen options, one per line
pick_many() {
    local prompt="$1"; shift
    local opts=("$@") i input n oldIFS
    printf "%b\n" "$prompt" >&2
    for i in "${!opts[@]}"; do
        printf "  %d) %s\n" "$((i + 1))" "${opts[$i]}" >&2
    done
    printf "Numbers separated by commas (Enter = all): " >&2
    IFS= read -r input
    if [ -z "$input" ]; then
        printf "%s\n" "${opts[@]}"
        return
    fi
    oldIFS="$IFS"; IFS=','
    set -- $input
    IFS="$oldIFS"
    for n in "$@"; do
        n=$(printf "%s" "$n" | tr -d '[:space:]')
        case "$n" in ''|*[!0-9]*) continue ;; esac
        if [ "$n" -ge 1 ] && [ "$n" -le "${#opts[@]}" ]; then
            printf "%s\n" "${opts[$((n - 1))]}"
        fi
    done
}

lower() { printf "%s" "$1" | tr '[:upper:]' '[:lower:]'; }

# slugify "Grant Cardone" -> grant-cardone
slugify() {
    printf "%s" "$1" | tr '[:upper:]' '[:lower:]' | tr ' _/' '---' | tr -cd 'a-z0-9-'
}

# json_escape: escape backslash and double-quote for JSON string values
json_escape() { printf "%s" "$1" | sed 's/\\/\\\\/g; s/"/\\"/g'; }

# read_field FILE "Label" -> value of a "**Label:** value" line, if present
read_field() {
    [ -f "$1" ] || return 0
    grep -m1 -E "^\*\*$2:\*\*" "$1" 2>/dev/null | sed -E "s/^\*\*$2:\*\*[[:space:]]*//"
}

# ----------------------------------------------------------------------------
# Intro
# ----------------------------------------------------------------------------

clear 2>/dev/null || true
cat << 'EOF'
╔════════════════════════════════════════════════════════╗
║          SUPER COACH INSTALLER  v3.0                    ║
║   Personalised AI coaching setup for your business      ║
╚════════════════════════════════════════════════════════╝
EOF
say ""
say "Answer a handful of questions. Everything generated is driven by your"
say "answers, saved to ${BLUE}super-coach-setup/${NC}. Run again for each business."
say ""

# Prefill from an existing CLAUDE.md if there is one
PF_NAME=""; PF_BIZ=""; PF_LOC=""
if [ -f "$CLAUDE_FILE" ]; then
    ok "Found CLAUDE.md — using it for defaults where possible"
    PF_NAME=$(read_field "$CLAUDE_FILE" "Name")
    PF_LOC=$(read_field "$CLAUDE_FILE" "Location")
    PF_BIZ=$(read_field "$CLAUDE_FILE" "Business Name")
    [ -z "$PF_BIZ" ] && PF_BIZ=$(read_field "$CLAUDE_FILE" "Business")
fi

# ----------------------------------------------------------------------------
# Part 1 — About you
# ----------------------------------------------------------------------------

heading "About You"
YOU_NAME=$(ask "Your name" "$PF_NAME")
YOU_LOC=$(ask "Your location (city, country)" "$PF_LOC")
YOU_LANG=$(ask "Languages you work in" "English")
YOU_ROLE=$(ask "Your role(s)" "Founder")
YOU_GOAL=$(ask "Your #1 goal right now" "Grow the business")

heading "How Claude Should Work With You"
COMM_STYLE=$(ask "Communication style" "Casual and direct, friendly but honest")
if yesno "Do you want Claude to call you out when you're wrong?" "Y"; then
    REAL_TALK="Yes, call me out. Flag blind spots, don't just agree."
else
    REAL_TALK="Keep feedback constructive and diplomatic."
fi
BRAND_VOICE=$(ask "Your brand voice (how you show up publicly)" "Professional but human, no corporate jargon")

# ----------------------------------------------------------------------------
# Part 2 — Business
# ----------------------------------------------------------------------------

heading "Your Business / Project"
BIZ_NAME=$(ask "Business or project name" "$PF_BIZ")
BIZ_TYPE=$(ask "Type (agency, SaaS, freelance, product, consultancy...)" "Freelance / solo")
BIZ_WHAT=$(ask "What you do / the problem you solve (one sentence)" "")
BIZ_MARKET=$(ask "Who you sell to (target customer)" "")
BIZ_EDGE=$(ask "Your main differentiator (why pick you over a competitor)" "")
BIZ_GEO=$(ask "Geographic markets" "$YOU_LOC")
BIZ_LANG=$(ask "Language for this business's communication" "$YOU_LANG")

# ----------------------------------------------------------------------------
# Part 3 — Coaches & employees
# ----------------------------------------------------------------------------

heading "AI Coaches (advisory board)"
say "Pick the strategic lenses you want on call."
COACH_LIST=$(pick_many "Which coaches?" \
    "Grant Cardone" \
    "Alex Hormozi" \
    "Gary Vee" \
    "Russell Brunson" \
    "Dan Kennedy" \
    "Jordan Belfort" \
    "Seth Godin" \
    "Tony Robbins" \
    "Sahil Bloom")

heading "AI Employees (recurring production work)"
EMP_NAMES=""
EMP_ROLES=""
if yesno "Add one or more AI employees now?" "N"; then
    while [ "$(printf "%s" "$EMP_NAMES" | grep -c .)" -lt 5 ]; do
        _n=$(ask "Employee name (blank to finish)" "")
        [ -z "$_n" ] && break
        _r=$(ask "  $_n's role" "Content writer")
        EMP_NAMES="$EMP_NAMES$_n
"
        EMP_ROLES="$EMP_ROLES$_r
"
    done
fi

# ----------------------------------------------------------------------------
# Generate
# ----------------------------------------------------------------------------

heading "Generating"

rm -rf "$SETUP_DIR"
mkdir -p "$COACHES_DIR" "$EMPLOYEES_DIR"
NOW_DATE=$(date +%Y-%m-%d)
NOW_ISO=$(date -u +%Y-%m-%dT%H:%M:%SZ)

# --- config.json --------------------------------------------------------------
{
    printf '{\n'
    printf '  "meta": { "tool": "Super Coach Installer v%s", "generated": "%s" },\n' "$VERSION" "$NOW_ISO"
    printf '  "you": {\n'
    printf '    "name": "%s",\n'       "$(json_escape "$YOU_NAME")"
    printf '    "location": "%s",\n'   "$(json_escape "$YOU_LOC")"
    printf '    "languages": "%s",\n'  "$(json_escape "$YOU_LANG")"
    printf '    "roles": "%s",\n'      "$(json_escape "$YOU_ROLE")"
    printf '    "goal": "%s",\n'       "$(json_escape "$YOU_GOAL")"
    printf '    "comm_style": "%s",\n' "$(json_escape "$COMM_STYLE")"
    printf '    "real_talk": "%s",\n'  "$(json_escape "$REAL_TALK")"
    printf '    "brand_voice": "%s"\n' "$(json_escape "$BRAND_VOICE")"
    printf '  },\n'
    printf '  "business": {\n'
    printf '    "name": "%s",\n'          "$(json_escape "$BIZ_NAME")"
    printf '    "type": "%s",\n'          "$(json_escape "$BIZ_TYPE")"
    printf '    "what": "%s",\n'          "$(json_escape "$BIZ_WHAT")"
    printf '    "target_market": "%s",\n' "$(json_escape "$BIZ_MARKET")"
    printf '    "differentiator": "%s",\n' "$(json_escape "$BIZ_EDGE")"
    printf '    "geo": "%s",\n'           "$(json_escape "$BIZ_GEO")"
    printf '    "language": "%s"\n'       "$(json_escape "$BIZ_LANG")"
    printf '  },\n'
    printf '  "coaches": ['
    _first=1
    printf '%s\n' "$COACH_LIST" | while IFS= read -r c; do
        [ -z "$c" ] && continue
        [ $_first -eq 0 ] && printf ', '
        printf '"%s"' "$(json_escape "$c")"
        _first=0
    done
    printf ']\n'
    printf '}\n'
} > "$SETUP_DIR/config.json"
ok "config.json"

# --- CLAUDE.md --------------------------------------------------------------
cat > "$SETUP_DIR/CLAUDE.md" << EOF
# $YOU_NAME — Claude Code Setup

**Last updated:** $NOW_DATE
**Generated by:** Super Coach Installer v$VERSION

---

## About You

**Name:** $YOU_NAME
**Location:** $YOU_LOC
**Languages:** $YOU_LANG
**Role(s):** $YOU_ROLE
**Primary goal:** $YOU_GOAL

---

## How Claude Should Work With You

**Communication style:** $COMM_STYLE
**Real talk:** $REAL_TALK
**Brand voice:** $BRAND_VOICE

**Always:**
- Ask clarifying questions on vague prompts instead of guessing.
- Before writing code, think through what else it could affect or break.
- Concise by default. Go long only when asked.
- No em dashes. Use commas, periods, or parentheses.

---

## Business Context

**Business:** $BIZ_NAME
**Type:** $BIZ_TYPE
**What it does:** $BIZ_WHAT
**Target market:** $BIZ_MARKET
**Differentiator:** $BIZ_EDGE
**Geographic markets:** $BIZ_GEO
**Communication language:** $BIZ_LANG

---
EOF

# Coaches section in CLAUDE.md
if [ -n "$(printf '%s' "$COACH_LIST" | grep -c .)" ] && [ -n "$COACH_LIST" ]; then
    {
        printf '\n## AI Advisory Board (Coaches)\n\n'
        printf 'Coach files live in `agents/coaches/`. Mention a coach by name or by their\n'
        printf 'topic and Claude reads that file first, then answers in their voice.\n\n'
        printf '%s\n' "$COACH_LIST" | while IFS= read -r c; do
            [ -z "$c" ] && continue
            printf -- '- **%s** — `agents/coaches/%s.md`\n' "$c" "$(slugify "$c")"
        done
        printf '\nFor high-stakes decisions, convene several at once with the `/dream-team` skill.\n\n---\n'
    } >> "$SETUP_DIR/CLAUDE.md"
fi

# Employees section in CLAUDE.md
if [ -n "$EMP_NAMES" ]; then
    {
        printf '\n## AI Employees\n\n'
        _i=1
        paste <(printf '%s' "$EMP_NAMES") <(printf '%s' "$EMP_ROLES") | while IFS="$(printf '\t')" read -r n r; do
            [ -z "$n" ] && continue
            printf -- '- **AI-%03d %s** — %s — `agents/employees/%s.md`\n' "$_i" "$n" "$r" "$(slugify "$n")"
            _i=$((_i + 1))
        done
        printf '\n---\n'
    } >> "$SETUP_DIR/CLAUDE.md"
fi

cat >> "$SETUP_DIR/CLAUDE.md" << EOF

## Quick Reference

- You: $YOU_NAME, $YOU_LOC
- Business: $BIZ_NAME ($BIZ_TYPE)
- Goal: $YOU_GOAL
- Voice: $BRAND_VOICE

*Regenerate anytime with \`bash install.sh\`. Edit this file directly to refine.*
EOF
ok "CLAUDE.md"

# --- Coach files ------------------------------------------------------------

coach_specialty() {
    case "$1" in
        grant-cardone)  echo "Sales, outreach, scale, business development, 10X mindset" ;;
        alex-hormozi)   echo "Offer design, value-based pricing, packaging, capability statements" ;;
        gary-vee)       echo "Content strategy, social/LinkedIn, distribution, repurposing" ;;
        russell-brunson) echo "Funnels, customer journey, lead nurture, Dream 100" ;;
        dan-kennedy)    echo "Direct-response copy, positioning, proposals, premium messaging" ;;
        jordan-belfort) echo "Discovery calls, pitching, objection handling, tonality" ;;
        seth-godin)     echo "Differentiation, positioning, permission, smallest viable audience" ;;
        tony-robbins)   echo "State, energy, consistency, execution under load" ;;
        sahil-bloom)    echo "Five types of wealth, energy management, avoiding burnout" ;;
        *)              echo "Custom coaching lens" ;;
    esac
}

coach_when() {
    case "$1" in
        grant-cardone) cat << 'X'
- No inbound. You need an outreach system, not a one-off push.
- A specific account you want and no way in.
- Sales conversations that stall or don't close.
- Entering a new market and unsure what carries over.
- You suspect you're underpricing the offer.
X
;;
        alex-hormozi) cat << 'X'
- Pricing has been flat and you're not sure what to charge.
- Prospects negotiate hard, which usually means the value isn't clear.
- Packaging feels muddled and clients can't tell the tiers apart.
- A competitor keeps undercutting you.
- You're billing hourly for work that produces outsized outcomes.
X
;;
        gary-vee) cat << 'X'
- "We have nothing to post." (You do. It isn't captured.)
- Engagement is flat and you want the distribution mechanics.
- You need to turn project work into a content pipeline.
- Building awareness in a new market before sales outreach.
- Deciding what content actually moves the needle.
X
;;
        russell-brunson) cat << 'X'
- Long sales cycle and warm leads go cold with no follow-up.
- You want a defined path from stranger to client.
- Choosing which prospects to focus on (Dream 100).
- Launching a new service and need a sequence, not a single email.
- Referrals aren't happening and there's no system for them.
X
;;
        dan-kennedy) cat << 'X'
- A proposal or EOI that reads flat.
- A capability statement that doesn't land.
- A LinkedIn headline or bio that isn't pulling.
- Outreach that feels generic and gets ignored.
- You need the exact words for a high-stakes message.
X
;;
        jordan-belfort) cat << 'X'
- Prepping for a discovery call or pitch.
- A recurring objection you keep losing to ("too expensive", "let me think").
- Follow-up calls that go nowhere.
- Tender or panel interviews.
- You close in the room but not on the phone (or vice versa).
X
;;
        seth-godin) cat << 'X'
- "Should we even run this campaign?"
- You blend into competitors and want a real point of difference.
- Defining the smallest audience you can build a business on.
- A launch that needs a story people will spread.
- Deciding what to say no to.
X
;;
        tony-robbins) cat << 'X'
- Procrastination or avoidance on something important.
- Pre-pitch nerves killing your delivery.
- The solo-operator load is grinding you down.
- You know what to do and aren't doing it consistently.
- Motivation dip mid-project.
X
;;
        sahil-bloom) cat << 'X'
- Running two jobs / businesses and the maths on your time isn't working.
- Follower count or revenue is the only scoreboard and it's hollow.
- Energy, not hours, is the constraint.
- Early-stage grind with no external validation yet.
- Deciding what "enough" looks like.
X
;;
        *) cat << 'X'
- Add the situations where you'd want this lens.
X
;;
    esac
}

coach_phrases() {
    case "$1" in
        grant-cardone)   echo '- "Stop selling services. Start solving problems."|- "Outreach is a system, not an event."|- "Your unique angle is the competitive advantage. Lean in."' ;;
        alex-hormozi)    echo '- "You are paid for results, not activity."|- "If they are negotiating price, the value is not clear."|- "Package around the problem solved, not the deliverable shipped."' ;;
        gary-vee)        echo '- "Consistency beats perfection."|- "You have a case-study factory. You are just not documenting it."|- "The algorithm rewards engagement, not polish."' ;;
        russell-brunson) echo '- "The fortune is in the follow-up."|- "Build your Dream 100, not your cold 100."|- "Nurture the relationships that matter."' ;;
        dan-kennedy)     echo '- "The words you use determine your price."|- "Start with the problem, not the solution."|- "Specificity sells. Generics fail."' ;;
        jordan-belfort)  echo '- "Tonality carries more than the script."|- "Every objection is a request for more certainty."|- "Lower the threshold to the next tiny yes."' ;;
        seth-godin)      echo '- "Who is it for and what is it for?"|- "Better to be remarkable to a few than average to everyone."|- "Marketing is the work, not the ads."' ;;
        tony-robbins)    echo '- "State drives behaviour. Change the state first."|- "Where focus goes, energy flows."|- "Progress equals happiness."' ;;
        sahil-bloom)     echo '- "Time wealth is the real wealth."|- "Protect your peak energy hours like revenue."|- "Show up in the dark, before anyone is watching."' ;;
        *)               echo '- "Add this coach key phrases."' ;;
    esac
}

coach_keywords() {
    case "$1" in
        grant-cardone)   echo "cardone, 10x, outreach, no reach, no inbound, BD, scale, expansion outreach" ;;
        alex-hormozi)    echo "hormozi, offer, pricing, value proposition, package, capability statement, fees" ;;
        gary-vee)        echo "gary vee, content strategy, linkedin, algorithm, repurpose, social media, no content ideas" ;;
        russell-brunson) echo "brunson, funnel, customer journey, lead magnet, nurture, dream 100, launch" ;;
        dan-kennedy)     echo "kennedy, proposal, EOI, capability doc, headline, positioning, outreach message" ;;
        jordan-belfort)  echo "belfort, discovery call, pitch, objection, tonality, follow-up call, tender interview" ;;
        seth-godin)      echo "godin, differentiation, positioning, stand out, ideal client, owned audience" ;;
        tony-robbins)    echo "robbins, state, energy, procrastination, consistency, nerves, burnout" ;;
        sahil-bloom)     echo "bloom, five types of wealth, energy calendar, two jobs, arrival fallacy, burnout" ;;
        *)               echo "$(slugify "$1")" ;;
    esac
}

gen_coach() {
    local name="$1" slug spec
    slug=$(slugify "$name")
    spec=$(coach_specialty "$slug")

    {
        printf '# %s — Coach\n\n' "$name"
        printf '**Specialty:** %s\n\n' "$spec"
        printf '**Applied to:** %s (%s)\n\n---\n\n' "$BIZ_NAME" "$BIZ_TYPE"

        printf '## How %s would frame %s\n\n' "$name" "$BIZ_NAME"
        printf '%s does: %s\n\n' "$BIZ_NAME" "${BIZ_WHAT:-[fill in what the business does]}"
        printf 'Target market: %s\n\n' "${BIZ_MARKET:-[fill in target market]}"
        printf 'Differentiator to build every play around: %s\n\n' "${BIZ_EDGE:-[fill in your differentiator]}"
        printf 'Goal this advice serves: %s\n\n---\n\n' "${YOU_GOAL:-[fill in your goal]}"

        printf '## When to call %s\n\n' "$name"
        coach_when "$slug"
        printf '\n---\n\n'

        printf '## How to run a session\n\n'
        printf '1. Lead with the client problem, not your service list. For %s that sounds like:\n' "$BIZ_NAME"
        printf '   "What is the biggest bottleneck in %s right now?" then connect the answer to %s.\n' "${BIZ_MARKET:-your market}" "${BIZ_EDGE:-your differentiator}"
        printf '2. Pressure-test the current approach against this coach specialty: %s.\n' "$spec"
        printf '3. Leave with one specific action, an owner, and a date. No action = no session.\n\n---\n\n'

        printf '## Key phrases\n\n'
        printf '%s\n' "$(coach_phrases "$slug")" | tr '|' '\n'
        printf '\n---\n\n'

        printf '## Proof points (fill these in with REAL numbers)\n\n'
        printf 'Do not invent metrics. Pull real outcomes from real projects, with client\n'
        printf 'permission before naming anyone publicly.\n\n'
        printf -- '- Result: [what changed] for [client or "a client in %s"]\n' "${BIZ_MARKET:-your market}"
        printf -- '- Result: ...\n\n---\n\n'

        printf '*Trigger keywords: %s*\n' "$(coach_keywords "$slug")"
    } > "$COACHES_DIR/$slug.md"
    ok "coach: $name"
}

if [ -n "$COACH_LIST" ]; then
    printf '%s\n' "$COACH_LIST" | while IFS= read -r c; do
        [ -z "$c" ] && continue
        gen_coach "$c"
    done
fi

# --- Employee files --------------------------------------------------------

gen_employee() {
    local idx="$1" ename="$2" erole="$3" slug
    slug=$(slugify "$ename")
    cat > "$EMPLOYEES_DIR/$slug.md" << EOF
# AI-$(printf '%03d' "$idx") $ename — $erole

**Reports to:** $YOU_NAME
**Business:** $BIZ_NAME

---

## Responsibilities

- [Define the recurring output: what, how often, in what format]
- [Define the reporting cadence: when and to whom]

---

## Context this role must hold

- What the business does: ${BIZ_WHAT:-[fill in]}
- Who we serve: ${BIZ_MARKET:-[fill in]}
- Our differentiator: ${BIZ_EDGE:-[fill in]}
- Brand voice: $BRAND_VOICE
- Communication language: $BIZ_LANG

---

## Boundaries (do NOT)

- Do NOT invent case studies, client names, or performance numbers.
- Do NOT use corporate jargon or generic AI-template phrasing.
- Do NOT publish anything client-identifying without $YOU_NAME confirming permission.
- Do NOT assume project details. Confirm with $YOU_NAME first.

---

## Success metrics

- [How this role is judged: the one number that matters]
- Consistent delivery on the cadence above

---

## Escalation

- Flag to $YOU_NAME when: facts are unconfirmed, a claim needs backing, or scope is unclear.
- Make your own call on: tone, formatting, scheduling within the agreed cadence.
EOF
    ok "employee: AI-$(printf '%03d' "$idx") $ename"
}

if [ -n "$EMP_NAMES" ]; then
    _i=1
    # iterate the two newline lists in lockstep
    _names_file=$(mktemp); _roles_file=$(mktemp)
    printf '%s' "$EMP_NAMES" > "$_names_file"
    printf '%s' "$EMP_ROLES" > "$_roles_file"
    while IFS= read -r _n <&3 && IFS= read -r _r <&4; do
        [ -z "$_n" ] && continue
        gen_employee "$_i" "$_n" "$_r"
        _i=$((_i + 1))
    done 3<"$_names_file" 4<"$_roles_file"
    rm -f "$_names_file" "$_roles_file"
fi

# --- ROUTING-TABLE.md -----------------------------------------------------
{
    printf '# Routing Table — Auto-Triggers\n\n'
    printf 'Mention a name or a keyword below and Claude reads that file first,\n'
    printf 'then responds in that voice with %s context applied.\n\n' "$BIZ_NAME"
    printf '## Coaches\n\n'
    printf '| Trigger keywords | Coach | File |\n'
    printf '|---|---|---|\n'
    if [ -n "$COACH_LIST" ]; then
        printf '%s\n' "$COACH_LIST" | while IFS= read -r c; do
            [ -z "$c" ] && continue
            s=$(slugify "$c")
            printf '| %s | %s | `agents/coaches/%s.md` |\n' "$(coach_keywords "$s")" "$c" "$s"
        done
    fi
    if [ -n "$EMP_NAMES" ]; then
        printf '\n## Employees\n\n'
        printf '| Trigger keywords | Employee | File |\n'
        printf '|---|---|---|\n'
        _names_file=$(mktemp); _roles_file=$(mktemp)
        printf '%s' "$EMP_NAMES" > "$_names_file"
        printf '%s' "$EMP_ROLES" > "$_roles_file"
        while IFS= read -r _n <&3 && IFS= read -r _r <&4; do
            [ -z "$_n" ] && continue
            printf '| %s, %s | %s | `agents/employees/%s.md` |\n' \
                "$(lower "$_n")" "$(lower "$_r")" "$_n" "$(slugify "$_n")"
        done 3<"$_names_file" 4<"$_roles_file"
        rm -f "$_names_file" "$_roles_file"
    fi
    printf '\n## Full board\n\n'
    printf '| When | Use |\n|---|---|\n'
    printf '| High-stakes decision needing several lenses + a synthesised plan | `/dream-team` skill |\n'
    printf '\n---\n\n*Edit this table freely. Add your own keywords per row.*\n'
    printf '\n*Generated %s by Super Coach Installer v%s.*\n' "$NOW_DATE" "$VERSION"
} > "$SETUP_DIR/ROUTING-TABLE.md"
ok "ROUTING-TABLE.md"

# ----------------------------------------------------------------------------
# Summary
# ----------------------------------------------------------------------------

heading "Done"
say "Generated in ${BLUE}$SETUP_DIR${NC}:"
say ""
say "  CLAUDE.md          your config"
say "  config.json        machine-readable backup of your answers"
say "  ROUTING-TABLE.md   keyword triggers"
say "  agents/coaches/    $(printf '%s' "$COACH_LIST" | grep -c .) coach file(s)"
if [ -n "$EMP_NAMES" ]; then
    say "  agents/employees/  $(printf '%s' "$EMP_NAMES" | grep -c .) employee file(s)"
fi
say ""
say "${YELLOW}Next:${NC}"
say "  1. Review super-coach-setup/CLAUDE.md and tighten it."
say "  2. Fill in the 'Proof points' and bracketed [ ] placeholders in the coach files"
say "     with real numbers from real projects. Nothing invented."
say "  3. Deploy: copy CLAUDE.md and agents/ to your project root (or ~/.claude/)."
say ""
