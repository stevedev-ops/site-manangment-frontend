#!/bin/bash

# Construction Site Management System - Setup Script

echo "🏗️  Construction Site Management System - Setup"
echo "================================================"
echo ""

# Colors
GREEN='\033[0.32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Check if PostgreSQL is installed
echo "Checking PostgreSQL installation..."
if command -v psql &> /dev/null; then
    echo -e "${GREEN}✓${NC} PostgreSQL is installed"
else
    echo -e "${RED}✗${NC} PostgreSQL is not installed"
    echo ""
    echo "Please install PostgreSQL:"
    echo "  Ubuntu/Debian: sudo apt-get install postgresql postgresql-contrib"
    echo "  macOS: brew install postgresql"
    echo "  After installation, start PostgreSQL and run this script again."
    exit 1
fi

# Create database
echo ""
echo "Creating database..."
createdb construction_db 2>/dev/null && echo -e "${GREEN}✓${NC} Database 'construction_db' created" || echo -e "${YELLOW}!${NC} Database may already exist (this is OK if upgrading)"

# Backend setup
echo ""
echo "Setting up backend..."
cd backend

if [ ! -f ".env" ]; then
    echo "Creating .env file from template..."
    cp .env.example .env
    echo -e "${YELLOW}!${NC} Please edit backend/.env and configure your database credentials!"
fi

if [ ! -d "node_modules" ]; then
    echo "Installing backend dependencies..."
    npm install
fi

echo "Generating Prisma client..."
npm run prisma:generate

echo ""
read -p "Run database migrations now? (y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    npm run prisma:migrate
fi

cd ..

# Frontend setup
echo ""
echo "Setting up frontend..."
cd frontend

if [ ! -f ".env" ]; then
    echo "Creating .env from template..."
    cp .env.example .env
fi

if [ ! -d "node_modules" ]; then
    echo "Installing frontend dependencies..."
    npm install
fi

cd ..

echo ""
echo -e "${GREEN}✓${NC} Setup complete!"
echo ""
echo "Next steps:"
echo "  1. Edit backend/.env with your database credentials"
echo "  2. Run migrations: cd backend && npm run prisma:migrate"
echo "  3. Start backend: cd backend && npm run dev"
echo "  4. In another terminal, start frontend: cd frontend && npm run dev"
echo ""
echo "Access the application at: http://localhost:3000"
