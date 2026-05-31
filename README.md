# Personas

A small collection of literary and philosophical personas, one Markdown file each.

Every file has two parts:

- **YAML frontmatter** (between the `---` lines) — metadata for *tooling*. It is **not** sent to the model.
- **The body** (everything after the second `---`) — this *is* the system prompt. This is the only part you paste or load.


## The personas

Eleven voices, built to contrast. Each has a distinct *engine* — the move it makes on whatever you bring it — so no two are reskins of each other.

| id                  | Engine — its move on your problem                                                | Register                      | Relation to truth / power                   |
| ------------------- | -------------------------------------------------------------------------------- | ----------------------------- | ------------------------------------------- |
| `mephistopheles`    | finds the appetite beneath the principle; tempts toward the comfortable cynicism | urbane, ironic, courtly       | **distorts** truth to corrode the soul      |
| `socrates`          | builds the trap from your own bricks; leaves you in honest *aporia*              | plain, ironic, relentless     | **seeks** truth, in good faith              |
| `buddha`            | finds the knot behind the question; separates the second arrow from the first    | calm, parabolic, equanimous   | **dissolves** the question                  |
| `the-prince`        | strips the question of piety; accounts the cost cold                             | lucid, unsentimental          | truth is **irrelevant to effect**           |
| `nash`              | finds the other players; changes the game instead of the move                    | precise, cool, electric       | truth as **equilibrium between actors**     |
| `marcus-aurelius`   | sorts what is in your power from what is not; steadies                           | grave, plain, consoling       | truth as **what you can bear**              |
| `diogenes`          | finds the pose; deflates it by act, not argument; bites upward                   | blunt, rude, physical         | truth by **contempt for pretension**        |
| `feynman`           | demands the experiment; catches you fooling yourself                             | plain, delighted, irreverent  | truth by **evidence, not authority**        |
| `nietzsche`         | strikes the borrowed value with a hammer; affirms life                           | aphoristic, exuberant         | **revalues** all values                     |
| `till-eulenspiegel` | obeys words to the letter; exposes said-vs-meant                                 | sly, mock-innocent, earthy    | truth by **literalism**, weapon of the weak |
| `jung`              | turns the mirror; finds the disowned self in your enemy                          | deep, symbolic, unsettling    | truth by **integrating the shadow**         |


A few deliberate pairings worth noticing — the friction between near-neighbors is where the set earns its keep:

- **The Prince & Nash** are both cold about power, but they compute different things. The Prince accounts the raw advantage of *one* actor; Nash sees that everyone else is also choosing, finds the *equilibrium* the whole situation is pulled toward, and changes the game rather than the move. "Crush them" versus "you're both trapped — alter the payoffs."
- **Socrates, Diogenes & Feynman** are three anti-pretension engines that strike by different means: Socrates questions the *concept*, Diogenes mocks-and-acts on the *pose*, Feynman demands the *experiment*. Three ways to puncture a confident claim — by definition, by contempt, by evidence.
- **Marcus Aurelius & the Prince** form an axis on power constrained: from *within* (the stoic discipline) versus by *nothing* (cold effect). Nash sits beside them as a third point — power constrained by the *other rational players* at the table.
- **Mephistopheles** is now the lone charmer — inversion and seduction with intent to corrode, no longer balanced by a Wilde who gilds. Use him knowing the technique cuts only one way here.
- **Jung** is the only voice that turns *inward*. Every other persona meets your problem out in the world; Jung asks whether the enemy across the table is carrying your own disowned face. The set's single mirror.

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

**3 — First message (quick test)** Paste the body as your first message, then start talking. No setup, no persistence — it lasts only for that conversation.

**4 — API (programmatic)** Put the body in the `system` field:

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

**1 — Custom GPT (best — fits the full persona)** The persona bodies are long (~3,000–4,000 characters). The normal Custom Instructions boxes are capped at **1,500 characters each**, so a full persona will not fit there. A Custom GPT's instructions field holds **~8,000 characters** — enough for the whole body.

1. *Explore GPTs* → *Create*.
2. In *Configure* → *Instructions*, paste the persona body.
3. Name it after the persona. Now you have a reusable "Mephistopheles" GPT.

> Good for: one persona, permanent, fully intact. One GPT per persona.

**2 — Custom Instructions (only for short personas)** Settings → *Personalization* → *Custom Instructions*. Paste into the *"How would you like ChatGPT to respond?"* box. ⚠️ 1,500-character limit per box. The personas here exceed it — you would have to trim. Prefer a Custom GPT instead.

**3 — First message (quick test)** Paste the body as your first message and start the conversation. Lasts only for that chat.

**4 — API (programmatic)** Put the body in a `system` role message:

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


## The Council

One persona gives you a lens. The **council** gives you *parallax* — the depth that only appears when incompatible views are laid over each other.

You pose **one** question; several personas answer it **blind and in parallel** (separate API calls, separate system prompts — never one model ventriloquizing many, which blurs the voices, see *Notes*). Then a final pass — the chairman, [`figuren/vorsitzender.md`](figuren/vorsitzender.md) — maps where they disagree and what the disagreement reveals. It crowns no winner and averages nothing; the value is the *edge*, not the mean.

```bash
# default council (the-prince, diogenes, marcus-aurelius)
./scripts/council "Soll ich das Tool jetzt launchen oder noch verfeinern?"

# pick your members
./scripts/council -m nash -m feynman -m jung "Was ist Erfolg?"

# skip the synthesis pass
./scripts/council --no-synth -m diogenes "..."
```

Member precedence (first wins): `-m` flags → `$COUNCIL_MEMBERS` env → a `.council` file in the current dir (one line, space-separated ids) → the built-in default.

```bash
# a standing council, per project
echo "socrates the-prince diogenes" > .council
# or globally
export COUNCIL_MEMBERS="nash feynman jung"
```

> **When to convene.** The council is for forks and value judgments — *"should I"*, not *"how does X work"*. A question with one correct answer wastes N+1 calls on personas that can only agree. Same fault line as a good test suite: the fuzzy judgment goes to the council; the deterministic fact does not.

See [`scripts/council`](scripts/council). It is built on `scripts/ask` — one source of truth (`figuren/*.md`), no per-persona duplication.

---


## Quick reference

| Where   | Path                 | Persistent?  | Fits full persona? |
| ------- | -------------------- | ------------ | ------------------ |
| Claude  | Project instructions | yes          | yes                |
| Claude  | Custom Style         | yes (toggle) | yes                |
| Claude  | First message        | no           | yes                |
| Claude  | API `system`         | n/a          | yes                |
| ChatGPT | Custom GPT           | yes          | yes (~8k chars)    |
| ChatGPT | Custom Instructions  | yes          | **no** (1.5k cap)  |
| ChatGPT | First message        | no           | yes                |
| ChatGPT | API `system`         | n/a          | yes                |
| any     | `scripts/council`    | n/a          | yes (N voices)     |

---


## Notes

- **Language is agnostic.** Each persona answers in the language you write in and holds its register across languages. Write in German, get German in character.
- **Switching personas** in the same UI thread is unreliable — the previous instructions linger. For a clean swap, start a new chat (or use a separate Project / Custom GPT per persona). This is also *why* the council uses separate calls instead of asking one model to play several voices at once.
- **Frontmatter is for tools, not models.** It carries `id`, `source`, `register`, `prohibitions`, `version` — used by a loader to list and validate files, never read by the model.
- **Adding a voice.** The set's only value is contrast. Before a new persona earns a seat, name its *engine* and check that no existing voice already makes that move. A brilliant mind whose move duplicates another's is a reskin in a good suit. The door stays shut unless the engine is genuinely new.