-- ocr_table_validator.lua
-- Deterministic row and column checksum validator for OCR-extracted Excel/CSV tables.

local M = {}

--- Parse OCR-extracted currency text (handles $, commas, and parenthesized negatives).
function M.parse_cents(raw)
  if raw == nil then return 0 end
  local s = tostring(raw):gsub("^%s+", ""):gsub("%s+$", "")
  if s == "" or s == "-" then return 0 end
  local neg = false
  if s:sub(1, 1) == "(" and s:sub(-1) == ")" then
    neg = true
    s = s:sub(2, -2)
  elseif s:sub(1, 1) == "-" then
    neg = true
    s = s:sub(2)
  end
  s = s:gsub("[%$,%s]", "")
  local n = tonumber(s)
  if not n then return nil, "invalid_number" end
  local cents = math.floor(n * 100 + 0.5)
  return neg and -cents or cents
end

--- Verify that total debits equal total credits within tolerance (default 1 cent).
function M.verify_trial_balance(rows, tolerance_cents)
  tolerance_cents = tolerance_cents or 1
  local debit_sum, credit_sum = 0, 0
  for i, r in ipairs(rows) do
    local d, err_d = M.parse_cents(r.debit)
    local c, err_c = M.parse_cents(r.credit)
    if err_d or err_c then
      return false, string.format("row %d parse error", i)
    end
    debit_sum = debit_sum + d
    credit_sum = credit_sum + c
  end
  local delta = math.abs(debit_sum - credit_sum)
  return delta <= tolerance_cents, delta
end

return M
