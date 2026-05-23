# Failure 05

## Source Document Text
```text
Document type: purchase_order
Complex layout with compressed key/value rows, mixed delimiters, and OCR noise token set #5.
```

## Expected JSON
```json
{"buyer":"Blue Retail","supplier":"Sigma Industrial","po_number":"PO-885","date":"2026-03-25","delivery_date":null,"currency":"INR","total":41250.0,"items":[{"item_name":"Bearing","quantity":15,"unit_price":2750.0}]}
```

## Model Output (Incorrect)
```text
{"buyer":"Blue Retail","supplier":"Sigma Industrial","po_number":"PO-885","date":"2026-03-25","delivery_date":null,"currency":"INR","total":41250.0}
```

## What Went Wrong
Dropped required items array entirely despite otherwise valid PO fields.

## Why It Likely Failed
Few PO samples with long narrative headers and items near page breaks.

## Data-Centric Fix Proposal
Add 6 PO examples where items appear after long legal text blocks, ensuring items is always present.
