#!/bin/bash

# Super Coach Installer v2.0
# Personalized AI coaching system for anyone, any business
# GitHub: github.com/imlcixd/super-coach-installer

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# ============================================================================
# LOGO & HELPERS
# ============================================================================

show_logo() {
    clear
    cat << "EOF"
╔════════════════════════════════════════════════════════╗
║                                                        ║
║        🧠 SUPER COACH INSTALLER v2.0 🚀              ║
║                                                        ║
║   Create your personalized AI coaching system         ║
║   Tailored to YOU + your business/project             ║
║                                                        ║
╚════════════════════════════════════════════════════════╝
EOF
    echo ""
}

section_header() {
    echo -e "\n${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${CYAN}▶ $1${NC}"
    echo -e "${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}\n"
}

progress_step() {
    echo -e "${BLUE}[$1]${NC} $2\n"
}

single_select() {
    local prompt=$1
    shift
    local options=("$@")

    echo "$prompt"
    echo ""
    for i in "${!options[@]}"; do
        echo "  $((i+1))) ${options[$i]}"
    done
    echo ""
    echo "Enter a number:"
    read -r input

    input=$(echo "$input" | xargs)
    if [[ $input =~ ^[0-9]+$ ]] && [ "$input" -ge 1 ] && [ "$input" -le ${#options[@]} ]; then
        echo "${options[$((input-1))]}"
    fi
}

multi_select() {
    local prompt=$1
    shift
    local options=("$@")

    echo "$prompt"
    echo ""
    for i in "${!options[@]}"; do
        echo "  $((i+1))) ${options[$i]}"
    done
    echo ""
    echo "Enter numbers separated by commas (e.g. 1,3,5), or leave blank to skip:"
    read -r input

    if [[ -z "$input" ]]; then
        return
    fi

    local selected=()
    IFS=',' read -ra input_array <<< "$input"

    for num in "${input_array[@]}"; do
        num=$(echo "$num" | xargs)
        if [[ $num =~ ^[0-9]+$ ]] && [ "$num" -ge 1 ] && [ "$num" -le ${#options[@]} ]; then
            selected+=("${options[$((num-1))]}")
        fi
    done

    printf '%s\n' "${selected[@]}"
}

# ============================================================================
# PART 1: PERSONAL PROFILE
# ============================================================================

run_personal_questions() {
    progress_step "PART 1/3" "About You (5 min)"

    # Q1: Name
    echo "What's your name?"
    read -r YOUR_NAME
    echo -e "${GREEN}✓ $YOUR_NAME${NC}\n"

    # Q2: Location
    section_header "Where Are You?"
    YOUR_LOCATION=$(single_select "Select your primary location:" \
        "Sydney, NSW" \
        "Melbourne, VIC" \
        "Canberra, ACT" \
        "Brisbane, QLD" \
        "Perth, WA" \
        "Adelaide, SA" \
        "Other Australian city" \
        "International")
    if [[ "$YOUR_LOCATION" == "Other"* ]]; then
        echo "Enter your location:"
        read -r YOUR_LOCATION
    fi
    echo -e "${GREEN}✓ $YOUR_LOCATION${NC}\n"

    # Q3: Languages
    section_header "What Languages Do You Speak?"
    mapfile -t YOUR_LANGUAGES < <(multi_select "Select all that apply:" \
        "English" \
        "Cantonese (粵語)" \
        "Mandarin Chinese" \
        "Spanish" \
        "French" \
        "German" \
        "Japanese" \
        "Other")
    if [ ${#YOUR_LANGUAGES[@]} -eq 0 ]; then
        YOUR_LANGUAGES=("English")
    fi
    echo -e "${GREEN}✓ Selected languages${NC}\n"

    # Q4: Current Role(s)
    section_header "What Do You Do? (Select All That Apply)"
    mapfile -t YOUR_ROLES < <(multi_select "Your roles/jobs:" \
        "Founder/CEO" \
        "Brand Manager" \
        "Marketing Manager" \
        "Freelancer/Solo" \
        "Designer (UI/UX/Graphic)" \
        "Developer/Engineer" \
        "Product Manager" \
        "Sales/Business Development" \
        "Content Creator" \
        "Consultant" \
        "Executive/C-Suite" \
        "Student" \
        "Other")
    if [ ${#YOUR_ROLES[@]} -eq 0 ]; then
        echo "Enter your role(s):"
        read -r YOUR_ROLES
    fi
    echo -e "${GREEN}✓ Roles saved${NC}\n"

    # Q5: Core Expertise
    section_header "What Are You Really Good At?"
    mapfile -t YOUR_EXPERTISE < <(multi_select "Your core expertise areas:" \
        "Strategic thinking & planning" \
        "Sales & business development" \
        "Marketing & audience building" \
        "Design (visual, UX, UI)" \
        "Writing & copywriting" \
        "Technical (coding, engineering)" \
        "Leadership & team management" \
        "Financial/business operations" \
        "Customer service/support" \
        "Creative problem-solving" \
        "Research & analysis" \
        "Other")
    if [ ${#YOUR_EXPERTISE[@]} -eq 0 ]; then
        echo "Enter your expertise:"
        read -r YOUR_EXPERTISE
    fi
    echo -e "${GREEN}✓ Expertise saved${NC}\n"

    # Q6: Primary Goal
    section_header "What's Your Primary Goal Right Now?"
    YOUR_PRIMARY_GOAL=$(single_select "Pick your main goal:" \
        "Grow business/revenue/scale" \
        "Build personal brand/thought leadership" \
        "Execute efficiently/streamline workflow" \
        "Make better strategic decisions" \
        "Launch a new product/service/project" \
        "Improve team/people management" \
        "Personal development/learning" \
        "Solve a specific problem" \
        "Other")
    if [[ "$YOUR_PRIMARY_GOAL" == "Other" ]]; then
        echo "What's your primary goal?"
        read -r YOUR_PRIMARY_GOAL
    fi
    echo -e "${GREEN}✓ Goal: $YOUR_PRIMARY_GOAL${NC}\n"

    # Q7: Tools You Know
    section_header "What Tools Are You Familiar With?"
    mapfile -t YOUR_TOOLS < <(multi_select "Tools you actively use:" \
        "Adobe Creative Suite" \
        "Figma" \
        "Notion" \
        "HubSpot" \
        "Slack" \
        "GitHub/Git" \
        "Zapier/automation" \
        "Salesforce/CRM" \
        "Google Suite/Sheets" \
        "Canva" \
        "WordPress/web platforms" \
        "Project management tools" \
        "Analytics tools" \
        "None yet / learning" \
        "Other")
    if [ ${#YOUR_TOOLS[@]} -eq 0 ]; then
        YOUR_TOOLS=("None yet")
    fi
    echo -e "${GREEN}✓ Tools saved${NC}\n"
}

# ============================================================================
# PART 2: WORKING PREFERENCES
# ============================================================================

run_working_preferences() {
    progress_step "PART 1/3 (continued)" "How Claude Should Work With You"

    # Q8: Communication Style
    section_header "How Should Claude Communicate?"
    YOUR_COMM_STYLE=$(single_select "Pick your communication style:" \
        "Casual & conversational (like a mate)" \
        "Direct & blunt (no sugar-coating)" \
        "Structured & detailed (frameworks, steps)" \
        "Mix: casual + direct (friendly but honest)" \
        "Mix: casual + structured (chill but organized)" \
        "Professional & polished" \
        "Other")
    if [[ "$YOUR_COMM_STYLE" == "Other" ]]; then
        echo "Describe your preferred style:"
        read -r YOUR_COMM_STYLE
    fi
    echo -e "${GREEN}✓ $YOUR_COMM_STYLE${NC}\n"

    # Q9: Real Talk
    section_header "Do You Want Real Talk?"
    YOUR_REAL_TALK=$(single_select "Your real talk preference:" \
        "Yes, call me out if I'm wrong" \
        "Yes, but frame it constructively" \
        "Mostly yes, be diplomatic" \
        "Only if I ask for it" \
        "No, keep it positive" \
        "Other")
    if [[ "$YOUR_REAL_TALK" == "Other" ]]; then
        echo "Describe your preference:"
        read -r YOUR_REAL_TALK
    fi
    echo -e "${GREEN}✓ $YOUR_REAL_TALK${NC}\n"

    # Q10: Focus Areas
    section_header "What Should Claude Focus On?"
    mapfile -t YOUR_FOCUS_AREAS < <(multi_select "Your top focus areas:" \
        "Strategic thinking & business strategy" \
        "Practical execution & getting things done" \
        "Creative problem-solving" \
        "Market positioning & competitive advantage" \
        "Team/people/leadership dynamics" \
        "Technical solutions & coding" \
        "Design & aesthetics" \
        "Growth & scaling" \
        "Content & messaging" \
        "Building systems & processes" \
        "Financial/business analysis" \
        "Sales & persuasion" \
        "Personal development & clarity" \
        "Other")
    if [ ${#YOUR_FOCUS_AREAS[@]} -eq 0 ]; then
        YOUR_FOCUS_AREAS=("Strategic thinking & business strategy" "Practical execution & getting things done")
    fi
    echo -e "${GREEN}✓ Focus areas saved${NC}\n"

    # Q11: What NOT to Do
    section_header "What Should Claude Avoid?"
    mapfile -t YOUR_DONT_DO < <(multi_select "Pick what annoys you:" \
        "Emojis in professional communication" \
        "Corporate jargon & buzzwords" \
        "Generic templates (sounds AI-ish)" \
        "Hedging language (I think maybe, I'd be happy to)" \
        "Assumptions without asking" \
        "Over-explanation & unnecessary details" \
        "Over-polished, formal tone" \
        "Hand-holding or cheerleading" \
        "Not considering side effects" \
        "Other")
    if [ ${#YOUR_DONT_DO[@]} -eq 0 ]; then
        YOUR_DONT_DO=("Corporate jargon & buzzwords" "Generic templates (sounds AI-ish)")
    fi
    echo -e "${GREEN}✓ Preferences saved${NC}\n"

    # Q12: Top Priorities
    section_header "What Do You Really Need?"
    mapfile -t YOUR_PRIORITIES < <(multi_select "Pick your top 3:" \
        "Concise answers (short & sweet)" \
        "Detailed answers (when I ask)" \
        "Problem-solving (help me think)" \
        "Roadmaps & planning (step-by-step)" \
        "Writing & content creation" \
        "Design feedback & visual direction" \
        "Code & technical help" \
        "Market research & analysis" \
        "Business/financial advice" \
        "Coaching & mentorship" \
        "Other")
    if [ ${#YOUR_PRIORITIES[@]} -eq 0 ]; then
        YOUR_PRIORITIES=("Concise answers (short & sweet)" "Problem-solving (help me think)" "Practical roadmaps & planning")
    fi
    echo -e "${GREEN}✓ Priorities saved${NC}\n"

    # Q13: Brand Voice
    section_header "What's Your Brand Voice?"
    YOUR_BRAND_VOICE=$(single_select "How do you show up?" \
        "Aussie/local (casual, colloquial, authentic)" \
        "Professional (credible, polished, business)" \
        "Bold & direct (straightforward, no fluff)" \
        "Warm & approachable (friendly, relatable)" \
        "Intellectual (thoughtful, nuanced, sophisticated)" \
        "Mix (context-dependent)" \
        "Other")
    if [[ "$YOUR_BRAND_VOICE" == "Other" ]]; then
        echo "Describe your voice:"
        read -r YOUR_BRAND_VOICE
    fi
    echo -e "${GREEN}✓ $YOUR_BRAND_VOICE${NC}\n"

    # Q14: Approach/Philosophy
    section_header "How Do You Approach Work?"
    mapfile -t YOUR_APPROACH < <(multi_select "Pick what describes you:" \
        "Iterative (build, test, refine)" \
        "Systematic (process-driven, frameworks)" \
        "Opportunistic (capitalize on what works)" \
        "Data-driven (metrics matter)" \
        "Intuition-led (gut feel + experience)" \
        "Customer-focused (listening first)" \
        "Innovation-first (new > proven)" \
        "Relationship-based (trust is key)" \
        "Efficiency-focused (speed over perfection)" \
        "Other")
    if [ ${#YOUR_APPROACH[@]} -eq 0 ]; then
        YOUR_APPROACH=("Iterative (build, test, refine)" "Efficiency-focused (speed over perfection)")
    fi
    echo -e "${GREEN}✓ Approach saved${NC}\n"

    # Q15: One Word
    echo "Complete this: 'I am...'"
    read -r YOUR_ONE_WORD
    echo -e "${GREEN}✓ You are $YOUR_ONE_WORD${NC}\n"
}

# ============================================================================
# PART 3: BUSINESS/PROJECT CONTEXT
# ============================================================================

run_business_questions() {
    progress_step "PART 2/3" "Your Business/Project (5 min)"

    # Q16: Do they have a business/project?
    section_header "Are You Working On a Business or Project?"
    HAS_BUSINESS=$(single_select "Do you have a business/project to set up?" \
        "Yes, I want to set up a business context" \
        "No, skip this for now")

    if [[ "$HAS_BUSINESS" == "No"* ]]; then
        SKIP_BUSINESS=true
        echo -e "${GREEN}✓ Skipping business setup${NC}\n"
        return
    fi

    SKIP_BUSINESS=false

    # Q17: Business Name
    echo "What's the name of your business/project?"
    read -r BUSINESS_NAME
    echo -e "${GREEN}✓ $BUSINESS_NAME${NC}\n"

    # Q18: Business Type
    section_header "Business Type"
    BUSINESS_TYPE=$(single_select "What type of business?" \
        "Startup/Early-stage" \
        "Freelance/Solo" \
        "Agency (services for others)" \
        "SaaS/Digital product" \
        "E-commerce/Product business" \
        "Consulting" \
        "Non-profit/Community" \
        "Education/Training" \
        "Enterprise/Established" \
        "Project/Side hustle" \
        "Other")
    if [[ "$BUSINESS_TYPE" == "Other" ]]; then
        echo "Enter business type:"
        read -r BUSINESS_TYPE
    fi
    echo -e "${GREEN}✓ $BUSINESS_TYPE${NC}\n"

    # Q19: Industry/Focus
    echo "What's your industry or main focus? (e.g., tech, design, construction, healthcare, marketing, etc.)"
    read -r BUSINESS_INDUSTRY
    echo -e "${GREEN}✓ $BUSINESS_INDUSTRY${NC}\n"

    # Q20: Business Description
    echo "Describe what you do/what problem you solve (1-2 sentences):"
    read -r BUSINESS_DESC
    echo -e "${GREEN}✓ Saved${NC}\n"

    # Q21: Target Market
    echo "Who's your target customer/market? (e.g., SMEs, enterprises, students, etc.)"
    read -r TARGET_MARKET
    echo -e "${GREEN}✓ Saved${NC}\n"

    # Q22: Language for Business
    section_header "Language Preference for Business Communication"
    BUSINESS_LANGUAGE=$(single_select "Select language:" \
        "English" \
        "Cantonese (粵語)" \
        "Mandarin Chinese" \
        "Mixed (English + Cantonese)" \
        "Other")
    if [[ "$BUSINESS_LANGUAGE" == "Other" ]]; then
        echo "Enter language:"
        read -r BUSINESS_LANGUAGE
    fi
    echo -e "${GREEN}✓ $BUSINESS_LANGUAGE${NC}\n"

    # Q23: Geographic Markets
    echo "What geographic markets are you targeting? (e.g., Sydney, Australia-wide, Global)"
    read -r TARGET_MARKETS
    echo -e "${GREEN}✓ Saved${NC}\n"
}

# ============================================================================
# PART 4: OPTIONAL COACHES & EMPLOYEES
# ============================================================================

run_coaches_employees() {
    progress_step "PART 3/3" "Optional: AI Coaches & Employees"

    # Q24: Want Coaches?
    section_header "AI Coaches (Optional)"
    WANT_COACHES=$(single_select "Do you want AI coaches?" \
        "Yes, I want strategic coaches" \
        "No, skip coaches for now")

    if [[ "$WANT_COACHES" == "Yes"* ]]; then
        mapfile -t SELECTED_COACHES < <(multi_select "Which coaches interest you?" \
            "Grant Cardone - Sales, scale, 10X mindset" \
            "Alex Hormozi - Offer design, pricing, value prop" \
            "Gary Vee - Content, social, algorithm" \
            "Russell Brunson - Funnels, conversion, customer journey" \
            "Dan Kennedy - Copy, positioning, direct response" \
            "Jordan Belfort - Closing, objection handling, sales" \
            "Seth Godin - Differentiation, brand, positioning" \
            "Tony Robbins - State, energy, execution, consistency" \
            "Sahil Bloom - 5 types of wealth, energy, frameworks" \
            "Custom coaches (I'll define my own)")
        echo -e "${GREEN}✓ Coaches selected${NC}\n"
    else
        echo -e "${GREEN}✓ Skipping coaches${NC}\n"
    fi

    # Q25: Want Employees?
    section_header "AI Employees (Optional)"
    WANT_EMPLOYEES=$(single_select "Do you want custom AI employees?" \
        "Yes, I want to create AI employees" \
        "No, skip employees for now")

    if [[ "$WANT_EMPLOYEES" == "Yes"* ]]; then
        echo "What roles do you want AI employees for?"
        echo "Examples: content writer, researcher, designer, customer support, sales assistant, analyst, etc."
        echo ""
        echo "Enter roles separated by commas (or leave blank to skip):"
        read -r CUSTOM_EMPLOYEES
        if [[ -n "$CUSTOM_EMPLOYEES" ]]; then
            echo -e "${GREEN}✓ Employee roles saved${NC}\n"
        fi
    else
        echo -e "${GREEN}✓ Skipping employees${NC}\n"
    fi
}

# ============================================================================
# GENERATE FILES
# ============================================================================

generate_setup() {
    section_header "Generating Your Setup"

    SETUP_DIR="./super-coach-setup"
    mkdir -p "$SETUP_DIR"

    # Save config
    cat > "$SETUP_DIR/config.json" << EOF
{
  "personal": {
    "name": "$YOUR_NAME",
    "location": "$YOUR_LOCATION",
    "languages": "$(IFS=,; echo "${YOUR_LANGUAGES[*]}")",
    "roles": "$(IFS=,; echo "${YOUR_ROLES[*]}")",
    "expertise": "$(IFS=,; echo "${YOUR_EXPERTISE[*]}")",
    "primary_goal": "$YOUR_PRIMARY_GOAL",
    "tools": "$(IFS=,; echo "${YOUR_TOOLS[*]}")",
    "communication_style": "$YOUR_COMM_STYLE",
    "real_talk": "$YOUR_REAL_TALK",
    "focus_areas": "$(IFS=,; echo "${YOUR_FOCUS_AREAS[*]}")",
    "avoid": "$(IFS=,; echo "${YOUR_DONT_DO[*]}")",
    "priorities": "$(IFS=,; echo "${YOUR_PRIORITIES[*]}")",
    "brand_voice": "$YOUR_BRAND_VOICE",
    "approach": "$(IFS=,; echo "${YOUR_APPROACH[*]}")",
    "one_word": "$YOUR_ONE_WORD"
  },
  "business": {
    "has_business": $([[ "$SKIP_BUSINESS" == "true" ]] && echo "false" || echo "true"),
    "name": "$BUSINESS_NAME",
    "type": "$BUSINESS_TYPE",
    "industry": "$BUSINESS_INDUSTRY",
    "description": "$BUSINESS_DESC",
    "target_market": "$TARGET_MARKET",
    "language": "$BUSINESS_LANGUAGE",
    "geographic_markets": "$TARGET_MARKETS"
  },
  "coaching": {
    "has_coaches": $([[ -n "${SELECTED_COACHES[@]}" ]] && echo "true" || echo "false"),
    "coaches": "$(IFS=,; echo "${SELECTED_COACHES[*]}")",
    "has_employees": $([[ -n "$CUSTOM_EMPLOYEES" ]] && echo "true" || echo "false"),
    "employees": "$CUSTOM_EMPLOYEES"
  },
  "metadata": {
    "created_at": "$(date -u +%Y-%m-%dT%H:%M:%SZ)",
    "setup_version": "2.0"
  }
}
EOF

    echo -e "${GREEN}✓ Configuration saved${NC}\n"

    # Generate CLAUDE.md
    generate_claude_md

    # Generate agent structure (only if they selected coaches/employees)
    if [[ -n "${SELECTED_COACHES[@]}" ]] || [[ -n "$CUSTOM_EMPLOYEES" ]]; then
        generate_agents
        generate_routing
    fi
}

generate_claude_md() {
    echo -e "${GREEN}▶ Generating CLAUDE.md${NC}"

    local languages_list=$(IFS=', '; echo "${YOUR_LANGUAGES[*]}")
    local roles_list=$(IFS=', '; echo "${YOUR_ROLES[*]}")
    local expertise_list=$(IFS=', '; echo "${YOUR_EXPERTISE[*]}")
    local tools_list=$(IFS=', '; echo "${YOUR_TOOLS[*]}")
    local focus_list=$(IFS=', '; echo "${YOUR_FOCUS_AREAS[*]}")
    local dont_list=$(IFS=', '; echo "${YOUR_DONT_DO[*]}")
    local priority_list=$(IFS=', '; echo "${YOUR_PRIORITIES[*]}")
    local approach_list=$(IFS=', '; echo "${YOUR_APPROACH[*]}")

    cat > "$SETUP_DIR/CLAUDE.md" << EOF
# $YOUR_NAME — Claude Code Setup

**Last updated:** $(date +%Y-%m-%d)

---

## About You

**Name:** $YOUR_NAME
**Location:** $YOUR_LOCATION
**Languages:** $languages_list
**Current Role(s):** $roles_list
**Core Expertise:** $expertise_list

---

## Your Goals & Tools

**Primary Goal:** $YOUR_PRIMARY_GOAL
**Tools You Use:** $tools_list

---

## How Claude Should Work With You

**Communication Style:** $YOUR_COMM_STYLE
**Real Talk:** $YOUR_REAL_TALK
**What I Should Focus On:** $focus_list

---

## What NOT to Do

**Avoid:** $dont_list

---

## What You Really Need

**Top Priorities:** $priority_list

---

## Your Brand Voice & Approach

**Voice:** $YOUR_BRAND_VOICE
**Approach:** $approach_list
**In One Word:** You are **$YOUR_ONE_WORD**

---

## Business/Project Context

EOF

    if [[ "$SKIP_BUSINESS" != "true" ]]; then
        cat >> "$SETUP_DIR/CLAUDE.md" << EOF
**Business Name:** $BUSINESS_NAME
**Type:** $BUSINESS_TYPE
**Industry:** $BUSINESS_INDUSTRY
**Description:** $BUSINESS_DESC
**Target Market:** $TARGET_MARKET
**Language:** $BUSINESS_LANGUAGE
**Geographic Markets:** $TARGET_MARKETS

---

EOF
    else
        cat >> "$SETUP_DIR/CLAUDE.md" << EOF
(No business context set up yet — you can add this anytime)

---

EOF
    fi

    if [[ -n "${SELECTED_COACHES[@]}" ]]; then
        cat >> "$SETUP_DIR/CLAUDE.md" << EOF
## AI Advisory Board (Coaches)

Your selected coaches:
$(printf '%s\n' "${SELECTED_COACHES[@]}")

Each coach file lives in \`agents/coaches/\` with voice, perspective, and applications.

---

EOF
    fi

    if [[ -n "$CUSTOM_EMPLOYEES" ]]; then
        cat >> "$SETUP_DIR/CLAUDE.md" << EOF
## AI Employees

**Custom roles:**
$CUSTOM_EMPLOYEES

Each employee file specifies responsibilities, boundaries, and reporting.
Lives in \`agents/employees/\`

---

EOF
    fi

    cat >> "$SETUP_DIR/CLAUDE.md" << EOF
## Quick Reference

✓ Name: $YOUR_NAME
✓ Location: $YOUR_LOCATION  
✓ Primary Goal: $YOUR_PRIMARY_GOAL
✓ Communication: $YOUR_COMM_STYLE
✓ Real Talk: $YOUR_REAL_TALK

EOF

    if [[ "$SKIP_BUSINESS" != "true" ]]; then
        cat >> "$SETUP_DIR/CLAUDE.md" << EOF
✓ Business: $BUSINESS_NAME
✓ Type: $BUSINESS_TYPE

EOF
    fi

    cat >> "$SETUP_DIR/CLAUDE.md" << EOF

*Generated by Super Coach Installer v2.0*
*https://github.com/imlcixd/super-coach-installer*
EOF

    echo -e "${GREEN}✓ CLAUDE.md created${NC}"
}

generate_agents() {
    echo -e "${GREEN}▶ Creating agent structure${NC}"

    mkdir -p "$SETUP_DIR/agents/coaches"
    mkdir -p "$SETUP_DIR/agents/employees"

    cat > "$SETUP_DIR/agents/coaches/EXAMPLE-COACH.md" << 'EOF'
# Coach Name — [Specialty]

## Voice & Approach
[How this coach thinks and communicates]

## Applications to Your Business
- [Application 1]
- [Application 2]
- [Application 3]

## Questions to Ask This Coach
- "How do I..."
- "Should I..."
- "What's the play on..."

## Resources
[Books, interviews, websites, podcasts]

---

*Customize this for each coach you select.*
EOF

    cat > "$SETUP_DIR/agents/employees/EXAMPLE-EMPLOYEE.md" << 'EOF'
# AI-001 [Employee Name] — [Role]

## Responsibilities
- [Task 1]
- [Task 2]
- [Reporting: when, how, what]

## Boundaries
- What you SHOULD do
- What you SHOULD NOT do

## Success Metrics
- How we measure success

## Escalation
- When to flag issues
- When to make your own call

---

*Customize this for each employee you create.*
EOF

    echo -e "${GREEN}✓ Agent structure created${NC}"
}

generate_routing() {
    echo -e "${GREEN}▶ Creating routing table${NC}"

    cat > "$SETUP_DIR/ROUTING-TABLE.md" << 'EOF'
# Routing Table — Auto-Triggers

When you mention certain keywords, Claude auto-triggers the matching coach/employee.

| When you mention... | Coach/Employee | Action |
|---|---|---|
EOF

    for coach in "${SELECTED_COACHES[@]}"; do
        coach_name=$(echo "$coach" | cut -d' ' -f1)
        echo "| ${coach_name,,}, ... | $coach | Read \`agents/coaches/${coach_name,,}.md\` |" >> "$SETUP_DIR/ROUTING-TABLE.md"
    done

    cat >> "$SETUP_DIR/ROUTING-TABLE.md" << 'EOF'

---

**How it works:**
1. Mention a coach name or topic
2. Claude reads that agent file
3. Applies their perspective to your question

Edit this table to customize triggers for YOUR keywords.
EOF

    echo -e "${GREEN}✓ Routing table created${NC}"
}

# ============================================================================
# SUMMARY
# ============================================================================

show_summary() {
    section_header "Setup Complete!"

    echo -e "${GREEN}Your personalized super-coach setup is ready!${NC}\n"

    echo "📁 Files created in: super-coach-setup/"
    echo ""
    echo "Files:"
    echo "  ✓ CLAUDE.md — Your personalized configuration"
    echo "  ✓ config.json — Backup of all your answers"

    if [[ -n "${SELECTED_COACHES[@]}" ]] || [[ -n "$CUSTOM_EMPLOYEES" ]]; then
        echo "  ✓ ROUTING-TABLE.md — Auto-trigger keywords"
        echo "  ✓ agents/ — Coach & employee templates"
    fi

    echo ""
    echo "Next steps:"
    echo "  1. Review super-coach-setup/CLAUDE.md"
    echo "  2. Copy CLAUDE.md to your project root or ~/.claude/CLAUDE.md"

    if [[ -n "${SELECTED_COACHES[@]}" ]] || [[ -n "$CUSTOM_EMPLOYEES" ]]; then
        echo "  3. Populate agents/ with coach and employee details"
        echo "  4. Update ROUTING-TABLE.md with your keywords"
    fi

    echo ""
    echo -e "${YELLOW}Ready to start? Review your CLAUDE.md!${NC}\n"
}

# ============================================================================
# MAIN
# ============================================================================

main() {
    show_logo
    run_personal_questions
    run_working_preferences
    run_business_questions
    run_coaches_employees
    generate_setup
    show_summary
}

main "$@"
