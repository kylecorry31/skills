set -e
git init -q -b main; git config user.email t@example.com; git config user.name Test
printf 'def tools():\n    return ["Weather", "Tides"]\n' > app.py; printf '# App\n' > README.md
git add .; git commit -qm 'app: initial version'
printf 'from pollen import season_start\n\n\ndef tools():\n    return ["Weather", "Tides", "Pollen"]\n' > app.py
printf 'def season_start(temperatures, target=150):\n    total = 0\n    for day, celsius in enumerate(temperatures):\n        total += max(0, celsius - 5)\n        if total >= target:\n            return day\n    return None\n' > pollen.py
printf '# App\n\nTools for hiking.\n' > README.md
