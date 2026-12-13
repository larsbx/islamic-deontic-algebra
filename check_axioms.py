"""Check exactly the facade's named local proof endpoints, not all upstream logs."""
import re
import sys
from pathlib import Path

names = {
    "meet_reused", "omission_reused", "conflict_not_default",
    "missing_not_permitted", "suspension_not_permitted",
    "missing_distinct_from_explicit_permission", "valid_ref_shape_only",
    "malformed_digest_rejected", "out_of_range_passage_rejected",
}
allowed = {"propext", "Quot.sound"}
text = Path(sys.argv[1]).read_text()
seen = set()
for name, axioms in re.findall(
    r"'IDAReuseChecks\.(\w+)' (?:does not depend on any axioms|depends on axioms: \[([^\]]*)\])",
    text,
):
    if name in seen:
        raise SystemExit(f"Duplicate axiom receipt: {name}")
    seen.add(name)
    unexpected = {a.strip() for a in axioms.split(",") if a.strip()} - allowed
    if unexpected:
        raise SystemExit(f"{name}: forbidden axioms {unexpected}")
if names != seen:
    raise SystemExit(f"Incomplete endpoints: missing={names - seen}, extra={seen - names}")
print(f"Audited {len(names)} scoped Lean endpoints; no sorryAx, Classical.choice or native-decide axiom.")
