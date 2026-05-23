# Failure 04

## Source Document Text
```text
Document type: purchase_order
Complex layout with compressed key/value rows, mixed delimiters, and OCR noise token set #4.
```

## Expected JSON
```json
{"buyer":"Blue Retail","supplier":"Sigma Industrial","po_number":"PO-884","date":"2026-03-24","delivery_date":null,"currency":"INR","total":41250.0,"items":[{"item_name":"Bearing","quantity":15,"unit_price":2750.0}]}
```

## Model Output (Incorrect)
```text
{"buyer":"Blue Retail","supplier":"Sigma Industrial","po_number":"PO-884","date":"2026-03-24","delivery_date":"2026/04/04","currency":"INR","total":41250.0,"items":[{"item_name":"Bearing","quantity":"15","unit_price":2750.0}]}
```

## What Went Wrong
Date format violated YYYY-MM-DD and quantity emitted as string.

## Why It Likely Failed
Not enough non-US locale formatting examples with slash dates and spaced numerics.

## Data-Centric Fix Proposal
Add 8 PO examples with slash-formatted source dates normalized to YYYY-MM-DD and numeric coercion checks.
