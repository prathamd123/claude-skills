# claude-skills

Shared Claude skills for daily team work.

| Skill | What it does |
|-------|--------------|
| [ask-first](skills/ask-first/SKILL.md) | Claude asks every question it needs, in one round, before it writes anything. |

## Install (Claude Code)

This repo is private, so you need access to it and a working GitHub login (`gh auth login`). Then run, once per device:

```bash
claude plugin marketplace add prathamd123/claude-skills
claude plugin install ask-first@pratham-skills
```

Start a new session afterwards.

## Use

```
/ask-first:ask-first write the launch email for our new pricing
```

Or say it in your own words: "ask me questions first", "before you write anything, ask me what you need". Claude can also pick it up by itself when a large task is missing its goal, audience or scope.

Answer like `1a, 2b, 3: next Friday`, or say `go` to accept the recommendations.

## Update

```bash
claude plugin marketplace update pratham-skills
claude plugin update ask-first@pratham-skills
```

## Claude web and desktop chat

Zip the `skills/ask-first` folder and upload it in Claude's skill settings.
