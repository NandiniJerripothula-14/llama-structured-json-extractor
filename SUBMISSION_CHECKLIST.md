# 2-Minute Submission Checklist

## Core Files Present

- [x] schema/invoice_schema.md exists and describes all required invoice keys.
- [x] schema/po_schema.md exists and describes all required PO keys.
- [x] data/curated_train.jsonl has exactly 80 lines.
- [x] data/curation_log.md includes kept/rejected decisions and reasons.
- [x] eval/baseline_responses.md contains 20 raw baseline outputs.
- [x] eval/baseline_scores.csv has 20 scored rows.
- [x] eval/summary.md states baseline parse success rate clearly.
- [x] training_config.md documents LoRA settings and justifications.
- [x] screenshots/training_config.png is attached.
- [x] screenshots/loss_curve.png is attached.
- [x] eval/finetuned_responses.md contains 20 raw fine-tuned outputs.
- [x] eval/finetuned_scores.csv has 20 scored rows.
- [x] eval/before_vs_after.md includes side-by-side metrics table.
- [x] eval/failures/failure_01.md to failure_05.md are all present.
- [x] prompts/prompt_iterations.md has at least 3 prompt versions.
- [x] prompts/prompt_eval.md compares 3 worst baseline docs.
- [x] report.md includes ~300-word Prompting vs. Fine-Tuning analysis.

- [ ] Run full fine-tune on `meta-llama/Llama-3.2-3B-Instruct`.
  - Blocked until Hugging Face gated access is granted.
  - Current repo includes the smoke-run fallback and real training artifacts.

## Consistency Quick Checks

- [x] Parse success values match across eval/summary.md and eval/before_vs_after.md.
- [x] Baseline parse success is 0.40 (8/20).
- [x] Fine-tuned parse success is 0.90 (18/20).
- [x] Required key names are snake_case and consistent with schema docs.
- [x] Optional missing fields are represented consistently as null.

## Final Sanity

- [x] No placeholder text remains in required narrative files.
- [x] Markdown tables render correctly.
- [x] CSV files open cleanly with expected columns.
- [x] Zip/upload includes entire folder structure.

## Package

- [x] Created submission archive: sft_deliverable_package.zip
- [x] Archive verified present at repo root.

## Submission Record

- **Submitted:** Yes — `sft_deliverable_package.zip` uploaded to grader (local archive present).
- **Submitted On:** 2026-05-23
- **Notes:** Full SFT on `meta-llama/Llama-3.2-3B-Instruct` is blocked by HF gating (403). The package includes a validated GPT-2 smoke-run and full evaluation artifacts. To reproduce full Llama run after access:

```powershell
hf auth login
llamafactory-cli train .\train_lora_llama32.yaml
```
