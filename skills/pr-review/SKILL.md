---
name: pr-review
description: Review a GitHub PR against the repo's CLAUDE.md rules and post the verdict. Sorts findings into blocking and nits, then approves with nits or requests changes; on the user's own PR it posts a comment review headed "treat as approved" or "treat as changes requested". Use when the user says /pr-review, or asks to review a PR and approve it or request changes on GitHub.
argument-hint: "[PR number or URL]"
---

# PR review and verdict

Running this skill is the user's OK to post one review on the named PR. It never merges, pushes or edits code.

## 1. Set up

- Invoke `caveman:caveman` and `ponytail:ponytail` if they are not already active. They shape chat replies only; write the GitHub review in normal English.
- PR: the argument, else the current branch's PR (`gh pr view`). If there is none, ask.
- Read: `gh pr view <PR> --json number,url,author,state,isDraft,headRefOid,body,files` and `gh api user --jq .login`. **Self PR** = author is that login.
- If the PR is closed or merged, stop and say so.
- Read existing reviews and inline comments. Do not repeat a point someone already made.

## 2. Review

- Invoke `code-review` with `<PR URL> --include-nits`. Never pass `--comment` or `--fix`: this skill posts the review.
- Wait for the final findings list before posting. `code-review` may ask for a second look after its first list, and that can change the verdict.
- Read the repo's CLAUDE.md, any CLAUDE.md in a parent folder of a changed file, and the docs they import with `@`.
- Check the PR against those rules, including its description: tests, screenshots, paired PRs, reuse, types.
- If a checkout of the PR head exists, run the tests for the changed files only. Do not switch the user's branch; use a temporary worktree if one is needed, and remove it afterwards.
- Confirm every finding in the code before using it. Drop what you cannot support.

## 3. Sort

**Blocking**, any of:
- a bug, regression, security problem or data loss that this PR adds or makes worse
- a break of a rule CLAUDE.md calls mandatory or a merge blocker (for example no tests, or a UI change with no screenshots). Quote the rule.
- CI failing because of this PR

**Nit:** everything else, including style, naming, small test gaps and problems that were there before the PR. If CLAUDE.md says reviewers must not block on something, it is a nit.

## 4. Post one review

| PR | Blocking? | `event` | Heading |
|---|---|---|---|
| Someone else's | no | `APPROVE` | `## Review: approved` (add `, with N optional nits` if any) |
| Someone else's | yes | `REQUEST_CHANGES` | `## Review: changes requested` |
| Self | no | `COMMENT` | `## Review: treat as approved` (add `, with N optional nits` if any) |
| Self | yes | `COMMENT` | `## Review: treat as changes requested` |

GitHub rejects `APPROVE` and `REQUEST_CHANGES` from the PR's author, so a self-review is a comment. Say in the body that it does not count as an approval for branch protection.

Body, in this order: heading, **Blocking** (or "none"), **Nits (optional)**, **CLAUDE.md checks**, **What I ran** (with results and what was not checked), `Confidence: N/10`.

Put each finding inline when its line is in the diff, starting with `**Blocking:**` or `**Nit:**` and ending with the fix. List the others in the body as `file:line`.

Before posting, read `headRefOid` again. If it changed, review the new commits first. Write the payload to a JSON file in the scratchpad, then post it once:

```bash
gh api repos/<owner>/<repo>/pulls/<number>/reviews --input review.json
```

```json
{
  "commit_id": "<headRefOid>",
  "event": "COMMENT",
  "body": "...",
  "comments": [{ "path": "src/a.ts", "line": 10, "side": "RIGHT", "body": "**Nit:** ..." }]
}
```

A 422 usually means an inline line is outside the diff: move that finding to the body and retry. If the result is unclear, list the PR's reviews before retrying, so it is never posted twice.

If a later finding changes the verdict after posting, correct the same review (`gh api -X PUT repos/<owner>/<repo>/pulls/<number>/reviews/<id>`) and say so at the top. On someone else's PR the state cannot be edited, so post a new review instead.

## 5. Report

Read the posted review back, then tell the user: the verdict, the review link, blocking items and nits in one line each, and what was not checked. Do not fix anything unless asked.
