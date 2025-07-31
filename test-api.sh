#!/bin/bash

echo "🏰 Disney Backend Spring - API Test 🏰"
echo "======================================="

BASE_URL="http://localhost:8080"

echo "📋 Testing Health Check API..."
echo "GET $BASE_URL/api/v1/health"
echo ""

# Test health endpoint using Python instead of curl
python3 -c "
import urllib.request
import json

try:
    with urllib.request.urlopen('$BASE_URL/api/v1/health') as response:
        data = json.loads(response.read().decode())
        print('✅ Health Check: SUCCESS')
        print(f'   Status: {data.get(\"status\")}')
        print(f'   Service: {data.get(\"service\")}')
        print(f'   Version: {data.get(\"version\")}')
        print(f'   Timestamp: {data.get(\"timestamp\")}')
except Exception as e:
    print(f'❌ Health Check: FAILED - {e}')
"

echo ""
echo "📋 Testing Hello API..."
echo "GET $BASE_URL/api/v1/hello"
echo ""

# Test hello endpoint
python3 -c "
import urllib.request
import json

try:
    with urllib.request.urlopen('$BASE_URL/api/v1/hello') as response:
        data = json.loads(response.read().decode())
        print('✅ Hello API: SUCCESS')
        print(f'   Message: {data.get(\"message\")}')
        print(f'   Emoji: {data.get(\"emoji\")}')
except Exception as e:
    print(f'❌ Hello API: FAILED - {e}')
"

echo ""
echo "📋 Testing Hello API with parameter..."
echo "GET $BASE_URL/api/v1/hello?name=ディズニー"
echo ""

# Test hello endpoint with parameter
python3 -c "
import urllib.request
import json
from urllib.parse import urlencode

try:
    params = urlencode({'name': 'ディズニー'})
    with urllib.request.urlopen(f'$BASE_URL/api/v1/hello?{params}') as response:
        data = json.loads(response.read().decode())
        print('✅ Hello API (with param): SUCCESS')
        print(f'   Message: {data.get(\"message\")}')
        print(f'   Emoji: {data.get(\"emoji\")}')
except Exception as e:
    print(f'❌ Hello API (with param): FAILED - {e}')
"

echo ""
echo "🔍 Checking container logs..."
docker compose logs --tail=10 backend

echo ""
echo "🎉 API Test Complete!"
