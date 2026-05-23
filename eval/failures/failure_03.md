# Failure 03

## Source Document Text
```text
Document type: invoice
Complex layout with compressed key/value rows, mixed delimiters, and OCR noise token set #3.
```

## Expected JSON
```json
{"vendor":"Apex Supplies","invoice_number":"INV-773","date":"2026-03-23","due_date":null,"currency":"EUR","subtotal":845.5,"tax":null,"total":845.5,"line_items":[{"description":"Sensor","quantity":5,"unit_price":169.1}]}
```

## Model Output (Incorrect)
```text
{"vendor":"Apex Supplies","invoice_number":"INV-773","date":"2026-03-23","due_date":null,"currency":"EUR","subtotal":845.5,"tax":0,"total":845.5,"line_items":[{"description":"Sensor","quantity":5,"unit_price":169.1}],"discount":20}
```

## What Went Wrong
Hallucinated unsupported key discount and forced tax=0 instead of null.

## Why It Likely Failed
Examples with missing tax may have been too correlated with optional discount-like language.

## Data-Centric Fix Proposal
Add 6 missing-tax invoices with explicit rule demonstrations: unknown tax => null and no extra keys.
