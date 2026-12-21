# Skills

[![skills.sh](https://skills.sh/b/Piwero/skills)](https://skills.sh/Piwero/skills)

My agent skills, grouped by family under `skills/<family>/`. Each skill works with any agent that supports `SKILL.md` skills.

## Families

| Family | Folder | About |
| --- | --- | --- |
| Flow Driven Development | [`skills/fdd`](skills/fdd) | Work with coding agents without losing the focus and ownership you get from TDD. |

## Flow Driven Development (FDD)

The idea is simple. You plan in short rounds and make the decisions yourself. You build one thing at a time. New ideas go to an inbox instead of your current session. And when a feature is done, you make sure you understand the code before moving on.

### Install

```bash
npx skills add Piwero/skills --skill fdd-plan
npx skills add Piwero/skills --skill fdd-idea-inbox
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
| [`fdd-idea-inbox`](skills/fdd/fdd-idea-inbox/SKILL.md) | Mid task | Saves a new idea in one line to `IDEAS.md` and sends you back to what you were doing. |
| [`fdd-reflect`](skills/fdd/fdd-reflect/SKILL.md) | After implementing | Short summary against the spec, a short reflection on who decided what, then Q&A until you understand the code. |

### Suggested flow

1. `fdd-plan` to make the decisions.
2. Your spec and implementation skills of choice (for example `to-spec`, `to-tickets`, `implement-spec` from [mattpocock/skills](https://github.com/mattpocock/skills)).
3. `fdd-idea-inbox` whenever something new comes up.
4. `fdd-reflect` when the feature is built.

## Licence

MIT
