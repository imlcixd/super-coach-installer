# Usage Examples

Real-world examples of how to use your Super Coach setup.

## Example 1: Using the Installer for Your First Setup

```bash
$ bash install.sh

# Questions you answer:
Your name: Alex
Your location: Sydney, Australia
Languages you work in: English, Mandarin
Your role(s): Founder/CEO
Your #1 goal right now: Grow revenue and land enterprise clients
Communication style: Mix, casual and direct
Call you out when you're wrong? y
Brand voice: Professional and credible, plain-spoken

Business name: TechFlow Solutions
Type: SaaS / consulting
What you do: We help Australian SMEs automate manual operations
Who you sell to: Australian SMEs, 50-500 staff
Your differentiator: We embed with your team instead of handing over a spec
Geographic markets: Sydney, Melbourne, Brisbane
Language: English

Coaches: 3,2,1,7,8   (Gary Vee, Hormozi, Cardone, Godin, Robbins)
Employees: Emma (content writer), Marcus (research analyst)

# Output:
Generated in ./super-coach-setup/
├── CLAUDE.md
├── ROUTING-TABLE.md
├── config.json
└── agents/
    ├── coaches/   (one file per coach, framed around TechFlow)
    └── employees/ (one file per employee)
```

See `SAMPLE-OUTPUT.md` for the full generated files from this exact run.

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
$ cd ~/projects/strategy-practice
$ bash install.sh

Your name: Alex
Your location: Melbourne, Australia
Your role(s): Consultant
Your #1 goal: Build a thought-leadership brand
Business name: Strategy Consulting Practice
Type: Freelance / solo
What you do: Positioning and go-to-market advice for mid-market firms
Who you sell to: Australian mid-market companies, 200-2000 staff
Coaches: 7,5,4,8   (Godin, Kennedy, Brunson, Robbins)
Add employees? n

# super-coach-setup/ is created fresh in THIS directory.
# The setup in your other project directory is untouched.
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
# - Who they are (name, location, languages, role, goal)
# - Working preferences (communication style, real talk, brand voice)
# - Their business (what it does, who it serves, differentiator, markets)
# - Which coaches they want
# - Any AI employees they want

# Output: their own CLAUDE.md + agents/, driven entirely by their answers
```

---

## Pro Tips

1. **Version your setups** — deploy the generated files into each project and commit them there
2. **Fill the blanks** — the coach files ship with `[bracketed]` gaps and a Proof points section; put real numbers in
3. **Document employees** — be specific about the recurring output and the one metric that matters
4. **Review quarterly** — does your routing table still match how you actually talk?
5. **Re-run per business** — one run, one business; don't try to cram several into one setup

## Questions?

Refer back to:
- `README.md` — installation and next steps
- `SAMPLE-OUTPUT.md` — a full set of generated files
- `CLAUDE-BUILDING-GUIDE.md` — how to write a strong CLAUDE.md

Run `bash install.sh` again anytime you want a fresh setup.
