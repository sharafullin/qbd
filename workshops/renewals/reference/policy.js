function statusFor(expiry, snapshot) {
  if (!expiry) return "Needs review"
  const days = (Date.parse(expiry) - Date.parse(snapshot)) / 86400000
  if (!Number.isFinite(days)) return "Needs review"
  if (days < 0) return "Expired"
  return days <= 30 ? "Due soon" : "Current"
}

function visibleRecords(rows, snapshot, remindersOnly) {
  if (!remindersOnly) return rows.slice()
  return rows.filter(row => ["Expired", "Due soon"].includes(statusFor(row.expiry, snapshot)))
    .sort((a, b) => a.expiry.localeCompare(b.expiry) || a.id.localeCompare(b.id))
}
