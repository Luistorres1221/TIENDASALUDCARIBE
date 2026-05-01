#!/bin/bash
# Script de instalación y desarrollo

echo "================================"
echo "SaludCaribe Shop - Setup Script"
echo "================================"
echo ""

# Instalar dependencias del frontend
echo "📦 Instalando dependencias del frontend..."
cd frontend
npm install
cd ..

# Instalar dependencias del backend
echo "📦 Instalando dependencias del backend..."
cd backend
npm install
cd ..

echo ""
echo "✅ Instalación completada!"
echo ""
echo "Para desarrollo:"
echo "  Frontend: cd frontend && npm run dev"
echo "  Backend:  cd backend && npm run dev"
echo ""
echo "Para build:"
echo "  npm run build"
