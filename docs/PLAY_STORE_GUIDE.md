# 📱 Guia de Publicação na Google Play Store

## Visão Geral

Este guia explica passo a passo como publicar o app "Lista de Compras" na Google Play Store.

---

## 📋 Pré-requisitos

### 1. Conta de Desenvolvedor Google Play
- Acesse: https://play.google.com/console
- Taxa única: **US$ 25**
- Documentos necessários: Documento de identidade válido

### 2. Ferramentas Necessárias
- **Node.js** 18+ → https://nodejs.org
- **Android Studio** → https://developer.android.com/studio
- **Java JDK 17** → Instalado junto com Android Studio

### 3. Configurar Android Studio
1. Abra Android Studio
2. SDK Manager → Instale:
   - Android SDK Platform 34 (Android 14)
   - Android SDK Build-Tools 34
   - Android SDK Command-line Tools

---

## 🚀 Passo a Passo

### ETAPA 1: Preparar o Projeto

```bash
# 1. Entre na pasta do projeto
cd lista-compras-app

# 2. Instale as dependências
npm install

# 3. Faça o build do projeto web
npm run build

# 4. Inicialize o Capacitor (se ainda não fez)
npx cap init "Lista de Compras" com.seudominio.listacompras --web-dir=dist

# 5. Adicione a plataforma Android
npx cap add android

# 6. Sincronize o projeto
npx cap sync android
```

### ETAPA 2: Configurar o App ID

⚠️ **IMPORTANTE**: O App ID deve ser único e não pode ser alterado depois!

1. Edite `capacitor.config.json`:
```json
{
  "appId": "com.seudominio.listacompras",
  "appName": "Lista de Compras"
}
```

2. Substitua `seudominio` pelo seu domínio real (ex: `com.joaosilva.listacompras`)

### ETAPA 3: Abrir no Android Studio

```bash
npx cap open android
```

Isso abrirá o projeto no Android Studio.

### ETAPA 4: Configurar Ícones do App

Os ícones devem ser criados nos seguintes tamanhos:

| Tipo | Tamanho | Localização |
|------|---------|-------------|
| mdpi | 48x48 | `android/app/src/main/res/mipmap-mdpi/` |
| hdpi | 72x72 | `android/app/src/main/res/mipmap-hdpi/` |
| xhdpi | 96x96 | `android/app/src/main/res/mipmap-xhdpi/` |
| xxhdpi | 144x144 | `android/app/src/main/res/mipmap-xxhdpi/` |
| xxxhdpi | 192x192 | `android/app/src/main/res/mipmap-xxxhdpi/` |

**Ferramenta recomendada**: https://easyappicon.com ou Android Studio → Resource Manager → Image Asset

### ETAPA 5: Configurar Splash Screen

1. Crie a imagem splash (1200x1200px, fundo #2D5A3D)
2. Coloque em `android/app/src/main/res/drawable/splash.png`

### ETAPA 6: Gerar Keystore (Assinatura)

⚠️ **GUARDE O KEYSTORE E SENHAS EM LOCAL SEGURO!**
Você precisará dele para todas as atualizações futuras.

```bash
# Execute no terminal
keytool -genkey -v -keystore lista-compras-release.keystore -alias lista-compras -keyalg RSA -keysize 2048 -validity 10000

# Responda as perguntas:
# - Senha do keystore: (crie uma senha forte)
# - Nome: Seu Nome
# - Unidade organizacional: Desenvolvimento
# - Organização: Seu Nome ou Empresa
# - Cidade: Sua Cidade
# - Estado: Seu Estado
# - País: BR
```

### ETAPA 7: Configurar Assinatura no Gradle

1. Edite `android/app/build.gradle`:

```gradle
android {
    ...
    
    signingConfigs {
        release {
            storeFile file('../../lista-compras-release.keystore')
            storePassword 'SUA_SENHA_KEYSTORE'
            keyAlias 'lista-compras'
            keyPassword 'SUA_SENHA_KEY'
        }
    }
    
    buildTypes {
        release {
            signingConfig signingConfigs.release
            minifyEnabled true
            proguardFiles getDefaultProguardFile('proguard-android.txt'), 'proguard-rules.pro'
        }
    }
}
```

### ETAPA 8: Gerar o AAB (Android App Bundle)

No Android Studio:
1. Menu → **Build** → **Generate Signed Bundle / APK**
2. Selecione **Android App Bundle**
3. Selecione o keystore criado
4. Digite as senhas
5. Selecione **release**
6. Clique em **Create**

O arquivo será gerado em:
`android/app/release/app-release.aab`

---

## 📤 Publicar na Play Store

### ETAPA 1: Criar o App no Play Console

1. Acesse https://play.google.com/console
2. Clique em **Criar app**
3. Preencha:
   - **Nome**: Lista de Compras
   - **Idioma padrão**: Português (Brasil)
   - **Tipo**: App
   - **Gratuito/Pago**: Gratuito
4. Aceite as políticas e clique em **Criar app**

### ETAPA 2: Configurar a Ficha do App

#### Detalhes do App
- **Nome**: Lista de Compras
- **Descrição breve** (80 caracteres):
```
Organize suas compras do mês de forma prática e intuitiva!
```

- **Descrição completa** (4000 caracteres):
```
📝 LISTA DE COMPRAS - Seu assistente de compras perfeito!

Cansada de esquecer itens no supermercado? Com o Lista de Compras, você organiza todas as suas compras do mês de forma simples e eficiente!

✨ PRINCIPAIS FUNCIONALIDADES:

📦 PRODUTOS ORGANIZADOS
• Mais de 180 produtos pré-cadastrados
• 13 categorias: Hortifruti, Carnes, Laticínios, Limpeza, Higiene e muito mais
• Busca rápida para encontrar qualquer item

✅ CONTROLE DE COMPRAS
• Marque os itens conforme vai comprando
• Veja o progresso das suas compras em tempo real
• Filtre por pendentes ou comprados

💰 CONTROLE DE PREÇOS
• Registre o preço de cada produto
• Compare preços entre compras diferentes
• Veja se o preço subiu ou desceu
• Histórico de preços para economizar

💾 SALVE SUAS LISTAS
• Salve listas com nomes personalizados
• Acesse listas antigas a qualquer momento
• Reutilize listas de meses anteriores

📱 COMPARTILHAMENTO FÁCIL
• Envie sua lista pelo WhatsApp
• Compartilhe por E-mail
• Perfeito para dividir compras com a família

🎨 INTERFACE INTUITIVA
• Design moderno e elegante
• Fácil de usar para todas as idades
• Funciona offline - sem necessidade de internet

📊 ESTATÍSTICAS
• Total de itens na lista
• Quantidade de itens pendentes
• Valor total estimado e gasto

Baixe agora e nunca mais esqueça nada no supermercado!

🛒 Lista de Compras - Simples, Prático e Gratuito!
```

#### Gráficos e Imagens

| Tipo | Tamanho | Descrição |
|------|---------|-----------|
| Ícone | 512x512 PNG | Ícone do app com fundo |
| Gráfico de recursos | 1024x500 PNG | Banner promocional |
| Screenshots | 1080x1920 | Mínimo 2, máximo 8 |

### ETAPA 3: Classificação de Conteúdo

1. Vá em **Política** → **Classificação de conteúdo**
2. Inicie o questionário
3. Respostas sugeridas:
   - Violência: Não
   - Sexualidade: Não
   - Linguagem imprópria: Não
   - Substâncias controladas: Não
4. Resultado esperado: **Livre para todas as idades**

### ETAPA 4: Configurar Preço e Distribuição

1. **Preço**: Gratuito
2. **Países**: Selecione os países (recomendo: Todos)
3. **Contém anúncios**: Não (se não tiver ads)

### ETAPA 5: Upload do AAB

1. Vá em **Produção** → **Criar nova versão**
2. Faça upload do arquivo `app-release.aab`
3. Aguarde o processamento
4. Preencha as **Notas da versão**:
```
🎉 Versão 1.0.0 - Lançamento!

• Organize suas compras por categorias
• Marque itens como comprados
• Compare preços entre compras
• Compartilhe via WhatsApp e E-mail
• Salve e reutilize suas listas
```

### ETAPA 6: Revisar e Publicar

1. Revise todas as seções
2. Certifique-se que não há erros
3. Clique em **Enviar para revisão**

---

## ⏱️ Tempo de Revisão

- **Primeira publicação**: 3-7 dias úteis
- **Atualizações**: 1-3 dias úteis

---

## 📝 Checklist Final

- [ ] Conta de desenvolvedor criada e verificada
- [ ] App ID único configurado
- [ ] Ícones em todas as resoluções
- [ ] Splash screen configurada
- [ ] Keystore gerado e guardado em segurança
- [ ] AAB gerado e testado
- [ ] Ficha da loja preenchida
- [ ] Screenshots capturadas
- [ ] Descrição completa escrita
- [ ] Classificação de conteúdo preenchida
- [ ] Política de privacidade (URL obrigatória)
- [ ] Envio para revisão

---

## 🔗 Política de Privacidade

Você precisa de uma política de privacidade. Crie uma página simples em:
- Google Sites (gratuito)
- GitHub Pages (gratuito)
- Seu próprio site

Modelo básico incluído no arquivo `PRIVACY_POLICY.md`

---

## ❓ Problemas Comuns

### "App não assinado corretamente"
→ Verifique se o keystore está configurado corretamente no build.gradle

### "Permissões não declaradas"
→ Verifique o AndroidManifest.xml

### "Ícone não aparece"
→ Certifique-se de ter ícones em todas as resoluções

### "Erro no upload do AAB"
→ Verifique se o versionCode é maior que a versão anterior

---

## 📞 Suporte

- Documentação Capacitor: https://capacitorjs.com/docs
- Play Console Help: https://support.google.com/googleplay/android-developer

---

Boa sorte com a publicação! 🚀
