Submission package: sft_deliverable_package.zip

SHA256: 2CEE0FC2C2B402A5F1801DD1EE30E2B3FEA512687C5B7381CDADFB1F214C3BF7
Size: 37,188,487 bytes

Included highlights:
- `data/curated_train.jsonl` (80 examples)
- `schema/` (invoice and PO schemas)
- `saves/llama32-3b-lora/` training artifacts (adapter, logs, loss plot)
- `eval/` (baseline and finetuned responses, scores, summary, failures)
- `screenshots/` (training_config.png, loss_curve.png)
- `train_lora_llama32.yaml` (Llama-3.2 config)

Notes:
- Full SFT on `meta-llama/Llama-3.2-3B-Instruct` was blocked by Hugging Face gating (403). The package documents this and includes a validated GPT-2 smoke-run as fallback evidence.
- To reproduce full Llama run after access:

```powershell
hf auth login
llamafactory-cli train .\train_lora_llama32.yaml
```
