# Purchase Order JSON Schema

All purchase-order outputs must include every key below in the same snake_case naming, with absent optional values represented as null (not empty string and never omitted).

- buyer (string): purchasing organization/entity placing the order; preserve source text label value; if absent, use null.
- supplier (string): seller/vendor fulfilling the order; preserve source value; if absent, use null.
- po_number (string): purchase order identifier token; preserve formatting; if absent, use null.
- date (YYYY-MM-DD string): PO creation date normalized to ISO format; if not parseable, use null.
- delivery_date (YYYY-MM-DD string or null): requested/committed delivery date normalized to ISO format; if missing, use null.
- currency (3-letter ISO string): transaction currency code; normalize symbols to ISO where possible; if unknown, use null.
- total (float): overall PO amount as JSON number; if unavailable, use null.
- items (array of objects): always include an items array, where each item has item_name (string or null), quantity (float or null), and unit_price (float or null).
