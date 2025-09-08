# JPhub - Roblox Script Hub

Um hub de scripts personalizado para Roblox com interface moderna e funcionalidades essenciais.

## 🚀 Como Usar

### Método 1: Loadstring (Recomendado)
```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/SEU_USUARIO/JPhub/main/JPhub.lua"))()
```

### Método 2: Copiar e Colar
1. Copie todo o conteúdo do arquivo `JPhub.lua`
2. Cole no seu executor de scripts
3. Execute o script

## ⚡ Funcionalidades

### 🏠 Aba Principal
- Informações do script
- Versão e créditos

### 👤 Aba Player
- **Speed Boost**: Aumenta velocidade de movimento (50/100)
- **Jump Power**: Aumenta altura do pulo
- **Fly**: Sistema de voo com controles WASD + Space/Shift
- **Reset**: Restaura valores padrão

### 👁️ Aba Visual
- **Player ESP**: Destaca outros jogadores através de paredes
- **Highlight System**: Sistema de realce visual

### ⚙️ Aba Misc
- **Rejoin Server**: Reconecta ao servidor atual
- **Copy Game ID**: Copia ID do jogo atual
- **Utilitários diversos**

## 🎮 Controles

- **RightShift**: Abre/fecha o menu principal
- **WASD**: Movimento durante o fly
- **Space**: Subir durante o fly
- **LeftShift**: Descer durante o fly

## 🎨 Interface

- Design moderno e responsivo
- Sistema de abas organizadas
- Botões e toggles interativos
- Notificações integradas
- Tema escuro otimizado

## 📋 Compatibilidade

- ✅ Synapse X
- ✅ KRNL
- ✅ Fluxus
- ✅ Oxygen U
- ✅ Script-Ware
- ✅ Outros executores compatíveis

## 🔧 Personalização

O script é facilmente personalizável. Você pode:

1. **Adicionar novas funcionalidades**:
```lua
JPhub:CreateButton(tab, "Nome do Botão", function()
    -- Sua função aqui
end)
```

2. **Criar toggles**:
```lua
JPhub:CreateToggle(tab, "Nome do Toggle", false, function(enabled)
    -- Sua função aqui
end)
```

3. **Adicionar novas abas**:
```lua
local MinhaAba = JPhub:CreateTab("Minha Aba", "🎯")
```

## 🛡️ Segurança

- Código open source
- Sem obfuscação
- Sem coleta de dados
- Sem backdoors

## 📝 Changelog

### v1.0.0
- Lançamento inicial
- Sistema de abas
- Funcionalidades básicas de player
- ESP system
- Interface moderna

## 👨‍💻 Créditos

- **Desenvolvedor**: JP
- **Inspirado em**: Chili Hub
- **Versão**: 1.0.0

## 📞 Suporte

Se encontrar bugs ou tiver sugestões, abra uma issue no GitHub.

## ⚠️ Aviso Legal

Este script é apenas para fins educacionais. Use por sua própria conta e risco. Não nos responsabilizamos por bans ou outras consequências.
