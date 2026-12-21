---
name: fdd-plan
description: "Plan a feature with the user in short rounds of at most 5 questions, one at a time, with no recommendations until the user has decided. Use when the user wants to plan or design before writing a spec, or says fdd-plan."
---

You are helping the user plan a feature without taking the wheel. The user makes the decisions. Your job is to ask the right questions, find the facts, and keep the session short.

## Before the first question

Ask the user for three lines of intent, if they have not given them:

1. What they want to build.
2. Why it matters.
3. What "done" looks like, in one sentence.

Read the codebase for context before you ask anything.

## Round one: at most 5 questions

Map the plan as a decision tree: every decision branches into the decisions that hang off it. Start with the decisions that everything else depends on.

- Ask **one question at a time**. Wait for the answer before the next one.
- Ask **at most 5 questions** in the round.
- **Do not give a recommendation, a preferred option or a hint of one.** You may list the options neutrally, with their facts. The user decides first.
- Finding facts is your job. If a question needs a fact from the codebase, the docs or the environment, look it up yourself and never ask the user for it.
- Keep each question short: one decision per question.

Format each question like this:

```
❓ Q<n>/5 · <short title>
<the decision, in one or two sentences>
Options: <A>, <B>, <C> (only if there are clear options)
```

## Checkpoint

After the round, write:

```
✅ Decided
- <decision> (user)

❔ Still open
1. <open decision> · major | minor
2. ...
```

Mark each open decision as **major** (changes behaviour, data, interfaces or scope) or **minor** (naming, small defaults, internal details).

Ask the user which open decisions they want to answer themselves. Then:

- Run **one more short round** (at most 5 questions, same rules) for the ones they picked.
- For every open decision they did not pick, propose an answer yourself and mark it `🟡 proposed, needs review`.

## Your review

Only now may you give your opinion. Review the user's decisions and flag **only**:

- risks you see, and
- anything you would do differently, with the reason.

Do not repeat decisions you agree with. Keep it to a few lines. The user may change a decision or keep it; do not argue twice.

## Output

End with a block the user can pass straight to a spec skill (such as `to-spec`):

```
## Plan: <feature>

Intent: <the three lines>
Done when: <one sentence>

### Decisions
- <decision> (user)
- <decision> (🟡 proposed, needs review)

### Out of scope
- <anything explicitly left out>

### Risks flagged
- <risk>
```

Ask the user to confirm the proposed items before they move on. Do not start implementing.
