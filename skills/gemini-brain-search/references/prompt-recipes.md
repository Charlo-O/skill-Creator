# Prompt Recipes for Gemini Brain Search

## 1) 快速结论（中文）

```text
你是我的研究助理。
任务：回答“<问题>”。
要求：
- 先给结论（不超过120字）
- 再给3-6条依据
- 明确2条不确定点
- 最后给可执行下一步（最多3条）
风格：务实、简短、不要口号。
```

## 2) 方案对比（决策）

```text
Compare these options for <goal>: <A>, <B>, <C>.
Return a table-like markdown with:
- Benefits
- Risks
- Cost/effort
- Time to first result
- Recommendation for <context>
Then provide a final pick and why.
```

## 3) 长文本压缩

```text
Summarize the following content for a busy technical founder.
Output:
1) 5 bullet executive summary
2) key numbers / claims
3) what is missing or unproven
4) one-paragraph action recommendation
Content:
<PASTE>
```

## 4) 改写优化（社媒/文案）

```text
Rewrite the text in 3 versions:
- crisp professional
- friendly conversational
- punchy social post
Keep original meaning. Avoid fake claims.
Text:
<PASTE>
```

## 5) 事实检索辅助框架

```text
Given the question: <question>
Produce:
1) what likely facts are needed
2) suggested search queries (10 max)
3) likely authoritative source types
4) draft answer with confidence labels (high/medium/low)
Do not fabricate citations.
```
