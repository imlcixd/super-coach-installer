# Super Coach Installer

A framework-anchored AI coaching board plus three skills, installed into a Claude
Code project and tuned to one business.

Built on the model from EdwardAI's [外國教練團 pack](https://gist.github.com/edwardaitechhk-lang/df7132d2884fbe97e1bcc3eb2292e2d6):
a routing table in `CLAUDE.md`, a forced read of the agent file, then an answer
in that coach's framework and voice, anchored to your project's context.

## What it installs

Into `./agents/` in the current project:

- **10 coach files** (`agents/coaches/*.md`) — each with real signature frameworks
  (10X Rule, Value Equation, Hook-Story-Offer, Straight Line, Purple Cow, RPM,
  Five Types of Wealth, ...), a decision pattern, catchphrases, trigger keywords,
  a reporting format, and an **應用層** section the installer fills with *this*
  business's context.
- **`agents/coaches/intel/<slug>/resources.md`** — a scaffold per coach for
  material you collect over time; coaches prefer it when present.
- **`AGENT-TEMPLATE.md`, `BUILD-YOUR-AGENTS.md`, `CLAUDE-ROUTING.md`** — how the
  system works and how to grow your team.

Into `~/.claude/skills/`:

- **`/dream-team`** — 5 strategic archetypes + 3-4 coaches + your context → one plan
- **`/create-agent`** — build a new AI employee, wired into the routing table
- **`/setup-my-company`** — scaffold a fresh company project

Into `./CLAUDE.md`:

- the 🔴 強制攔截 forced-read rule
- a routing table with one row per installed coach

Existing files are never overwritten (use `--force` to replace).

## Usage

Run it from the business's project folder, by full path:

```bash
cd ~/projects/my-business
bash ~/path/to/super-coach-installer/install.sh
```

**No `CLAUDE.md` yet** → it asks a few questions (name, business, what it does,
who it sells to, differentiator, markets, language) and writes a full `CLAUDE.md`.

**`CLAUDE.md` exists** → augment mode: it asks only the business-context questions
that feed the 應用層 sections, adds the coaches/skills, and appends the routing
rule + table without touching your existing sections.

Then pick coaches (Enter = all 10), and restart Claude Code so everything loads.

### Flags

| Flag | Effect |
|---|---|
| `--coaches=cardone,hormozi,godin` | skip the picker |
| `--yes` | non-interactive, accept defaults (all coaches) |
| `--force` | overwrite existing coach / skill files |

## Coaches

| Slug | Coach | Lens |
|---|---|---|
| `cardone` | Grant Cardone | visibility, outreach volume, follow-up |
| `hormozi` | Alex Hormozi | offer design, value-based pricing |
| `gary-vee` | Gary Vee | content, attention, distribution |
| `brunson` | Russell Brunson | funnel, customer journey, Dream 100 |
| `kennedy` | Dan Kennedy | direct-response copy, positioning |
| `belfort` | Jordan Belfort | discovery calls, tonality, objections |
| `godin` | Seth Godin | differentiation, smallest viable audience |
| `tony-robbins` | Tony Robbins | state, execution, consistency |
| `sahil-bloom` | Sahil Bloom | five types of wealth, energy, sustainability |
| `jony-ive` | Jony Ive | design craft, simplicity, saying no |

Slugs match the routing table and `/dream-team`'s cast.

## How a session works

```
你講嘢
  └─ 關鍵字 match CLAUDE.md 路由表
       └─ 🔴 Read agents/coaches/<slug>.md   (+ intel/<slug>/resources.md if any)
            └─ 該教練嘅 framework + voice + 匯報格式
                 └─ anchored to CLAUDE.md 嘅生意 context
```

One business per project folder. Run the installer again in the next one.

## Growing the team

- `/create-agent [role]` — new employee, deduped against existing agents, routed.
- Ask Claude to research and write a new coach file in the same shape.
- `/dream-team [question]` — the whole board on a real decision.

## Files in this repo

```
install.sh
assets/
  coaches/*.md            the 10 generic framework-anchored profiles
  templates/*.md          AGENT-TEMPLATE, BUILD-YOUR-AGENTS, CLAUDE-ROUTING
skills/*.SKILL.md          the 3 skills (source of truth)
```

## Credits

Model and coach roster from EdwardAI's [外國教練團 12 Agent 學員安裝包](https://gist.github.com/edwardaitechhk-lang/df7132d2884fbe97e1bcc3eb2292e2d6).
