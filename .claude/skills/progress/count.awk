# Counts PROGRESS.md items by status. Skipped [-] items leave the total.
/^\*\*Current focus:\*\*/ { focus = $0; gsub(/\*\*/, "", focus) }
/^## Ch / { ch = $3 + 0; if (ch > last) last = ch }
/^## Log/ { ch = 0 }
ch && /^- \[.\] (Ex |program )/ {
	s = substr($0, 4, 1)
	k = ($0 ~ /^- \[.\] Ex /) ? "ex" : "pg"
	if (s == "-") { skip[k]++; next }
	total[k]++; chtotal[ch, k]++
	if (s == "x") { done[k]++; chdone[ch, k]++ }
	if (s == "~") wip[k]++
	if (s == "?") review[k]++
}
function line(label, k) {
	printf "%s: %d/%d done (%.1f%%), %d in progress, %d need review, %d skipped\n", label,
		done[k], total[k], total[k] ? 100 * done[k] / total[k] : 0, wip[k], review[k], skip[k]
}
END {
	print focus
	line("Exercises", "ex")
	line("Programs", "pg")
	print "Chapter | Exercises | Programs"
	for (c = 1; c <= last; c++)
		printf "%d | %d/%d | %d/%d\n", c, chdone[c, "ex"], chtotal[c, "ex"], chdone[c, "pg"], chtotal[c, "pg"]
}
