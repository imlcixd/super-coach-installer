# Super Coach Installer

Build a personalised AI coaching setup for Claude Code in a few minutes.

One script. Answer a short questionnaire about **you** (communication style, goals,
voice) and your **business** (what it does, who it serves, your differentiator), and
it generates a Claude Code config tailored to that business. Run it again for the
next business. Nothing about anyone is baked into the script.

## What It Does

Asks a handful of questions, then generates:
- **CLAUDE.md** — your Claude Code configuration (personal + business context)
- **config.json** — machine-readable backup of your answers
- **ROUTING-TABLE.md** — keyword triggers that route to the right coach/employee
- **agents/coaches/** — one file per coach you picked, pre-framed around your business
- **agents/employees/** — one file per AI employee you defined

## Quick Start

```bash
bash install.sh
```

If a `CLAUDE.md` already exists in the current directory, the installer reads it
for sensible defaults (name, location, business name). Otherwise it just asks.

Requires bash (3.2+, so stock macOS works) and standard Unix tools. No other dependencies.

## The Questions

**About you:** name, location, languages, role, your #1 goal, communication style,
whether you want to be called out, brand voice.

**Your business:** name, type, what it does, target market, differentiator,
geographic markets, communication language.

**Coaches & employees:** pick from 9 coaches, optionally define AI employees
(name + role) for recurring production work.

Everything lands in `./super-coach-setup/`. Re-running overwrites that directory,
so copy anything you've hand-edited out first (or deploy it to your project).

## What You Get

### CLAUDE.md
Your Claude Code configuration file with:
- Business context (name, type, markets)
- Language preferences
- AI advisor board (coaches)
- AI employees list
- Working preferences and approach

Place this at your project root or in `~/.claude/CLAUDE.md` for global use.

### Routing Table
Auto-triggers that fire when you mention keywords:
- "Gary Vee" or "content strategy" → calls Gary Vee coach
- "Hormozi" or "pricing" → calls Alex Hormozi coach
- Scales to all your coaches and employees

### Agent Files
- `agents/coaches/` — one file per coach you picked, already framed around your
  business (what it does, target market, differentiator, goal), with that coach's
  "when to call me" list, key phrases, and an empty **Proof points** section for
  you to fill with real numbers
- `agents/employees/` — one file per AI employee you defined, with responsibilities,
  boundaries, success metrics, and escalation rules

## Coaches Available

- **Grant Cardone** — Sales, scale, 10X mindset
- **Alex Hormozi** — Offer design, pricing, value prop
- **Gary Vee** — Content strategy, social media, algorithm
- **Russell Brunson** — Funnels, conversion, customer journeys
- **Dan Kennedy** — Copy, direct response, positioning
- **Jordan Belfort** — Closing, objection handling, tonality
- **Seth Godin** — Differentiation, positioning, brand
- **Tony Robbins** — State, energy, execution, consistency
- **Sahil Bloom** — 5 types of wealth, energy, frameworks

Pick any subset. Press Enter to include all nine.

## For Your Business

Every generated file is filled in from your answers:
- Your business name, type, and what it does
- Your target market and differentiator
- Your geographic markets and communication language
- Only the coaches and employees you chose

No example data, no placeholder company, no invented case studies. Where a real
metric belongs, the file leaves a labelled blank for you to fill.

## Next Steps After Installation

1. **Review the setup**
   ```bash
   cat super-coach-setup/CLAUDE.md
   cat super-coach-setup/ROUTING-TABLE.md
   ```

2. **Fill in the blanks**
   - Each `agents/coaches/*.md` has a **Proof points** section and `[bracketed]`
     placeholders. Fill them with real outcomes from real projects.
   - Each `agents/employees/*.md` has `[bracketed]` responsibilities and metrics.

3. **Deploy**
   - Copy `CLAUDE.md` to your project root or `~/.claude/CLAUDE.md` for global use
   - Move the `agents/` directory to your project root
   - Tweak `ROUTING-TABLE.md` keywords to match how you actually talk

4. **Version it** — commit the deployed setup with your project so it evolves alongside it.

## File Structure

```
super-coach-setup/
├── CLAUDE.md              # Your Claude Code config
├── ROUTING-TABLE.md       # Keyword triggers
├── config.json            # Backup of your answers
└── agents/
    ├── coaches/           # one <coach>.md per coach you picked
    └── employees/         # one <name>.md per employee you defined
```

## For Multiple Businesses

Run `install.sh` in each project directory. Each run produces its own
`super-coach-setup/`. Keep one deployed setup per business, versioned in git.

## Re-running

Re-running **overwrites** `super-coach-setup/`. If you've hand-edited files there,
deploy them to your project (or copy them out) first. The intended workflow is:
generate once, deploy to your project, then edit the deployed copy directly.

## Troubleshooting

**"Permission denied"**
```bash
chmod +x install.sh
bash install.sh
```

**Prompts not showing when piping answers** — prompts go to stderr by design so
answer-capture stays clean; run it interactively to see them.

## Philosophy

- **Customisation** — tailored to one business per run, from your answers
- **Honesty** — no fabricated metrics or client names in generated files
- **Simplicity** — one bash script, works on stock macOS bash
- **Reusability** — run it for every business you start

## Credits

Inspired by [EdwardAI's Foreign Coaches Package](https://gist.github.com/edwardaitechhk-lang/df7132d2884fbe97e1bcc3eb2292e2d6).

Built for your business. Customized every time you run it.

---

**Questions or feedback?** Open an issue at [github.com/imlcixd/super-coach-installer](https://github.com/imlcixd/super-coach-installer)

**Ready to go?** Run `bash install.sh` and follow the prompts.
