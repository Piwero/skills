---
name: fdd-reflect
description: "After a feature is implemented, give a very short summary of what was built against the spec and a short reflection, then answer the user's questions about the code until they understand it. Use after implementing a spec, or when the user says reflect or fdd-reflect."
---

A feature has just been implemented, probably with a lot of help from an agent. The goal of this skill is that the user owns the result: they know what was built, which decisions were theirs, and they understand the code.

## 1. Summary (very short)

Read the spec (from the conversation, the issue or the file the user points to) and the changes (the diff, commits or branch).

Write at most 5 bullets: what was built, mapped to the spec. Say clearly if anything in the spec was not built or was built differently.

## 2. Reflection (short)

Answer these three, in a few lines each:

- **Who decided what.** Which decisions came from the user, and which the agent made on its own during implementation.
- **Code to understand.** The parts the user is least likely to understand fully: point to files and functions (`path:line`), and say why each one matters.
- **Next time.** One or two things to do differently in the next session: in planning, in the spec or in implementation.

Be honest and specific. No praise, no padding.

## 3. Q&A

Tell the user: `Ask me anything about the code. We are done when you understand it.`

Then answer their questions:

- Answer briefly and point to the code (`path:line`). Show short snippets only when they help.
- Explain the why, not only the what.
- When a question touches a part flagged in "Code to understand", you may ask the user to explain it back in one sentence, and correct them gently.
- Do not change code in this step unless the user asks. If they find a problem, note it as a follow-up.

The session ends when the user says they understand. Finish with one line they can keep as a note: `Built: <feature>. Open: <follow-ups, or none>.`
