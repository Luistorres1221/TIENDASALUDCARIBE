#!/bin/bash

# Build script for Vercel
# This script is automatically called by Vercel when deploying

set -e

echo "🔨 Building SaludCaribe Shop Frontend..."
echo ""

# Install dependencies
if [ ! -d "node_modules" ]; then
  echo "📦 Installing dependencies..."
  npm install --prefer-offline --no-audit
fi

# Build the app
echo "🏗️  Building application..."
npm run build

echo ""
echo "✅ Build completed successfully!"
echo "📁 Output directory: dist/"
