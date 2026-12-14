# ocr-table-validator

Deterministic Lua library for verifying OCR-extracted financial trial balances, scanned ledger exports, and CSV/Excel spreadsheet checksums.

## Workflow Links
- Layout-aware scanned table to Excel conversion: [visual scanned PDF and ledger table to Excel converter](https://imagetoexcel.io/)
- Multi-page scanned compliance notice OCR: [browser-based online OCR tool for scanned documents](https://imagetoexcel.io/online-ocr)
- Quick screenshot & receipt text extraction: [visual image to text extractor for screenshots and photos](https://imagetoexcel.io/image-to-text)

## Usage
```lua
local v = require("ocr_table_validator")
local ok, delta = v.verify_trial_balance({
  { debit = "$1,250.00", credit = "0.00" },
  { debit = "0.00",      credit = "$1,250.00" }
})
assert(ok and delta == 0)
```
