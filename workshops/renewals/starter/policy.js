function statusFor(expiry, snapshot) {
  return expiry && expiry < snapshot ? "Expired" : "Current"
}

function visibleRecords(rows, snapshot, remindersOnly) {
  return rows.filter(row => !remindersOnly || statusFor(row.expiry, snapshot) === "Expired")
}
