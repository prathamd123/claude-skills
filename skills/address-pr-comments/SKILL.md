---
name: address-pr-comments
description: >-
  Fetch GitHub PR review comments, classify blocking vs nit, apply fixes across
  sibling repos (app + sport services), keep changes unstaged until user asks to
  commit. Use when user says address PR comments, fix review feedback, reply to
  reviewers, or keep review fixes unstaged.
disable-model-invocation: true
---

# Address PR review comments

## When

User asks to address / fix / reply to PR review comments on one or more PRs.

## Rules

1. **Fetch first.** Use `gh` for reviews, review comments, and issue comments on every listed PR. Do not guess from memory.
2. **Classify.** Blocking → must fix. Should-fix → fix unless user scopes down. Nit → fix if cheap, else reply plan.
3. **Sibling repos.** Same feature across cricket / badminton / pickleball / app → apply the same behavioral fix everywhere unless sport-specific.
4. **Unstaged default.** Leave working tree dirty until user explicitly asks to commit or push. Never `git add` / commit / push for review fixes unless asked.
5. **Tests ship with the fix.** Repo CLAUDE.md rule 1: new/changed units need tests in the same change. User asking to address review comments that demand tests counts as explicit test permission.
6. **No PR replies unless asked.** Code + local fixes only; do not post review replies or resolve threads unless user says so.
7. **Caveman if attached.** Chat terse; code/comments/PR bodies stay normal prose.

## Workflow

```
Task Progress:
- [ ] List PRs / repos from user
- [ ] Fetch reviews + inline comments per PR
- [ ] Group by theme (tests, perf, correctness, nits)
- [ ] Fix blocking → should-fix → cheap nits
- [ ] Run targeted tests; show results
- [ ] Leave unstaged; summarize what landed vs deferred
```

## Fetch template

```bash
gh api "repos/$OWNER/$REPO/pulls/$N/reviews" --jq '.[] | {user:.user.login,state,body}'
gh api "repos/$OWNER/$REPO/pulls/$N/comments" --jq '.[] | {user:.user.login,path,line,body,html_url}'
gh api "repos/$OWNER/$REPO/issues/$N/comments" --jq '.[] | {user:.user.login,body}'
```

## Output to user

- Per PR: what fixed, what deferred, files touched
- Confirm: **unstaged** (or committed only if user asked)
- `Confidence: N/10` if repo CLAUDE.md requires it
