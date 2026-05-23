# Failure 02

## Source Document Text
```text
Document type: invoice
Complex layout with compressed key/value rows, mixed delimiters, and OCR noise token set #2.
```

## Expected JSON
```json
{"vendor":"Apex Supplies","invoice_number":"INV-772","date":"2026-03-22","due_date":null,"currency":"EUR","subtotal":845.5,"tax":null,"total":845.5,"line_items":[{"description":"Sensor","quantity":5,"unit_price":169.1}]}
```

## Model Output (Incorrect)
```text
{"vendor":"Apex Supplies","invoice_number":"INV-772","date":"2026-03-22","dueDate":null,"currency":"EUR","subtotal":"845.5","tax":null,"total":845.5,"line_items":[]}
```

## What Went Wrong
Used wrong key name dueDate and string type for subtotal instead of float.

## Why It Likely Failed
Insufficient negative examples for camelCase key variants and type coercion failures.

## Data-Centric Fix Proposal
Add 10 counterexamples explicitly mapping dueDate/due-date source text to due_date float-typed schema outputs.
