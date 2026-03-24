---
name: gemini-brain-search
description: Use Gemini CLI as an extended reasoning + research engine for brainstorming, summarization, rewrite, long-context analysis, and web-backed answer drafting. Trigger when the user asks to “用 gemini 查”, “让 gemini 想想”, do deep synthesis, or generate options with evidence and confidence notes.
---

# Gemini Brain Search

Use this skill to offload heavy synthesis or exploratory thinking to Gemini CLI, then return a clean, useful answer.

## Workflow

1. Clarify objective in one sentence: question, audience, and desired output format.
2. Choose mode:
   - **Think mode**: ideation, compare options, strategy, rewrite.
   - **Search mode**: gather facts, summarize evidence, list uncertainties.
3. Build a constrained prompt with explicit output schema.
4. Run Gemini in one-shot CLI mode (non-interactive).
5. Validate: remove fluff, verify key claims, keep caveats.
6. Deliver: concise conclusion + bullets + “unknowns”.

## Prompting Template

Use this structure for stable outputs:

```text
You are a research assistant.
Task: <exact goal>
Context: <what is known>
Constraints: <time, style, language, scope>
Output format:
1) Conclusion (3-6 lines)
2) Evidence bullets
3) Uncertainty / what to verify
4) Next actions
```

## Command Patterns

- Basic: `gemini "<prompt>"`
- Model override: `gemini --model <name> "<prompt>"`
- Structured output: `gemini --output-format json "<prompt requiring strict JSON>"`

Avoid interactive mode for automation flows.

## Quality Bar

- Prefer short, decision-ready outputs over long prose.
- Explicitly separate facts, assumptions, and guesses.
- If question is high-stakes, include verification checklist.
- If output quality is weak, retry with tighter constraints instead of longer prompts.

## Language & Style

- Match user language (Chinese/English mixed is acceptable when requested).
- Default style: direct, practical, no hype.

For reusable prompt recipes, read `references/prompt-recipes.md`.
