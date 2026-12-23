# claude-skills

Shared Claude skills for daily team work.

| Skill | What it does |
|-------|--------------|
| [ask-first](skills/ask-first/SKILL.md) | Claude asks every question it needs, in one round, before it writes anything. |
| [pr-review](skills/pr-review/SKILL.md) | Reviews a GitHub PR against the repo's CLAUDE.md rules and posts the verdict. Uses the `caveman` and `ponytail` plugins. |
| [address-pr-comments](skills/address-pr-comments/SKILL.md) | Fetches PR review comments, sorts blocking from nits, fixes them and leaves the changes unstaged. |
| [dev-ip](skills/dev-ip/SKILL.md) | Writes this Mac's LAN IP into the mobile app's local dev config. macOS only. |

## Install (Claude Code)

Run once per device:

```bash
claude plugin marketplace add prathamd123/claude-skills
claude plugin install ask-first@pratham-skills
```

The `ask-first` plugin contains every skill above. Start a new session afterwards.

## Use

```
/ask-first:ask-first write the launch email for our new pricing
/ask-first:pr-review 123
/ask-first:address-pr-comments 123
/ask-first:dev-ip
```

Or say it in your own words: "ask me questions first", "before you write anything, ask me what you need". Claude can also pick it up by itself when a large task is missing its goal, audience or scope.

Answer like `1a, 2b, 3: next Friday`, or say `go` to accept the recommendations.

## Update

```bash
claude plugin marketplace update pratham-skills
claude plugin update ask-first@pratham-skills
```

## Claude web and desktop chat

Zip a skill's folder, such as `skills/ask-first`, and upload it in Claude's skill settings.
