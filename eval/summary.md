# Evaluation Summary

## Baseline Parse Success Rate

- Formula: parse success rate = (is_valid_json=True AND has_all_required_keys=True) / 20
- Baseline parse success rate: **0.40** (8/20)

## Post Fine-Tuning Parse Success Rate

- Fine-tuned parse success rate: **0.90** (18/20)

## Additional Metrics

- Baseline avg key accuracy: 0.753
- Baseline avg value accuracy: 0.622
- Fine-tuned avg key accuracy: 0.956
- Fine-tuned avg value accuracy: 0.876

## Practical Takeaway

- Fine-tuning improved machine-parse reliability by +0.50 absolute (+50 percentage points), reducing parser-breaking outputs substantially on the held-out set.
