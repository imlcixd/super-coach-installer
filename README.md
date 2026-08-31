# Super Coach Installer

Build your personalized AI coaching system in 10 minutes.

An interactive setup tool that generates a customized Claude Code configuration tailored to **you** (personal preferences, communication style, goals) and your **business** (name, type, coaches, markets).

## What It Does

Runs a two-part questionnaire, then generates:
- **CLAUDE.md** — your personalized Claude Code configuration (personal + business context)
- **config.json** — backup of all your answers (searchable, editable)
- **ROUTING-TABLE.md** — automatic coach/employee triggers
- **Agent templates** — ready-to-customize coach and employee files

## Quick Start

```bash
bash install.sh
```

Follow the prompts:

**Part 1: About You (5 min)**
1. Your name, location, languages
2. Current roles and expertise
3. Primary goal and tools
4. Communication style and real talk preference
5. Focus areas and priorities
6. Brand voice and approach

**Part 2: Your Business (5 min)**
1. Language preference for this business
2. Business type and name
3. Business description
4. Choose which coaches to include
5. Add custom AI employees (optional)
6. Specify target markets

Done. All files appear in `./super-coach-setup/`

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

### Agent Templates
- `agents/coaches/` — Coach files (one per coach)
- `agents/employees/` — Custom AI employee files
- Example templates showing structure and voice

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
- **Custom** — Add your own coaches

## For Your Business

Each generated file is customized for:
- Your business name, type, and description
- Your target markets (Sydney, Melbourne, Australia-wide, etc.)
- Your language (English or Cantonese 粵語)
- Your specific coaches and employees

## Next Steps After Installation

1. **Review the setup**
   ```bash
   cat super-coach-setup/CLAUDE.md
   cat super-coach-setup/ROUTING-TABLE.md
   ```

2. **Customize coaches**
   - Open `agents/coaches/EXAMPLE-COACH.md`
   - Create one file per coach with their voice, applications, and resources
   - Use this as your template

3. **Add custom employees** (if selected)
   - Edit `agents/employees/EMPLOYEE-TEMPLATE.md`
   - Create one file per employee (content writer, researcher, designer, etc.)
   - Specify their responsibilities and boundaries

4. **Deploy**
   - Copy `CLAUDE.md` to your project or `~/.claude/CLAUDE.md` for global use
   - Move `agents/` directory to your project root
   - Update `ROUTING-TABLE.md` with your specific auto-triggers

5. **Push to GitHub**
   ```bash
   cd super-coach-setup
   git init
   git add .
   git commit -m "Initial super-coach setup"
   git remote add origin https://github.com/YOUR-USERNAME/YOUR-REPO.git
   git push -u origin main
   ```

## File Structure

```
super-coach-setup/
├── CLAUDE.md              # Your Claude Code config
├── ROUTING-TABLE.md       # Auto-trigger keywords
├── config.json            # Backup of your answers
└── agents/
    ├── coaches/
    │   ├── EXAMPLE-COACH.md
    │   └── intel/         # Resources directory
    └── employees/
        └── EMPLOYEE-TEMPLATE.md
```

## For Multiple Projects

Run `install.sh` multiple times for different projects. Each will generate its own `super-coach-setup/` directory.

Pro tip: Keep one setup per business or project, version it in git, and iterate.

## Language Support

- **English** — Full English CLAUDE.md and defaults
- **Cantonese (粵語)** — Includes Cantonese context, romanized for clarity

The installer itself is in English, but your generated config will match your language preference.

## Customization

After installation, edit files directly:
- **CLAUDE.md** — Update working preferences, goals, add sections
- **ROUTING-TABLE.md** — Add new triggers, refine keywords
- **agents/** — Write out full coach files, employee specs

Changes persist across installs (the script doesn't overwrite existing files by default).

## Troubleshooting

**"Permission denied" error**
```bash
chmod +x install.sh
bash install.sh
```

**Already ran it, want to re-run?**
The script creates `super-coach-setup/` — delete it or rename it, then run again.

**Want to skip certain questions?**
Edit the generated `config.json` directly, then rebuild files as needed.

## Philosophy

This tool embodies:
- **Customization** — Not one-size-fits-all; tailored to your business and language
- **Iteration** — Run it multiple times, refine over time
- **Simplicity** — Bash script, no dependencies beyond git
- **Reusability** — Use this setup across all your future projects

## Credits

Inspired by [EdwardAI's Foreign Coaches Package](https://gist.github.com/edwardaitechhk-lang/df7132d2884fbe97e1bcc3eb2292e2d6).

Built for your business. Customized every time you run it.

---

**Questions or feedback?** Open an issue at [github.com/imlcixd/super-coach-installer](https://github.com/imlcixd/super-coach-installer)

**Ready to go?** Run `bash install.sh` and follow the prompts.
