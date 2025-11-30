# 🛒 Lista de Compras

App para criar e gerenciar listas de compras do mês. Organize por categorias, marque itens comprados, compare preços e compartilhe via WhatsApp ou E-mail.

![App Preview](docs/preview.png)

## ✨ Funcionalidades

- 📦 **180+ produtos** organizados em 13 categorias
- ✅ **Marcar como comprado** com progresso visual
- 💰 **Controle de preços** com histórico e comparativo
- 💾 **Salvar listas** para reutilizar depois
- 📱 **Compartilhar** via WhatsApp e E-mail
- 🔍 **Busca rápida** de produtos
- 📊 **Estatísticas** de compras
- 🌐 **Funciona offline**

## 🚀 Começando

### Pré-requisitos

- Node.js 18+
- npm ou yarn

### Instalação

```bash
# Clone o repositório
git clone https://github.com/seu-usuario/lista-compras.git

# Entre na pasta
cd lista-compras

# Instale as dependências
npm install

# Inicie o servidor de desenvolvimento
npm run dev
```

Acesse `http://localhost:5173` no navegador.

## 📱 Build para Android

### Pré-requisitos adicionais
- Android Studio
- Java JDK 17

### Comandos

```bash
# Build do projeto web
npm run build

# Adicionar Android (primeira vez)
npx cap add android

# Sincronizar alterações
npx cap sync android

# Abrir no Android Studio
npx cap open android
```

### Gerar APK/AAB

1. Abra o projeto no Android Studio
2. Build → Generate Signed Bundle / APK
3. Siga as instruções do wizard

📖 Veja o guia completo em [docs/PLAY_STORE_GUIDE.md](docs/PLAY_STORE_GUIDE.md)

## 📂 Estrutura do Projeto

```
lista-compras-app/
├── src/
│   ├── main.jsx          # Entry point
│   └── App.jsx           # Componente principal
├── public/
│   ├── icon-192.png      # Ícone PWA
│   ├── icon-512.png      # Ícone PWA
│   └── favicon.png       # Favicon
├── docs/
│   ├── PLAY_STORE_GUIDE.md   # Guia Play Store
│   └── PRIVACY_POLICY.md     # Política de Privacidade
├── index.html
├── package.json
├── vite.config.js
└── capacitor.config.json
```

## 🎨 Personalização

### Alterar cores
Edite as variáveis CSS em `src/App.jsx`:

```css
:root {
  --primary: #2D5A3D;        /* Verde principal */
  --primary-light: #3D7A52;  /* Verde claro */
  --accent: #D4A853;         /* Dourado */
  --bg: #FAF9F7;             /* Fundo */
}
```

### Adicionar produtos
Edite o objeto `produtosPorCategoria` em `src/App.jsx`:

```javascript
const produtosPorCategoria = {
  "Nova Categoria": {
    icon: "🆕",
    color: "#FF5733",
    items: ["Produto 1", "Produto 2"]
  },
  // ...
};
```

## 📦 Scripts Disponíveis

| Comando | Descrição |
|---------|-----------|
| `npm run dev` | Servidor de desenvolvimento |
| `npm run build` | Build de produção |
| `npm run preview` | Preview do build |
| `npx cap sync android` | Sincronizar com Android |
| `npx cap open android` | Abrir Android Studio |

## 🛠️ Tecnologias

- **React 18** - UI Library
- **Vite** - Build tool
- **Capacitor** - Native bridge
- **PWA** - Progressive Web App

## 📄 Licença

Este projeto está sob a licença MIT. Veja [LICENSE](LICENSE) para mais detalhes.

## 👨‍💻 Autor

Desenvolvido por Leonardo Alencar
Contato Alencar.representa1@gmail.com

---

⭐ Se este projeto te ajudou, deixe uma estrela!
