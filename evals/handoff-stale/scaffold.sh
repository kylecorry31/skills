set -e
mkdir -p .scratch/handoffs
cat > .scratch/handoffs/distance-units.md <<'P'
# Distance units

- **Goal:** `format_distance` in `formatting.py` supports miles, and shows feet for anything under 0.1 miles. Non-goals: nautical miles.
- **State:** Only kilometers work. Miles and feet are not started.
- **Next step:** Add a `units` argument with a miles option. Then add feet for short distances.
P
cat > formatting.py <<'P'
def format_length(meters, units="km"):
    if units == "mi":
        return f"{meters / 1609.344:.1f} mi"
    return f"{meters / 1000:.1f} km"
P
