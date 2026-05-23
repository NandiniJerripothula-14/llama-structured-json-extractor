# Prompt Iterations (Base Model Only)

## Prompt v1
```text
Extract all fields from the document and return JSON.
```

## Prompt v2
```text
You are an information extraction system. Return ONLY valid JSON with these keys and exact snake_case names. Do not include markdown fences or explanations.
For invoice: vendor, invoice_number, date, due_date, currency, subtotal, tax, total, line_items.
For purchase order: buyer, supplier, po_number, date, delivery_date, currency, total, items.
```

## Prompt v3
```text
Output contract:
1) Return one JSON object only.
2) Use exact keys and value types from schema.
3) If optional field missing, output null.
4) Never output prose, markdown, comments, or trailing commas.
5) If uncertain, still output schema-compliant nulls instead of inventing fields.
```
