# Failure 01

## Source Document Text
```text
Document type: invoice
Complex layout with compressed key/value rows, mixed delimiters, and OCR noise token set #1.
```

## Expected JSON
```json
{"vendor":"Apex Supplies","invoice_number":"INV-771","date":"2026-03-21","due_date":null,"currency":"EUR","subtotal":845.5,"tax":null,"total":845.5,"line_items":[{"description":"Sensor","quantity":5,"unit_price":169.1}]}
```

## Model Output (Incorrect)
```text
```json {"vendor":"Apex Supplies","total":845.5} ```
```

## What Went Wrong
Returned markdown fence wrapper and partial schema; parse pipeline rejected output.

## Why It Likely Failed
Training set underrepresented OCR-noisy invoices with compact table/footer collisions.

## Data-Centric Fix Proposal
Add 8 invoice examples containing code-fence-like artifacts in OCR text but target output strictly plain JSON.
