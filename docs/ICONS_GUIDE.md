# 🎨 Guia de Criação de Ícones

Este guia explica como gerar todos os ícones necessários para publicar o app.

## 📁 Ícones Necessários

### Para PWA (public/)
- `icon-192.png` - 192x192 pixels
- `icon-512.png` - 512x512 pixels
- `apple-touch-icon.png` - 180x180 pixels
- `favicon.png` - 32x32 pixels

### Para Android (após cap add android)
```
android/app/src/main/res/
├── mipmap-mdpi/
│   ├── ic_launcher.png (48x48)
│   └── ic_launcher_round.png (48x48)
├── mipmap-hdpi/
│   ├── ic_launcher.png (72x72)
│   └── ic_launcher_round.png (72x72)
├── mipmap-xhdpi/
│   ├── ic_launcher.png (96x96)
│   └── ic_launcher_round.png (96x96)
├── mipmap-xxhdpi/
│   ├── ic_launcher.png (144x144)
│   └── ic_launcher_round.png (144x144)
├── mipmap-xxxhdpi/
│   ├── ic_launcher.png (192x192)
│   └── ic_launcher_round.png (192x192)
└── drawable/
    └── splash.png (1200x1200)
```

### Para Play Store
- `icon-512.png` - 512x512 (Ícone da loja)
- `feature-graphic.png` - 1024x500 (Banner promocional)
- Screenshots - 1080x1920 (mínimo 2)

---

## 🛠️ Opção 1: Ferramentas Online (Mais Fácil)

### A) Android Asset Studio (Recomendado)
1. Acesse: https://romannurik.github.io/AndroidAssetStudio/icons-launcher.html
2. Faça upload do `public/icon.svg` ou crie seu design
3. Configure:
   - Shape: Rounded Square
   - Background color: #2D5A3D
4. Clique em "Download"
5. Extraia e copie para `android/app/src/main/res/`

### B) Easy App Icon
1. Acesse: https://easyappicon.com
2. Faça upload de uma imagem 1024x1024
3. Selecione "Android"
4. Baixe e extraia

### C) App Icon Generator
1. Acesse: https://www.appicon.co
2. Faça upload da imagem
3. Baixe o pacote

---

## 🛠️ Opção 2: Android Studio (Mais Controle)

1. Abra o projeto Android no Android Studio:
   ```bash
   npx cap open android
   ```

2. Clique com botão direito em `res` → **New** → **Image Asset**

3. Configure:
   - **Icon Type:** Launcher Icons (Adaptive and Legacy)
   - **Name:** ic_launcher
   - **Foreground Layer:** Selecione sua imagem (1024x1024)
   - **Background Layer:** Color #2D5A3D
   - **Scaling:** Shrink to fit

4. Clique em **Next** → **Finish**

---

## 🛠️ Opção 3: Linha de Comando (ImageMagick)

Se você tem ImageMagick instalado:

```bash
# Instalar ImageMagick (se necessário)
# Mac: brew install imagemagick
# Ubuntu: sudo apt install imagemagick
# Windows: https://imagemagick.org/script/download.php

# Criar pasta de saída
mkdir -p icons

# Gerar ícones PWA
convert icon.svg -resize 192x192 icons/icon-192.png
convert icon.svg -resize 512x512 icons/icon-512.png
convert icon.svg -resize 180x180 icons/apple-touch-icon.png
convert icon.svg -resize 32x32 icons/favicon.png

# Gerar ícones Android
convert icon.svg -resize 48x48 icons/mdpi.png
convert icon.svg -resize 72x72 icons/hdpi.png
convert icon.svg -resize 96x96 icons/xhdpi.png
convert icon.svg -resize 144x144 icons/xxhdpi.png
convert icon.svg -resize 192x192 icons/xxxhdpi.png

# Gerar splash screen
convert icon.svg -resize 400x400 -gravity center -background "#2D5A3D" -extent 1200x1200 icons/splash.png
```

---

## 🖼️ Criando o Ícone do Zero

### Especificações do Design

1. **Tamanho base:** 1024x1024 pixels
2. **Área segura:** Deixe 20% de margem (evite conteúdo nas bordas)
3. **Formato:** PNG com transparência ou fundo sólido
4. **Cores sugeridas:**
   - Fundo: `#2D5A3D` (verde)
   - Ícone: `#FFFFFF` (branco)
   - Destaque: `#D4A853` (dourado)

### Ferramentas de Design Gratuitas

- **Figma** (web) - https://figma.com
- **Canva** (web) - https://canva.com
- **GIMP** (desktop) - https://gimp.org
- **Inkscape** (desktop, vetorial) - https://inkscape.org

### Template no Figma

1. Crie um frame 1024x1024
2. Adicione um retângulo arredondado (radius: 220)
3. Preencha com gradiente verde
4. Adicione o ícone do carrinho no centro
5. Exporte como PNG

---

## 📸 Screenshots para Play Store

### Especificações
- **Tamanho:** 1080 x 1920 pixels (proporção 9:16)
- **Formato:** PNG ou JPEG
- **Quantidade:** Mínimo 2, máximo 8

### O que capturar
1. Tela inicial com categorias
2. Lista de produtos de uma categoria
3. Lista de compras com itens marcados
4. Estatísticas e progresso
5. Tela de compartilhamento

### Como capturar

**No Emulador Android:**
1. Abra o emulador no Android Studio
2. Execute o app
3. Clique no botão de câmera na barra lateral
4. As screenshots são salvas automaticamente

**No Chrome DevTools:**
1. Abra `npm run dev`
2. F12 → Toggle Device Toolbar
3. Selecione um dispositivo (Pixel 5)
4. Mais opções (⋮) → Capture screenshot

---

## 🎨 Feature Graphic (Banner)

### Especificações
- **Tamanho:** 1024 x 500 pixels
- **Formato:** PNG ou JPEG
- **Conteúdo sugerido:**
  - Logo/ícone do app
  - Nome do app
  - Tagline curta
  - Imagens do app em uso

### Exemplo de Layout
```
┌────────────────────────────────────────┐
│                                        │
│  [ÍCONE]  Lista de Compras            │
│                                        │
│         Organize suas compras         │
│           do mês! 🛒                   │
│                                        │
│    [Screenshot 1]  [Screenshot 2]     │
│                                        │
└────────────────────────────────────────┘
```

---

## ✅ Checklist de Ícones

- [ ] `public/icon-192.png`
- [ ] `public/icon-512.png`
- [ ] `public/apple-touch-icon.png`
- [ ] `public/favicon.png`
- [ ] Ícones Android em todas as resoluções
- [ ] `splash.png` para splash screen
- [ ] Feature graphic 1024x500
- [ ] Mínimo 2 screenshots 1080x1920

---

Pronto! Com esses ícones, seu app estará pronto visualmente para publicação! 🚀
