#!/usr/bin/env bash
set -euo pipefail

: "${REPO_URL:?Set REPO_URL (e.g. https://github.com/user/repo.git)}"
BRANCH="${BRANCH:-main}"
# Co přesně spustit (přepiš dle projektu): pytest, uv run pytest, make test, atd.
TEST_CMD="${TEST_CMD:-uv run -m pytest -q}"

# Kvůli opakovaným runům v jednom containeru (neobvyklé) smažeme workspace
rm -rf /tmp/repo
mkdir -p /tmp/repo

echo "==> Cloning: $REPO_URL"
git clone --depth 1 --branch "$BRANCH" "$REPO_URL" /tmp/repo
cd /tmp/repo

echo "==> Checked out branch: $BRANCH"
echo "==> Commit:"
git rev-parse HEAD

# Pokud má projekt uv.lock/pyproject.toml, uv to využije.
# Když ne, pořád můžeš použít TEST_CMD třeba "python3 -m pytest"
echo "==> Running tests: $TEST_CMD"
set +e
bash -lc "$TEST_CMD"
status=$?
set -e

echo "==> Done. Exit code: $status"
exit "$status"

