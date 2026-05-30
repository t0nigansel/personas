#!/usr/bin/env bash
#
# ask — load a persona file and put a question to it via the Anthropic API.
#
# The persona's frontmatter (between the first two `---` lines) is stripped;
# only the body is sent as the system prompt. The frontmatter is for tooling,
# not for the model.
#
# Usage:
#   ./ask <persona.md> "your question"
#   ./ask personas/mephistopheles.md "Was ist Liebe?"
#   echo "Was ist Liebe?" | ./ask personas/socrates.md      # prompt from stdin
#
# Requires: bash, curl, jq, and ANTHROPIC_API_KEY in the environment.
# Optional: ASK_MODEL (default: claude-opus-4-8), ASK_MAX_TOKENS (default: 1024).

set -euo pipefail

die() { printf 'ask: %s\n' "$1" >&2; exit 1; }

command -v curl >/dev/null || die "curl not found"
command -v jq   >/dev/null || die "jq not found"
: "${ANTHROPIC_API_KEY:?set ANTHROPIC_API_KEY in your environment}"

file="${1:-}"
[ -n "$file" ] || die "usage: ask <persona.md> [prompt]"
[ -f "$file" ] || die "no such file: $file"
shift

# Prompt from args, or stdin if no args were given.
if [ "$#" -gt 0 ]; then
  prompt="$*"
else
  prompt="$(cat)"
fi
[ -n "${prompt// /}" ] || die "empty prompt"

model="${ASK_MODEL:-claude-opus-4-8}"
max_tokens="${ASK_MAX_TOKENS:-1024}"

# Body = everything after the second `---`. awk counts the fence lines and
# starts printing once it has seen two of them.
system="$(awk '/^---[[:space:]]*$/ { n++; next } n >= 2 { print }' "$file")"
[ -n "${system// /}" ] || die "no body found after frontmatter in $file"

jq -n \
  --arg model "$model" \
  --argjson max_tokens "$max_tokens" \
  --arg system "$system" \
  --arg prompt "$prompt" \
  '{
    model: $model,
    max_tokens: $max_tokens,
    system: $system,
    messages: [ { role: "user", content: $prompt } ]
  }' \
| curl -sS https://api.anthropic.com/v1/messages \
    -H "x-api-key: $ANTHROPIC_API_KEY" \
    -H "anthropic-version: 2023-06-01" \
    -H "content-type: application/json" \
    -d @- \
| jq -r '
    if .type == "error" then
      "API error: " + .error.type + ": " + .error.message
    else
      [ .content[] | select(.type == "text") | .text ] | join("\n")
    end
  '
