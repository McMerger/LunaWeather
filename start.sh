#!/bin/bash

# LunaWeather Local Development Startup Script
# Starts both backend and frontend for local development

echo "🌙 LunaWeather Local Development"
echo "=================================="
echo ""

# Check if we're in the right directory
if [ ! -f "package.json" ] || [ ! -f "build.gradle.kts" ]; then
    echo "❌ Error: Not in project root directory"
    echo "Please run this script from the LunaWeather project root"
    exit 1
fi

# Check if .env file exists
if [ ! -f ".env" ]; then
    echo "⚠️  Warning: .env file not found"
    echo "Creating .env from .env.example..."
    if [ -f ".env.example" ]; then
        cp .env.example .env
        echo "✅ Created .env file. Please configure if needed."
    else
        echo "❌ Error: .env.example not found"
        exit 1
    fi
fi

echo "📦 Starting Backend Server..."
echo ""

# Start backend in background
./run-backend.sh &
BACKEND_PID=$!

# Function to cleanup on exit
cleanup() {
    echo ""
    echo "🛑 Shutting down servers..."
    kill $BACKEND_PID 2>/dev/null
    echo "✅ Cleanup complete"
    exit 0
}

# Trap Ctrl+C and other termination signals
trap cleanup SIGINT SIGTERM

# Wait for backend to be ready
echo "⏳ Waiting for backend to start..."
for i in {1..30}; do
    if curl -s http://localhost:8080/weather?city=London > /dev/null 2>&1; then
        echo "✅ Backend is ready!"
        break
    fi
    if [ $i -eq 30 ]; then
        echo "❌ Backend failed to start in time"
        kill $BACKEND_PID 2>/dev/null
        exit 1
    fi
    sleep 2
done

echo ""
echo "🎨 Starting Frontend Server..."
echo ""

# Start frontend
npm run dev

# If frontend exits, cleanup backend
cleanup
