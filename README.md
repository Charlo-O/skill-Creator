# skill-Creator

自建 OpenClaw Skills 仓库，整理并归档当前项目中自定义编写的技能插件。

## 目录结构

- `skills/`：各个技能源码目录
- `dist/`：已打包的 `.skill` 产物（如存在）
- `inventory.json`：技能清单与分类元数据

## 技能分类总览

### Agent workflow / execution framework

- **brainstorming**：You MUST use this before any creative work - creating features, building components, adding functionality, or modifying behavior. Explores user intent, requirements and design before implementation.
- **dispatching-parallel-agents**：Use when facing 2+ independent tasks that can be worked on without shared state or sequential dependencies
- **executing-plans**：Use when you have a written implementation plan to execute in a separate session with review checkpoints
- **finishing-a-development-branch**：Use when implementation is complete, all tests pass, and you need to decide how to integrate the work - guides completion of development work by presenting structured options for merge, PR, or cleanup
- **subagent-driven-development**：Use when executing implementation plans with independent tasks in the current session；附带文件 3 个
- **using-git-worktrees**：Use when starting feature work that needs isolation from current workspace or before executing implementation plans - creates isolated git worktrees with smart directory selection and safety verification
- **using-superpowers**：Use when starting any conversation - establishes how to find and use skills, requiring Skill tool invocation before ANY response including clarifying questions
- **writing-plans**：Use when you have a spec or requirements for a multi-step task, before touching code

### Quality / debugging / verification

- **receiving-code-review**：Use when receiving code review feedback, before implementing suggestions, especially if feedback seems unclear or technically questionable - requires technical rigor and verification, not performative agreement or blind implementation
- **requesting-code-review**：Use when completing tasks, implementing major features, or before merging to verify work meets requirements；附带文件 1 个
- **systematic-debugging**：Use when encountering any bug, test failure, or unexpected behavior, before proposing fixes；附带文件 10 个
- **test-driven-development**：Use when implementing any feature or bugfix, before writing implementation code；附带文件 1 个
- **verification-before-completion**：Use when about to claim work is complete, fixed, or passing, before committing or creating PRs - requires running verification commands and confirming output before making any success claims; evidence before assertions always

### Skill authoring / discovery

- **find-skills**：Helps users discover and install agent skills when they ask questions like "how do I do X", "find a skill for X", "is there a skill that can...", or express interest in extending capabilities. This skill should be used when the user is looking for functionality that might exist as an installable skill.；附带文件 2 个
- **writing-skills**：Use when creating new skills, editing existing skills, or verifying skills work before deployment；附带文件 6 个

### Research / report generation

- **gemini-brain-search**：Use Gemini CLI as an extended reasoning + research engine for brainstorming, summarization, rewrite, long-context analysis, and web-backed answer drafting. Trigger when the user asks to “用 gemini 查”, “让 gemini 想想”, do deep synthesis, or generate options with evidence and confidence notes.；附带文件 1 个
- **gemini-soft-healing-palette-index**：Use when building a color-trend index entry that needs Gemini-backed research, signal validation, and auto-generated narrative plus visualization specs for the Soft Healing Palette case.
- **soft-healing-end-to-end-report**：Use when a user needs a complete Soft Healing Palette workflow from Gemini research and raw JSON output to HTML rendering and JPG delivery in chat.
- **trend-report-generator**：Use when the user asks for a trend/industry report that must be researched only via Gemini CLI and delivered as a final professional PDF.

### Specialized tool integrations

- **modelscope-image-generation**：Use when generating images via ModelScope OpenAI-compatible async API endpoint /v1/images/generations, especially when an OpenClaw agent needs a direct CLI command workflow.；附带文件 1 个
- **scrapling**：Build and debug Python web scraping tasks with the Scrapling framework. Use when the user asks to scrape websites, extract structured data from HTML, handle JavaScript-rendered pages, bypass common anti-bot friction, or scale from one-page extraction to multi-page crawling with Scrapling fetchers/spiders.；附带文件 1 个

## 当前收录技能

- `brainstorming`
- `dispatching-parallel-agents`
- `executing-plans`
- `find-skills`
- `finishing-a-development-branch`
- `gemini-brain-search`
- `gemini-soft-healing-palette-index`
- `modelscope-image-generation`
- `receiving-code-review`
- `requesting-code-review`
- `scrapling`
- `soft-healing-end-to-end-report`
- `subagent-driven-development`
- `systematic-debugging`
- `test-driven-development`
- `trend-report-generator`
- `using-git-worktrees`
- `using-superpowers`
- `verification-before-completion`
- `writing-plans`
- `writing-skills`
