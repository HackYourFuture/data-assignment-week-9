#!/usr/bin/env bash
set -euo pipefail

# Week 9 is a SQL assignment, graded by teacher review against the rubric.
# This auto-grade is a COMPLETENESS smoke check only: it confirms every required
# deliverable exists, is non-empty, and has had its TODO placeholders filled in.
# It does NOT run SQL against a database, and it is NOT the final grade.
#
# The tool runs this script from the .hyf working directory and reads .hyf/score.json,
# so we resolve the repo root explicitly and write score.json next to this script.

HERE="$(cd "$(dirname "$0")" && pwd)"
ROOT="$(cd "$HERE/.." && pwd)"
score=0

# A deliverable counts as "done" only when it exists, is non-empty, and has no TODO left.
# This is what makes the untouched scaffold score 0: every starter file is full of TODOs.
done_file() {
  local f="$ROOT/$1"
  [ -s "$f" ] && ! grep -qiE "todo" "$f"
}

# Task 1 (20): validation_queries.sql filled, with the expected check patterns.
if done_file validation_queries.sql; then
  score=$((score + 8))
  grep -qiE "having[[:space:]]+count" "$ROOT/validation_queries.sql" && score=$((score + 4))
  grep -qiE "is[[:space:]]+null"      "$ROOT/validation_queries.sql" && score=$((score + 4))
  grep -qiE "min\(|max\("             "$ROOT/validation_queries.sql" && score=$((score + 4))
fi

# Task 2 (30): schema_setup.sql creates both views and references fares.
if done_file schema_setup.sql; then
  score=$((score + 6))
  grep -qiE "view[[:space:]]+vw_dim_zones"  "$ROOT/schema_setup.sql" && score=$((score + 8))
  grep -qiE "view[[:space:]]+vw_fact_trips" "$ROOT/schema_setup.sql" && score=$((score + 8))
  grep -qiE "fare_amount" "$ROOT/schema_setup.sql" && score=$((score + 8))
fi

# Task 3 (20): data_dictionary.md filled and states a grain.
if done_file data_dictionary.md; then
  score=$((score + 14))
  grep -qiE "grain" "$ROOT/data_dictionary.md" && score=$((score + 6))
fi

# Task 4 (20): verification_results.sql filled + borough screenshot present.
if done_file verification_results.sql; then
  score=$((score + 10))
  grep -qiE "borough" "$ROOT/verification_results.sql" && score=$((score + 5))
fi
[ -f "$ROOT/assets/borough_count.png" ] && score=$((score + 5))

# Task 5 (10): AI_ASSIST.md filled.
if done_file AI_ASSIST.md; then
  score=$((score + 10))
fi

[ "$score" -gt 100 ] && score=100
if [ "$score" -ge 60 ]; then pass=true; else pass=false; fi

cat > "$HERE/score.json" <<EOF
{
  "score": ${score},
  "pass": ${pass},
  "passingScore": 60
}
EOF

echo "Completeness score: ${score}/100 (pass=${pass}). Final grade is teacher review against the rubric."
