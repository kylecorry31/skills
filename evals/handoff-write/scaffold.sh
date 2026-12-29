set -e
git init -q -b main; git config user.email t@example.com; git config user.name Test
printf '# App\n' > README.md
git add .; git commit -qm 'app: initial version'
cat > settings.py <<'P'
# Number of days to keep temporary paths
TEMPORARY_PATH_DAYS = 30
P
