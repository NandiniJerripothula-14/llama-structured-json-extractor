# Prompt Engineering Evaluation on 3 Worst Baseline Documents

| document | v1 parse success | v2 parse success | v3 parse success | best prompt-only result | fine-tuned result | notes |
|---|---:|---:|---:|---:|---:|---|
| eval_doc_07.txt | 0 | 0 | 1 | 1 | 1 | v3 removed prose preamble and fixed key set. |
| eval_doc_14.txt | 0 | 1 | 1 | 1 | 0 | Fine-tuned output failed due trailing comma; prompt-only happened to avoid it. |
| eval_doc_19.txt | 0 | 0 | 0 | 0 | 1 | Base model kept typing total as string despite stricter prompts. |

Aggregate prompt-only parse success on these 3 docs: 2/3 (0.67).
Fine-tuned parse success on same 3 docs: 2/3 (0.67).
