#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
SANDBOX_DIR="${REPO_ROOT}/sandbox"

echo "Resetting sandbox at: ${SANDBOX_DIR}"
rm -rf "${SANDBOX_DIR}"

mkdir -p "${SANDBOX_DIR}/"{logs,data,projects,backup,archive,workspace,results,scripts}

cat > "${SANDBOX_DIR}/logs/app.log" <<'EOF'
2026-06-01T09:00:10Z INFO service boot complete
2026-06-01T09:04:22Z WARN cache miss for user_id=1002
2026-06-01T09:06:01Z INFO login success user=alex
2026-06-01T09:11:48Z ERROR db timeout on query users_by_region
2026-06-01T09:12:11Z INFO retry succeeded for request_id=req-12
2026-06-01T09:20:41Z WARN latency high endpoint=/reports
2026-06-01T09:22:05Z ERROR upstream payment API unavailable
2026-06-01T09:23:12Z INFO login success user=sam
2026-06-01T09:26:44Z WARN cache miss for user_id=1011
2026-06-01T09:30:05Z ERROR db timeout on query invoice_summary
EOF

cat > "${SANDBOX_DIR}/logs/auth.log" <<'EOF'
2026-06-01T08:58:00Z auth INFO login success user=alex
2026-06-01T09:01:17Z auth WARN failed login user=guest reason=bad_password
2026-06-01T09:03:44Z auth WARN failed login user=guest reason=bad_password
2026-06-01T09:09:03Z auth INFO login success user=sam
2026-06-01T09:18:45Z auth WARN failed login user=ops reason=expired_password
EOF

cat > "${SANDBOX_DIR}/data/users.txt" <<'EOF'
alex
sam
ravi
alex
guest
sam
meera
EOF

cat > "${SANDBOX_DIR}/projects/alpha.txt" <<'EOF'
Alpha project checklist
EOF

cat > "${SANDBOX_DIR}/projects/beta.txt" <<'EOF'
Beta project checklist
EOF

cat > "${SANDBOX_DIR}/projects/notes.md" <<'EOF'
# Notes
Project notes placeholder.
EOF

cat > "${SANDBOX_DIR}/scripts/deploy.sh" <<'EOF'
#!/usr/bin/env bash
echo "Deploy placeholder"
EOF

chmod 644 "${SANDBOX_DIR}/scripts/deploy.sh"

# Reset learner progress markers.
rm -f "${REPO_ROOT}/.orientation_done" "${REPO_ROOT}/.module01_done" "${REPO_ROOT}/.module02_done"

echo "Sandbox reset complete."
