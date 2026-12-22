# Skills

[![skills.sh](https://skills.sh/b/Piwero/skills)](https://skills.sh/Piwero/skills)

My agent skills, grouped by family under `skills/<family>/`. Each skill works with any agent that supports `SKILL.md` skills.

## Families

| Family | Folder | About |
| --- | --- | --- |
| Flow Driven Development | [`skills/fdd`](skills/fdd) | Work with coding agents without losing the focus and ownership you get from TDD. |

## Flow Driven Development (FDD)

The idea is simple. You plan in short rounds and make the decisions yourself. You set one goal, split it into small objectives and build one at a time. And when a feature is done, you make sure you understand the code before moving on.

### Install

```bash
npx skills add Piwero/skills --skill fdd-plan
npx skills add Piwero/skills --skill fdd-start
npx skills add Piwero/skills --skill fdd-reflect
```

Or install every skill in this repo:

```bash
npx skills add Piwero/skills
```

### Skills

| Skill | When | What it does |
| --- | --- | --- |
| [`fdd-plan`](skills/fdd/fdd-plan/SKILL.md) | Before a spec | Plans a feature in rounds of at most 5 questions, one at a time. No recommendations until you decide. Ends with a plan ready for a spec skill such as `to-spec`. |
| [`fdd-start`](skills/fdd/fdd-start/SKILL.md) | Start of a session | You write one goal and its objectives, and work on them one at a time. The current one stays visible in the status line, and closes only when it works and you understand it. |
| [`fdd-reflect`](skills/fdd/fdd-reflect/SKILL.md) | After implementing, or before closing an objective | Short summary against the spec, a short reflection on who decided what, then Q&A until you understand the code. |

### Suggested flow

1. `fdd-plan` to make the decisions.
2. Your spec skills of choice (for example `to-spec` and `to-tickets` from [mattpocock/skills](https://github.com/mattpocock/skills)).
3. `fdd-start` at the start of each session, to pick one goal from the spec and work through its objectives, with your implementation skill of choice (for example `implement-spec`).
4. `fdd-reflect` before you close each objective.

## Licence

MIT
