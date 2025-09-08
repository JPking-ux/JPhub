# 📤 Como Fazer Upload dos Arquivos .lua para o GitHub

## 🎯 Passo a Passo Completo:

### 1️⃣ Criar Conta no GitHub (se não tiver)
- Acesse: https://github.com
- Clique em "Sign up"
- Crie sua conta

### 2️⃣ Criar Novo Repositório
1. **Faça login no GitHub**
2. **Clique no botão verde "New"** (ou ícone + no canto superior direito)
3. **Preencha os dados:**
   - Repository name: `JPhub`
   - Description: `Script hub avançado para Roblox`
   - Marque como **Public** ✅
   - **NÃO** marque "Add a README file"
4. **Clique "Create repository"**

### 3️⃣ Fazer Upload dos Arquivos
Você tem **2 métodos**:

#### 📁 Método 1: Upload via Interface Web (Mais Fácil)
1. **Na página do repositório criado**, clique em **"uploading an existing file"**
2. **Arraste e solte** os seguintes arquivos da pasta `C:\Users\joaog\CascadeProjects\JPhub\`:
   - `JPhub.lua`
   - `JPhub_Pro.lua` 
   - `obfuscated_loader.lua`
   - `README.md`
   - `setup_guide.md`
3. **Adicione uma mensagem de commit:** "Initial JPhub release"
4. **Clique "Commit changes"**

#### 💻 Método 2: Upload Individual
1. **Clique "Create new file"**
2. **Digite o nome:** `JPhub_Pro.lua`
3. **Copie e cole** todo o conteúdo do arquivo `JPhub_Pro.lua`
4. **Scroll para baixo** e clique "Commit new file"
5. **Repita** para cada arquivo

### 4️⃣ Obter o Link Raw
1. **Clique no arquivo `JPhub_Pro.lua`** no repositório
2. **Clique no botão "Raw"** (canto superior direito)
3. **Copie a URL** da barra de endereços
4. **Deve ficar assim:** `https://raw.githubusercontent.com/JPking-ux/JPhub/main/JPhub_Pro.lua`

### 5️⃣ Testar o Script
Cole no seu executor:
```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/JPking-ux/JPhub/main/JPhub_Pro.lua"))()
```

## 📂 Arquivos para Upload:

### ✅ Obrigatórios:
- **JPhub_Pro.lua** - Script principal (recomendado)
- **JPhub.lua** - Versão básica
- **obfuscated_loader.lua** - Loader protegido

### 📋 Opcionais (mas recomendados):
- **README.md** - Documentação
- **setup_guide.md** - Guia de instalação

## 🚨 Dicas Importantes:

1. **Certifique-se** que o repositório é **público**
2. **Aguarde alguns minutos** após o upload antes de testar
3. **Use sempre o link "Raw"** do GitHub
4. **Teste o link** antes de compartilhar

## 🔧 Se der erro:

### Erro 404:
- Verifique se o repositório é público
- Confirme se o nome do arquivo está correto
- Aguarde alguns minutos

### Script não carrega:
- Teste o link no navegador primeiro
- Verifique se copiou o link "Raw" completo
- Tente o loader alternativo

## 📱 Resultado Final:
Após o upload, você terá:
- ✅ Repositório: `https://github.com/JPking-ux/JPhub`
- ✅ Link do script: `https://raw.githubusercontent.com/JPking-ux/JPhub/main/JPhub_Pro.lua`
- ✅ Script funcionando no Roblox!

**Pronto! Seu JPhub estará online e funcionando! 🎉**
