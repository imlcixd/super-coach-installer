# Usage Examples

Real-world examples of how to use your Super Coach setup.

## Example 1: Using the Installer for Your First Setup

```bash
$ bash install.sh

# Prompts you answer:
Name: Alex
Location: Sydney, NSW
Languages: English, Mandarin
Roles: Founder/CEO, Freelancer/Solo
Expertise: Strategic thinking, Sales & business development
Primary Goal: Grow business/revenue/scale
Tools: Notion, HubSpot, Figma

Communication Style: Mix - casual + direct
Real Talk: Yes, call me out if I'm wrong
Focus Areas: Strategic thinking, Practical execution, Growth & scaling
Brand Voice: Professional (credible, polished)
Approach: Iterative, Data-driven, Efficiency-focused

Business Type: Startup/Early-stage
Business Name: TechFlow Solutions
Industry: SaaS / Consulting
Description: Custom software solutions for SME automation
Target Market: Australian SMEs, 50-500 employees
Geographic Markets: Sydney, Melbourne, Brisbane

Coaches: Gary Vee, Alex Hormozi, Grant Cardone, Seth Godin, Tony Robbins
Custom Employees: AI-001 Emma (content writer), AI-002 Marcus (research analyst)

# Output:
Generated in ./super-coach-setup/
├── CLAUDE.md (personalized to YOU)
├── ROUTING-TABLE.md (with your keyword triggers)
├── config.json (backup of all answers)
└── agents/ (coach and employee templates)
```

## Example 2: Triggering Coaches in Chat

**Your ROUTING-TABLE.md was auto-generated with these triggers:**

### When you mention content/social strategy:
> "Emma, how should we approach LinkedIn this quarter?"
> 
> **Auto-trigger:** Gary Vee coach + Emma employee
> **Action:** Reads `agents/coaches/gary-vee.md` and `agents/employees/emma.md`
> **Result:** Content strategy tailored to your business goals

### When you mention pricing/product packaging:
> "How do we price our premium tier?"
>
> **Auto-trigger:** Alex Hormozi coach
> **Action:** Reads `agents/coaches/hormozi.md`
> **Result:** Offer design framework specific to your market

### When you're thinking about growth/expansion:
> "Should we expand to a new market or deepen in existing ones?"
>
> **Auto-trigger:** Grant Cardone coach
> **Action:** Reads `agents/coaches/cardone.md`
> **Result:** Scaling strategy and market expansion approach

### When you're rethinking positioning/differentiation:
> "How do we stand out from competitors?"
>
> **Auto-trigger:** Seth Godin coach
> **Action:** Reads `agents/coaches/godin.md`
> **Result:** Differentiation strategy and brand positioning framework

## Example 3: Customizing Your Coaches

After running the installer, you populate `agents/coaches/` with real coach content:

**agents/coaches/gary-vee.md**
```markdown
# Gary Vee — Content Strategy

## Voice
Direct, honest, focused on the algorithm and distribution over perfection. Bias toward action and volume.

## Applications to Your Business
- Building presence on your core platform (LinkedIn, YouTube, Twitter, etc.)
- Repurposing case studies and wins into bite-sized content
- Creating thought leadership in your industry
- Consistency beats perfection: show up regularly, adapt based on feedback

## Questions to Ask
- "How do I make my industry/expertise interesting?"
- "What content formats work best for my audience?"
- "How do I stand out in a crowded market?"

## Resources
- Gary Vee's YouTube channel and podcast
- His books "Crushing It" and "Jab, Jab, Right Hook"
- His content strategy framework on different platforms

## Don't Ask
- How to make corporate-speak authentic (just don't use it)
- Whether you should follow trends (yes, if they fit your voice)
- For permission to post frequently (you need to)
```

## Example 4: Custom Employee (AI Content Writer)

After running the installer, you create:

**agents/employees/emma.md**
```markdown
# AI-001 Emma — Content Writer

## Responsibilities
- Write 2-3 LinkedIn posts per week
- Repurpose case studies and wins into social content
- Maintain content calendar and themes
- Weekly report every Monday with performance snapshot

## Boundaries
SHOULD:
- Research real company wins/case studies before drafting
- Match company voice and tone (not generic corporate)
- Reference real customer problems and solutions
- Keep content authentic and grounded in real work

SHOULD NOT:
- Use AI-sounding corporate templates
- Make up case studies or fake data
- Post buzzwords without backing them with real examples
- Draft posts without confirming facts and context first

## Success Metrics
- Growing engaged followers in target market
- High engagement rates on posts
- Positive feedback from customers/audience
- Consistent weekly delivery (2-3 posts)
- Content themes align with business strategy
```

## Example 5: Using /dream-team for High-Stakes Decisions

Running `/dream-team [your question]` convenes your full advisory board:

> **Scenario:** Should we launch a premium tier targeting enterprise clients?
>
> **Coaches convened:**
> - Alex Hormozi (how to package and price the offer)
> - Grant Cardone (sales motion and target market penetration)
> - Seth Godin (positioning and differentiation)
> - Tony Robbins (team capacity and execution rhythm)
> - Gary Vee (how to market it and build awareness)
>
> **Output:** 
> - Offer design and pricing strategy (Hormozi)
> - Market entry and sales approach (Cardone)
> - Positioning narrative (Godin)
> - Execution plan and team capacity (Robbins)
> - Go-to-market and content strategy (Gary Vee)
>
> **Result:** Strategic decision + tactical playbook you can execute immediately

## Example 6: Re-Running for a New Project

You're starting a different project with different goals. Re-run the installer:

```bash
$ bash install.sh

Name: Alex
Location: Melbourne, VIC
Roles: Consultant, Content Creator
Primary Goal: Build personal brand/thought leadership
Business Type: Freelance/Solo
Business Name: Strategy Consulting Practice
Industry: Management Consulting / Strategy
Coaches: Seth Godin, Dan Kennedy, Russell Brunson, Tony Robbins
Custom Employees: None (solo operation initially)
Target Markets: Australian mid-market companies

# New super-coach-setup/ directory created with fully customized config
# Previous setup untouched — each project lives independently
```

## Example 7: Quarterly Review & Updates

Your setup is working, but goals have shifted:
- Need a research analyst employee (AI assistant for market research)
- Adding Dan Kennedy to coaching team (for sales positioning)
- Expanding to new geographic market

**Option A: Re-run installer** (cleaner, full reset)
```bash
# Backup old setup
mv super-coach-setup super-coach-setup-q1
bash install.sh
# Answer fresh questions with updated goals
```

**Option B: Edit files directly** (faster, incremental)
```
1. Update CLAUDE.md with new roles/goals
2. Add agents/employees/researcher.md
3. Update ROUTING-TABLE.md with new triggers
4. Commit changes to version control
```

## Example 8: Sharing with a Teammate or Colleague

Your setup is now in GitHub. A teammate or friend can:

```bash
# Clone the installer repo
git clone https://github.com/imlcixd/super-coach-installer.git
cd super-coach-installer

# Run it for their own business/project
bash install.sh

# They'll be asked:
# - Who they are (location, languages, roles, expertise)
# - Their working preferences (communication, real talk, focus)
# - Their business context (if they have one)
# - Which coaches they want (optional)
# - Which employees they want (optional)

# Output: Their own personalized CLAUDE.md + agents/
# Each setup is fully independent
```

---

## Pro Tips

1. **Version your setups** — Each project/business gets its own directory or repo branch
2. **Iterate coaches** — Start with templates, flesh them out over time with real resources
3. **Document employees** — Be specific about boundaries and responsibilities
4. **Review quarterly** — Does your routing table still match your actual workflow?
5. **Share with your team** — If you have collaborators, they can use the same setup

## Questions?

Refer back to:
- `README.md` — Full installation and next steps
- `ROUTING-TABLE.md` — Your specific coach/employee triggers
- `agents/coaches/EXAMPLE-COACH.md` — Coach template structure
- `agents/employees/EMPLOYEE-TEMPLATE.md` — Employee template structure

Run `bash install.sh` again anytime you want a fresh setup.
