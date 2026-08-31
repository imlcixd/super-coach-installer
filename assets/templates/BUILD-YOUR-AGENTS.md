# BUILD-YOUR-AGENTS

How this coaching system works, and how to grow your team.

---

## The model

**Routing + forced context load.**

1. You mention a keyword or a coach/employee name.
2. Claude matches it against the routing table in `CLAUDE.md`.
3. Claude **reads the whole agent file first** (this is the 🔴 強制攔截 rule).
4. Claude answers in that agent's voice, framework, and reporting format,
   anchored to *this project's* `CLAUDE.md` (your business context).

The agent file's rules override Claude's defaults for that reply.

---

## Two kinds of agent

| | Coach (advisor) | Employee |
|---|---|---|
| Purpose | A lens on a decision | Recurring production work |
| Lives in | `agents/coaches/` | `agents/` (top level) |
| You invoke | when you want that perspective | when you want the work done |
| Example | "Hormozi, check this pricing" | "Nick, draft this week's posts" |
| Shape | rich: frameworks + application layer | `AGENT-TEMPLATE.md` |

---

## The coaches (installed)

`cardone` · `hormozi` · `gary-vee` · `brunson` · `kennedy` · `belfort` · `godin` · `tony-robbins` · `sahil-bloom` · `jony-ive`

Each has a generic methodology section (framework-anchored) plus an **應用層**
section the installer filled in with *this* business's context. Edit the 應用層
freely as you learn what actually lands.

### Making a coach sharper over time

Drop material into `agents/coaches/intel/<slug>/resources.md`:
- real quotes, frameworks, or examples you've collected
- what worked / didn't work when you applied their advice here
- specifics about your market that this lens should know

Coaches are told to check `intel/` and prefer it when present.

---

## Growing your team

### Add an employee
```
/create-agent [name or description]
```
Claude asks what the role does, checks it doesn't overlap an existing agent,
writes the file to `AGENT-TEMPLATE.md` shape, and wires the routing table.

### Add a coach not in the pack
Ask Claude directly: *"Research <person>'s methodology and write a coach file
for agents/coaches/ in the same shape as hormozi.md."*

### Convene the board
```
/dream-team [high-stakes question]
```
5 strategic archetypes (played by real masters) + 3–4 coaches + your real
context → one synthesised action plan. Use for decisions, not execution.

---

## Rules that keep it working

1. **Read before acting.** Keyword fires → Read the full agent file → then work.
2. **One business per project folder.** Run the installer again in the next one.
3. **Update the routing table** whenever you add an agent.
4. **Never fabricate.** No invented case studies, client names, or metrics —
   in coach output, employee output, or anywhere.
5. **Restart Claude Code** after adding skills or agents so they load.
