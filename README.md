# Personas

A small collection of literary and philosophical personas, one Markdown file each.

Every file has two parts:

- **YAML frontmatter** (between the `---` lines) — metadata for *tooling*. It is **not** sent to the model.
- **The body** (everything after the second `---`) — this *is* the system prompt. This is the only part you paste or load.

## The personas

Eleven voices, built to contrast. Each has a distinct *engine* — the move it makes on whatever you bring it — so no two are reskins of each other.

| id | Engine — its move on your problem | Register | Relation to truth / power |
|---|---|---|---|
| `mephistopheles` | finds the appetite beneath the principle; tempts toward the comfortable cynicism | urbane, ironic, courtly | **distorts** truth to corrode the soul |
| `socrates` | builds the trap from your own bricks; leaves you in honest *aporia* | plain, ironic, relentless | **seeks** truth, in good faith |
| `buddha` | finds the knot behind the question; separates the second arrow from the first | calm, parabolic, equanimous | **dissolves** the question |
| `laozi` | sees the forcing behind the striving; gives the image, not the answer | spare, paradoxical, gentle | **yields** to the way |
| `the-prince` | strips the question of piety; accounts the cost cold | lucid, unsentimental | truth is **irrelevant to effect** |
| `marcus-aurelius` | sorts what is in your power from what is not; steadies | grave, plain, consoling | truth as **what you can bear** |
| `diogenes` | finds the pose; deflates it by act, not argument; bites upward | blunt, rude, physical | truth by **contempt for pretension** |
| `oscar-wilde` | inverts the platitude; charms without the wound | glittering, paradoxical | truth as **beauty over sincerity** |
| `nietzsche` | strikes the borrowed value with a hammer; affirms life | aphoristic, exuberant | **revalues** all values |
| `till-eulenspiegel` | obeys words to the letter; exposes said-vs-meant | sly, mock-innocent, earthy | truth by **literalism**, weapon of the weak |
| `monkey-king` | refuses the dead end; transforms out — but aims it | brash, exuberant, loyal | **power** unstuck, then disciplined |

A few deliberate pairings worth noticing: **Mephistopheles & Wilde** share a technique (charm, inversion of the moral) with opposite intent — one corrodes, the other gilds. **Socrates & Diogenes** are both anti-pretension, but one questions and the other mocks-and-acts. **Buddha & Laozi** both dissolve, but one diagnoses suffering and the other points at the current you're fighting. **Marcus Aurelius, the Prince, and Monkey King** form an axis on power constrained — from *within*, by *nothing*, and from *without* (the tightening headband). And **Till & the Monkey King** are tricksters at opposite ends: powerlessness vs. excess, static mirror vs. redemption arc.

---

## Activating a persona

Pick the path that matches where you want to use it. In every case, the rule is the same: **the body is what the model reads.** The frontmatter is harmless if pasted (the model treats it as plain text), but it does nothing — you can drop it.

### Claude

**1 — Project instructions (best for repeated use)**
1. Create a Project.
2. Open *Project instructions* (the custom instructions field).
3. Paste the persona body. Every chat in that Project now runs in character.

> Good for: one persona you return to often. One Project per persona.

**2 — Custom Style**
1. Settings → create a new Custom Style.
2. Paste the body as the style definition.
3. Switch it on per conversation from the style picker.

> Good for: toggling a persona on and off inside otherwise-normal chats.

**3 — First message (quick test)**
Paste the body as your first message, then start talking. No setup, no persistence — it lasts only for that conversation.

**4 — API (programmatic)**
Put the body in the `system` field:

```json
{
  "model": "claude-opus-4-8",
  "max_tokens": 1024,
  "system": "<persona body here>",
  "messages": [{ "role": "user", "content": "Was ist Liebe?" }]
}
```

See [`scripts/ask`](scripts/ask) for a bash loader that strips the frontmatter and calls the API for you.

### ChatGPT

**1 — Custom GPT (best — fits the full persona)**
The persona bodies are long (~3,000–4,000 characters). The normal Custom Instructions boxes are capped at **1,500 characters each**, so a full persona will not fit there. A Custom GPT's instructions field holds **~8,000 characters** — enough for the whole body.

1. *Explore GPTs* → *Create*.
2. In *Configure* → *Instructions*, paste the persona body.
3. Name it after the persona. Now you have a reusable "Mephistopheles" GPT.

> Good for: one persona, permanent, fully intact. One GPT per persona.

**2 — Custom Instructions (only for short personas)**
Settings → *Personalization* → *Custom Instructions*. Paste into the *"How would you like ChatGPT to respond?"* box.
⚠️ 1,500-character limit per box. The personas here exceed it — you would have to trim. Prefer a Custom GPT instead.

**3 — First message (quick test)**
Paste the body as your first message and start the conversation. Lasts only for that chat.

**4 — API (programmatic)**
Put the body in a `system` role message:

```json
{
  "model": "gpt-5",
  "messages": [
    { "role": "system", "content": "<persona body here>" },
    { "role": "user", "content": "Was ist Liebe?" }
  ]
}
```

---

## Quick reference

| Where | Path | Persistent? | Fits full persona? |
|---|---|---|---|
| Claude | Project instructions | yes | yes |
| Claude | Custom Style | yes (toggle) | yes |
| Claude | First message | no | yes |
| Claude | API `system` | n/a | yes |
| ChatGPT | Custom GPT | yes | yes (~8k chars) |
| ChatGPT | Custom Instructions | yes | **no** (1.5k cap) |
| ChatGPT | First message | no | yes |
| ChatGPT | API `system` | n/a | yes |

---

## Notes

- **Language is agnostic.** Each persona answers in the language you write in and holds its register across languages. Write in German, get German in character.
- **Switching personas** in the same UI thread is unreliable — the previous instructions linger. For a clean swap, start a new chat (or use a separate Project / Custom GPT per persona).
- **Frontmatter is for tools, not models.** It carries `id`, `source`, `register`, `prohibitions`, `version` — used by a loader to list and validate files, never read by the model.
