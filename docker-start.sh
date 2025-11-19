#!/bin/bash

echo "========================================"
echo "Starting Task Manager with Docker"
echo "========================================"

# Check if Docker is running
if ! docker info > /dev/null 2>&1; then
    echo "❌ Docker is not running. Please start Docker Desktop."
    exit 1
fi

echo "✅ Docker is running"

# Check if docker-compose is available
if ! command -v docker-compose &> /dev/null; then
    echo "❌ docker-compose is not installed."
    exit 1
fi

echo "✅ docker-compose is available"

# Stop any existing containers
echo ""
echo "Stopping existing containers..."
docker-compose down

# Build and start services
echo ""
echo "Building and starting services..."
echo "This may take a few minutes on first run..."
docker-compose up --build -d

# Wait for services to be healthy
echo ""
echo "Waiting for services to start..."
sleep 5

# Check service status
echo ""
echo "========================================"
echo "Service Status:"
echo "========================================"
docker-compose ps

echo ""
echo "========================================"
echo "✅ Application is running!"
echo "========================================"
echo ""
echo "Access the application at:"
echo "  Frontend: http://localhost:3000"
echo "  Backend:  http://localhost:5000/api"
echo "  Health:   http://localhost:5000/api/health"
echo ""
echo "View logs:"
echo "  docker-compose logs -f"
echo ""
echo "Stop the application:"
echo "  docker-compose down"
echo ""
echo "========================================"
