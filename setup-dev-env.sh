#!/bin/bash
# =============================================
# DevOps Lab 2 — Automation Setup Script
# =============================================
set -e

echo "========================================="
echo "  DevOps Lab 2 — Auto Environment Setup"
echo "========================================="
echo ""

echo "[1/4] Checking prerequisites..."
command -v git &>/dev/null && echo "  [OK] Git: $(git --version)" || echo "  [ERR] Git not found"
command -v node &>/dev/null && echo "  [OK] Node.js: $(node --version)" || echo "  [WARN] Node.js not found"

echo "[2/4] Creating project structure..."
mkdir -p src tests docs
echo "  [OK] Created: src/ tests/ docs/"

echo "[3/4] Initializing Git repository..."
if [ ! -d ".git" ]; then
    git init
    echo "  [OK] Git initialized"
else
    echo "  [INFO] Git already initialized"
fi

echo "[4/4] Generating config files..."
cat > .gitignore << 'EOF'
node_modules/
.env
*.log
.DS_Store
dist/
.vscode/
EOF
echo "  [OK] .gitignore created"

echo ""
echo "========================================="
echo "  [OK] SETUP COMPLETE! (Time: ${SECONDS}s)"
echo "========================================="
echo "Project is ready at: $(pwd)"
