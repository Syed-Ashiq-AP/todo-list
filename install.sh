#!/bin/bash

# Installation and Setup Script for macOS/Linux

echo "========================================"
echo "Task Manager - Installation Script"
echo "========================================"
echo ""

# Check if Node.js is installed
echo "Checking prerequisites..."
if command -v node &> /dev/null; then
    NODE_VERSION=$(node --version)
    echo "✓ Node.js is installed: $NODE_VERSION"
else
    echo "✗ Node.js is not installed. Please install Node.js from https://nodejs.org/"
    exit 1
fi

# Check if npm is installed
if command -v npm &> /dev/null; then
    NPM_VERSION=$(npm --version)
    echo "✓ npm is installed: $NPM_VERSION"
else
    echo "✗ npm is not installed"
    exit 1
fi

echo ""
echo "========================================"
echo "Installing Backend Dependencies"
echo "========================================"

cd backend

if [ -d "node_modules" ]; then
    echo "node_modules already exists. Skipping installation."
else
    echo "Installing backend packages..."
    npm install
    if [ $? -eq 0 ]; then
        echo "✓ Backend dependencies installed successfully"
    else
        echo "✗ Backend installation failed"
        cd ..
        exit 1
    fi
fi

cd ..

echo ""
echo "========================================"
echo "Installing Frontend Dependencies"
echo "========================================"

cd frontend

if [ -d "node_modules" ]; then
    echo "node_modules already exists. Skipping installation."
else
    echo "Installing frontend packages..."
    npm install
    if [ $? -eq 0 ]; then
        echo "✓ Frontend dependencies installed successfully"
    else
        echo "✗ Frontend installation failed"
        cd ..
        exit 1
    fi
fi

cd ..

echo ""
echo "========================================"
echo "Installation Complete!"
echo "========================================"
echo ""

echo "Next Steps:"
echo ""
echo "1. Set up MongoDB:"
echo "   - Install MongoDB locally OR use MongoDB Atlas (cloud)"
echo ""
echo "2. Configure environment variables:"
echo "   - Backend: Update backend/.env with your MongoDB URI"
echo "   - Frontend: Update frontend/.env.local (already configured)"
echo ""
echo "3. Start the servers:"
echo ""
echo "   Backend (in a new terminal):"
echo "   cd backend"
echo "   npm run dev"
echo ""
echo "   Frontend (in another new terminal):"
echo "   cd frontend"
echo "   npm run dev"
echo ""
echo "4. Open your browser:"
echo "   http://localhost:3000"
echo ""
echo "========================================"
echo ""
echo "For detailed instructions, see QUICK_START.md"
echo ""
