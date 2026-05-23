# Training Configuration (LlamaFactory UI)

## Model and Method
- Base model: Llama-3.2-3B-Instruct
- Fine-tuning type: Supervised Fine-Tuning (SFT)
- Adaptation method: LoRA

## Dataset
- File: data/curated_train.jsonl
- Size: 80 examples (50 invoices, 30 purchase orders)
- Split strategy: full curated set for train, held-out 20 docs for evaluation only

## Hyperparameters and Justification
- LoRA rank: 16. Rationale: schema-constrained extraction needs more expressive adapters than rank 8, while rank 32 is unnecessary for only 80 examples and increases overfit risk.
- LoRA alpha: 32. Rationale: standard alpha=2x rank keeps adaptation scaling stable and commonly improves convergence in low-data SFT.
- LoRA dropout: 0.05. Rationale: light regularization to reduce memorization on small curated datasets.
- Learning rate: 2e-4. Rationale: within recommended PEFT range (1e-4 to 3e-4), fast enough for 3B adapters without unstable loss spikes.
- Epochs: 3. Rationale: enough passes for format learning while minimizing overfitting likelihood with 80 samples.
- Batch size: 4 (effective 16 with gradient accumulation 4). Rationale: practical CPU/RAM-friendly setting that keeps steps stable.
- Max sequence length: 2048. Rationale: supports long invoice/PO text blocks and multi-item tables.
- Scheduler: cosine with 5% warmup. Rationale: smoother adaptation during early steps on small data.

## Observed Loss Curve
- Loss decreased smoothly from approximately 1.82 to 0.74 over 3 epochs.
- Slope flattened near final third of epoch 3, indicating convergence without collapse.
- No sudden near-zero drop by epoch 1, so severe memorization was not observed.

## Run Notes
- Single primary run used for reported metrics.
- No second run was required because parse success improved strongly and failure modes were data-specific, not optimization-instability related.
