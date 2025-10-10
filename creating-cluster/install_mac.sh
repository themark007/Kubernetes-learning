#!/bin/bash
set -e  # Exit immediately if a command exits with a non-zero status
set -o pipefail

echo "🚀 Starting installation of Docker, Kind, and kubectl on macOS (M1/M2)..."

# ----------------------------
# 1. Install Homebrew (if not installed)
# ----------------------------
if ! command -v brew &>/dev/null; then
  echo "📦 Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
  eval "$(/opt/homebrew/bin/brew shellenv)"
  echo "✅ Homebrew installed successfully."
else
  echo "✅ Homebrew is already installed."
fi

# ----------------------------
# 2. Install Docker
# ----------------------------
if ! command -v docker &>/dev/null; then
  echo "📦 Installing Docker Desktop..."
  brew install --cask docker
  echo "⚠️ Please launch Docker Desktop manually after installation (Applications folder)."
else
  echo "✅ Docker is already installed."
fi

# ----------------------------
# 3. Install Kind
# ----------------------------
if ! command -v kind &>/dev/null; then
  echo "📦 Installing Kind..."
  brew install kind
  echo "✅ Kind installed successfully."
else
  echo "✅ Kind is already installed."
fi

# ----------------------------
# 4. Install kubectl
# ----------------------------
if ! command -v kubectl &>/dev/null; then
  echo "📦 Installing kubectl (latest stable)..."
  brew install kubectl
  echo "✅ kubectl installed successfully."
else
  echo "✅ kubectl is already installed."
fi

# ----------------------------
# 5. Confirm Versions
# ----------------------------
echo
echo "🔍 Installed Versions:"
docker --version || echo "⚠️ Docker not running yet (open Docker Desktop)."
kind --version
kubectl version --client --output=yaml

echo
echo "🎉 Docker, Kind, and kubectl installation complete for macOS (M1/M2)!"

