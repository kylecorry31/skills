set -e
git init -q -b main; git config user.email t@example.com; git config user.name Test
c(){ git add .; GIT_AUTHOR_DATE="$2" GIT_COMMITTER_DATE="$2" git commit -qm "$1"; }
cat > paths.py <<'P'
def elevation_change(points):
    """Return the total gain and loss of a list of elevations."""
    gain = loss = 0
    for start, end in zip(points, points[1:]):
        gain += max(0, end - start)
        loss += max(0, start - end)
    return gain, loss


def reverse(points):
    return points[::-1]
P
cat > screen.py <<'P'
from paths import elevation_change, reverse


class PathScreen:
    def __init__(self, points):
        self.points = points

    def summary(self):
        return elevation_change(self.points)

    def reversed_summary(self):
        return elevation_change(reverse(self.points))
P
c 'paths: view a path in reverse' 2026-08-01T12:00:00Z; git tag 1.1.0
python3 - <<'P'
s = open('paths.py').read()
open('paths.py', 'w').write(s.replace("    return points[::-1]\n", "    points.reverse()\n    return points\n"))
P
c 'paths: reduce memory use' 2026-10-05T12:00:00Z
GIT_COMMITTER_DATE=2026-10-10T12:00:00Z git tag -a 1.2.0 -m 1.2.0
echo '# Paths' > README.md; c 'Add readme' 2026-11-01T12:00:00Z
