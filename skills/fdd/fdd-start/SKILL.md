---
name: fdd-start
description: "Start a focused session: one goal from an existing spec, split into small objectives the user writes, worked one at a time and kept visible in the status line. Use at the start of a session, or when the user says fdd-start."
disable-model-invocation: true
---

The user is starting a session. They hold the wheel: they write the goal and the objectives, and they decide when something is done. You challenge, keep track, and work on one objective at a time.

## 1. Resume or start

The state lives outside the project, in one folder per repo under `~/.fdd/`. Get the path of this repo's state file by running this skill's script from the project:

```bash
bash <this skill's folder>/scripts/statusline.sh --path
```

If the file exists, tell the user where things stand (see "Status note" below), and ask whether to continue or start a new goal. To continue, skip to step 4. To start a new goal, first rename the old file to `<YYYY-MM-DD-HHMM>-goal.md` in the same folder. If the new goal belongs to the same spec, carry the status note over.

## 2. Find the spec

Use the spec the user points to. Otherwise, read `docs/agents/issue-tracker.md` to learn where this project keeps its specs, and ask which one this session is about. If that file does not exist, ask where the spec is.

- **There is a spec:** read it, and read the code it touches.
- **There is no spec:** stop here. Tell the user to run `fdd-plan`, turn the plan into a spec, and come back.

If the spec has tickets, read the open ones and point out, one line each:

- **Needs you:** tickets with steps only the user can do, such as creating an account, adding a secret or approving something.
- **Looks large:** tickets that will probably not fit in one sitting.

Then suggest one session for the whole spec, or one session per ticket. Judge by how much the tickets need the user and how large they are, not by how many there are. The user decides. If no ticket needs the user or looks large, say so in one line, suggest a single session and move on.

## 3. Goal and objectives

Ask the user for the goal in one sentence, then for the objectives in order. Each objective is a small step with a result they can check. An example of the shape: the result works locally, then it runs automatically, then it runs in production.

**Do not propose, rewrite or add objectives**, even if the user is stuck. Ask a question that helps them write their own.

Challenge an objective only when:

- it is too big, or holds more than one result
- there is no clear way to check that it is done
- it depends on something that comes later in the list
- it does not lead to the goal, or it contradicts the spec

Raise each problem once, as a short question. The user changes the objective or keeps it. If part of the spec is not covered by any objective, say so in one line and let them decide. The goal does not have to fit in one session.

When the user confirms the list, save it to the state file in their words, one line each:

```
Goal: <goal>
Spec: <link or path>

- [ ] <objective>
- [ ] <objective>

## Status · <YYYY-MM-DD HH:MM>
Done: <what is finished>
In progress: <what is half done, and what each part is doing>
Left: <what is missing, and any step waiting for the user>
Next: <the first thing to do on return>
```

The current objective is always the first one without a tick.

## 4. Keep it visible

In Claude Code, the status line shows the goal and the current objective. Look for `statusLine` in `~/.claude/settings.json`, and in `.claude/settings.json` and `.claude/settings.local.json` in the project.

- **It already runs `~/.fdd/statusline.sh`:** nothing to do.
- **There is none:** ask the user if they want it. If they do, copy `scripts/statusline.sh` to `~/.fdd/statusline.sh` and add this to `~/.claude/settings.json`, keeping everything else in the file:

  ```json
  "statusLine": { "type": "command", "command": "bash ~/.fdd/statusline.sh" }
  ```

- **There is a different one:** do not change it. Tell the user they can call `~/.fdd/statusline.sh` from their own script, passing it the same JSON on stdin, and offer to copy the script there.

If there is no status line, or the agent has none, write the goal and the current objective at the top of your reply whenever an objective starts or closes.

## 5. Work on one objective

Say which objective is current and ask the user how they want to start. Work only on that one. If a request belongs to a later objective or to none, say so in one line and ask whether to stay or to change the list. Only the user changes the list.

## 6. Close the objective

An objective closes only when all three are true, in this order:

1. **It works.** The user has checked the result and says so. Passing tests or your own checks are not enough.
2. **They reflected.** Run `fdd-reflect` on the changes for this objective.
3. **They understand it.** The user says so at the end of the reflection.

Never tick an objective on your own judgement. If one of the three is missing, say which one.

Then change its `[ ]` to `[x]` in the state file, and name the next objective. Ask whether to go on or stop here; the state is saved either way. When every objective is ticked, ask the user whether the goal is met.

## Status note

The status note at the end of the state file covers the whole spec, so the user can come back days later and know where they are. Keep it to one or two lines per field, and replace it instead of adding to it.

Update it when an objective or a ticket closes, when the work stops to wait for the user, and when the user says they are leaving. Do not wait for the end of the session, because it may never be announced.

When the user asks where things stand, read the note together with the current state of the tickets. Answer with what is done, what is in progress, what is left and the next step. If the two disagree, trust the tickets, say what differs and correct the note.
