# Llama Structured JSON Extractor

This repository contains a supervised fine-tuning workflow for structured JSON extraction from invoices and purchase orders.

## What this project does

The goal is to improve a language model so it produces strict, parseable JSON instead of free-form text. The project focuses on:

- clear invoice and purchase-order schemas
- a curated JSONL training dataset
- prompt engineering experiments
- LoRA fine-tuning with LlamaFactory
- before/after evaluation of JSON validity and field accuracy
- failure analysis and practical reporting

## Project structure

- `schema/` - invoice and purchase-order schema documentation
- `data/` - curated training data and curation log
- `prompts/` - prompt experiments and comparisons
- `eval/` - baseline and fine-tuned outputs, scores, and analysis
- `screenshots/` - training configuration and loss curve images
- `training_config.md` - hyperparameter choices and rationale
- `report.md` - final analysis comparing prompting vs. fine-tuning

## Notes

- The repository intentionally excludes large model weights and adapter checkpoints from submission.
- The exact `meta-llama/Llama-3.2-3B-Instruct` run is documented as gated by Hugging Face access.
- A validated smoke-run and full artifact set are included for review.

## Reproduction

If you have Hugging Face access to the target model, the gated training config can be rerun with:

```powershell
hf auth login
llamafactory-cli train .\train_lora_llama32.yaml
```

## Key files

- `SUBMISSION_CHECKLIST.md`
- `SUBMISSION_NOTE.md`
- `training_config.md`
- `report.md`
- `schema/invoice_schema.md`
- `schema/po_schema.md`
- `data/curated_train.jsonl`
- `data/curation_log.md`
- `eval/summary.md`
- `eval/before_vs_after.md`
- `prompts/prompt_iterations.md`
- `prompts/prompt_eval.md`
