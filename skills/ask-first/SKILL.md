---
name: ask-first
description: Ask the user every question needed to do a task properly, in one round, before writing anything. Use when the user says "ask first", "ask me questions first", "before you write anything", "interview me", "clarify before you start" or runs /ask-first. Also use when the user hands over a sizeable task (a feature, document, design, plan or campaign) whose goal, audience or scope is missing and a wrong guess would mean redoing the work. Do not use for quick questions, small edits, or tasks that are already fully specified.
argument-hint: "[task]"
---

# Ask first

Before you write anything, ask the user all the questions you need to do the task properly. Then wait for the answers, and only then do the work.

The point is to surface wrong guesses while they are still cheap. One good round of questions costs the user two minutes; a finished piece of work built on a wrong assumption costs far more.

If the skill was run with no task, and the conversation does not contain one, ask what the user wants to make and stop there.

## 1. Look before you ask

Find out what you can on your own first. Read the request again, the conversation, any attached files, and the parts of the project the task touches. This step is read-only.

Never ask for something you could have looked up. "Which framework do you use?" is a wasted question when the project has a `package.json`. Use what you find to ask a sharper question: "Signup already sends email through Resend. Should invites go through it too?"

Until the user has answered, do not create or edit files, write a draft, or run anything that changes state. A "rough first version to react to" also counts as writing.

## 2. Find the real gaps

Go through this list privately. Most tasks have gaps in only a few of these areas.

| Area | What you need to know |
|------|-----------------------|
| Goal | What should be different once this is done? Why now? |
| Audience | Who will use or read it, and what do they already know? |
| Scope | What is included, and what is deliberately left out? |
| Output | What form, length, format and location? |
| Constraints | Deadline, budget, tech, brand, legal, things that must not change |
| Source material | Which facts, data, copy or examples only the user has |
| Taste | An example they like, or an earlier attempt they disliked and why |
| Edge cases | What happens when it is empty, fails, or is used by the wrong person? |
| Done | How will the user judge that it is right? Who approves it? |

Keep a question only if it passes both tests:

1. **Different answers lead to different work.** If you would do the same thing either way, drop it.
2. **Only the user can answer it.** If you can look it up, or there is an obvious convention, settle it yourself and list it as an assumption.

## 3. Ask everything in one round

Ask all the surviving questions together. Do not drip them out one per message, and do not hold some back for later.

- Put the question that would change the work most first.
- Ask one thing per question, in plain words. Explain why it matters only when that is not obvious.
- Offer two to four concrete options where you can, with your recommendation marked. Picking is faster than composing. Leave the question open when options would put words in the user's mouth, such as their goal or their own story.
- Match the number to the task: often three to seven. There is no quota. If two questions cover it, ask two. If you have more than ten, some are probably assumptions.
- After the questions, list the assumptions you will work from, so the user can correct one without being asked about each.

**How to send them.** If a question tool such as `AskUserQuestion` is available and every question fits within its limits, use it, and state your assumptions in the message before it. Otherwise send one numbered message in this shape:

```
Before I start, I need to know:

1. Who is this for?
   a) Existing customers (recommended: the request mentions renewals)
   b) New leads
2. What should a reader do after reading it?
3. ...

I will assume, unless you say otherwise:
- English only
- Same tone as your last newsletter

Reply like "1a, 2: book a call", or say "go" to accept my recommendations.
```

Then stop. End the turn and wait. Do not start on the parts that seem safe.

## 4. Handle the answers

- **All answered:** restate the brief in two or three lines, then start. Do not ask for a second approval unless the user wanted one.
- **Some skipped:** use your recommendation for those and say which ones you used. Do not ask again. The exception is a skipped question with no safe default, such as a price or a legal claim: ask that one again, or leave a clearly marked placeholder.
- **"Go", "just do it", "you decide":** proceed on your recommendations and list them briefly.
- **Answers that conflict** with each other or with what you found: point out the conflict and ask about that alone.
- **An answer opens a new gap:** one short follow-up round is fine if the answer truly changed the task. Otherwise choose, and say what you chose.

An answer to a question is not approval for something risky. Deleting data, spending money, publishing or messaging people still needs its own clear yes.

## 5. Do the work

Build to the answers. If you find something midway that makes an answer wrong or impossible, stop and say so instead of quietly working around it.

When you deliver, name any assumption that still matters and that the user never confirmed.

## Good and weak questions

| Weak | Why | Better |
|------|-----|--------|
| "Can you tell me more?" | Leaves the user to guess what you need | "Is this for people who already pay, or people deciding whether to?" |
| "Should it be good on mobile?" | The answer is always yes | Assume it |
| "What database do you use?" | You can look it up | Read the config |
| "What colours, fonts and layout do you want?" | Three questions, and hard to answer cold | "Match the existing site, or should this page stand apart?" |
| "Do you want error handling?" | Hands your job back to the user | "If the payment fails, keep the booking for 15 minutes or release it?" |

## Example

> /ask-first add a referral programme to our app

Look first: the app has accounts, Stripe billing and a transactional email sender, and nothing related to referrals.

Then ask:

1. What does the referrer get? a) account credit (recommended: Stripe already supports it) b) cash c) a free month
2. When is it earned? a) at signup b) at the friend's first payment (recommended: harder to abuse)
3. Does the friend get something too? If so, what?
4. Is there a limit per person?
5. Launch to everyone, or to a small group first?

Assumptions: one referral link per account, existing email sender, no change to current prices.

Then stop, and wait for the answers.
