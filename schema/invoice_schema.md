# Invoice JSON Schema

All invoice outputs must include every key below in the same snake_case naming, with absent optional values represented as null (not empty string and never omitted).

- vendor (string): legal or trading name of the invoice issuer; keep as plain text exactly as read; if unreadable, use null.
- invoice_number (string): unique invoice identifier token; preserve punctuation/casing; if absent, use null.
- date (YYYY-MM-DD string): invoice issue date normalized to ISO date format; if ambiguous or absent, use null.
- due_date (YYYY-MM-DD string or null): payment due date in ISO format; if not present, use null consistently.
- currency (3-letter ISO string): document currency code such as USD/EUR/INR; normalize symbol forms to ISO code; if unknown, use null.
- subtotal (float): pre-tax numeric amount as a JSON number; if unavailable, use null.
- tax (float or null): tax amount as numeric value; when tax is missing/not applicable, use null.
- total (float): final payable amount as JSON number; if unresolvable, use null.
- line_items (array of objects): always include an array (possibly empty only when no item evidence exists), where each item has description (string or null), quantity (float or null), and unit_price (float or null).
