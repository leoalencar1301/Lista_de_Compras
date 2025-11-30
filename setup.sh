#!/bin/bash

# 🛒 Lista de Compras - Script de Setup
# Execute: chmod +x setup.sh && ./setup.sh

echo "🛒 Lista de Compras - Setup"
echo "=========================="
echo ""

# Verificar Node.js
if ! command -v node &> /dev/null; then
    echo "❌ Node.js não encontrado!"
    echo "   Instale em: https://nodejs.org"
    exit 1
fi

NODE_VERSION=$(node -v | cut -d'v' -f2 | cut -d'.' -f1)
if [ "$NODE_VERSION" -lt 18 ]; then
    echo "❌ Node.js versão 18+ necessária (você tem v$NODE_VERSION)"
    exit 1
fi

echo "✅ Node.js $(node -v)"

# Verificar npm
if ! command -v npm &> /dev/null; then
    echo "❌ npm não encontrado!"
    exit 1
fi

echo "✅ npm $(npm -v)"
echo ""

# Instalar dependências
echo "📦 Instalando dependências..."
npm install

if [ $? -ne 0 ]; then
    echo "❌ Erro ao instalar dependências"
    exit 1
fi

echo ""
echo "✅ Dependências instaladas!"
echo ""

# Build do projeto
echo "🔨 Fazendo build do projeto..."
npm run build

if [ $? -ne 0 ]; then
    echo "❌ Erro no build"
    exit 1
fi

echo ""
echo "✅ Build concluído!"
echo ""

# Verificar se tem Android Studio
echo "📱 Verificando Android Studio..."
if command -v studio &> /dev/null || [ -d "/Applications/Android Studio.app" ] || [ -d "$HOME/android-studio" ]; then
    echo "✅ Android Studio encontrado"
    
    echo ""
    echo "🤖 Configurando Android..."
    
    # Inicializar Capacitor se necessário
    if [ ! -f "android/build.gradle" ]; then
        echo "   Adicionando plataforma Android..."
        npx cap add android
    fi
    
    # Sincronizar
    npx cap sync android
    
    echo ""
    echo "✅ Android configurado!"
    echo ""
    echo "📌 Para abrir no Android Studio, execute:"
    echo "   npx cap open android"
else
    echo "⚠️  Android Studio não encontrado"
    echo "   Instale em: https://developer.android.com/studio"
    echo "   Depois execute: npx cap add android && npx cap sync android"
fi

echo ""
echo "================================"
echo "🎉 Setup concluído!"
echo "================================"
echo ""
echo "📌 Comandos úteis:"
echo ""
echo "   npm run dev          → Servidor de desenvolvimento"
echo "   npm run build        → Build de produção"
echo "   npx cap sync android → Sincronizar com Android"
echo "   npx cap open android → Abrir Android Studio"
echo ""
echo "📖 Leia docs/PLAY_STORE_GUIDE.md para publicar na Play Store"
echo ""
