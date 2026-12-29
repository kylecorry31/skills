set -e
cat > hillshade.py <<'P'
import math

AZIMUTH = 315  # degrees clockwise from north
ALTITUDE = 45  # degrees above the horizon


def hillshade(slope, aspect):
    """Return brightness from 0 to 255. Slope and aspect are in degrees."""
    zenith = math.radians(90 - ALTITUDE)
    slope = math.radians(slope)
    difference = math.radians(AZIMUTH - aspect)
    light = math.cos(zenith) * math.cos(slope) + math.sin(zenith) * math.sin(slope) * math.cos(difference)
    return max(0, round(255 * light))
P
