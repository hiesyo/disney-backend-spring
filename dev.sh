#!/bin/bash

echo "🏰 Disney Backend Spring - Development Start 🏰"
echo "=============================================="

# Docker Composeでサービスを起動
echo "📦 Starting Docker services..."
docker-compose up -d

# ログを表示
echo "📋 Showing logs..."
docker-compose logs -f backend
