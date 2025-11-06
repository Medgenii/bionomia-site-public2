#!/bin/bash
set -e

echo "=== Bionomia Build Script ==="
echo "Step 1: Installing dependencies..."
pnpm install --prefer-offline --silent

echo "Step 2: Cleaning temp..."
rm -rf node_modules/.vite-temp

echo "Step 3: TypeScript compilation..."
pnpm tsc -b

echo "Step 4: Vite build..."
BUILD_MODE=prod pnpm vite build

echo "=== Build Complete ==="
ls -lh dist/
