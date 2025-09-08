# 🚀 JPhub Pro - Guia de Configuração

## 📁 Arquivos Criados

1. **JPhub.lua** - Versão básica do script
2. **JPhub_Pro.lua** - Versão avançada com mais funcionalidades
3. **obfuscated_loader.lua** - Loader protegido
4. **README.md** - Documentação completa
5. **loadstring_example.lua** - Exemplo de uso

## 🎯 Como Hospedar no GitHub

### Passo 1: Criar Repositório
1. Acesse [GitHub.com](https://github.com)
2. Clique em "New repository"
3. Nome: `JPhub`
4. Marque como "Public"
5. Clique "Create repository"

### Passo 2: Upload dos Arquivos
1. Clique "uploading an existing file"
2. Arraste todos os arquivos .lua e .md
3. Commit: "Initial JPhub release"

### Passo 3: Obter Link Raw
- Clique no arquivo `JPhub_Pro.lua`
- Clique no botão "Raw"
- Copie a URL (será algo como: `https://raw.githubusercontent.com/JPking-ux/JPhub/main/JPhub_Pro.lua`)

## 🔥 Como Usar

### Método Recomendado (Loadstring):
```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/JPking-ux/JPhub/main/JPhub_Pro.lua"))()
```

### Método Alternativo (Loader Protegido):
```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/JPking-ux/JPhub/main/obfuscated_loader.lua"))()
```

## ⚡ Funcionalidades Avançadas

### 🎯 Combat
- **Aimbot**: Hold E para mirar automaticamente
- **Kill Aura**: Ataque automático (experimental)

### 👁️ Visual
- **ESP Avançado**: Nametags + highlights
- **Fullbright**: Iluminação máxima
- **Wallhack**: Ver através de paredes

### 👤 Player
- **Speed Boost**: 50/100 velocidade
- **Fly System**: Voo com controles WASD
- **NoClip**: Atravessar paredes
- **Jump Power**: Pulo aumentado

### 🤖 Auto Farm
- **Auto Collect**: Coleta automática de coins/orbs
- **Smart Detection**: Detecta itens automaticamente

### 🌐 Teleport
- **Player TP**: Teleporte para jogadores
- **Spawn TP**: Volta ao spawn
- **Custom Positions**: Posições personalizadas

## 🎮 Controles

| Tecla | Função |
|-------|--------|
| RightShift | Abrir/Fechar menu |
| E (Hold) | Aimbot ativo |
| T | Teleport rápido |
| WASD | Controles de voo |
| Space | Subir (fly) |
| LeftShift | Descer (fly) |

## 🛡️ Recursos de Segurança

- **Anti-Detection**: Métodos discretos
- **Error Handling**: Tratamento de erros
- **Clean Disconnect**: Limpeza ao fechar
- **Safe Loading**: Carregamento seguro

## 📱 Interface

- **Design Moderno**: Interface dark theme
- **Animações Suaves**: Transições fluidas
- **Responsivo**: Adapta ao tamanho da tela
- **Organizdo**: Sistema de abas intuitivo

## 🔧 Personalização

### Adicionar Nova Funcionalidade:
```lua
JPhub:CreateButton(tab, "Minha Função", function()
    -- Seu código aqui
end)
```

### Criar Toggle:
```lua
JPhub:CreateToggle(tab, "Meu Toggle", false, function(enabled)
    if enabled then
        -- Ativar
    else
        -- Desativar
    end
end)
```

## 🚨 Troubleshooting

### Script não carrega:
- Verifique se o link está correto
- Teste a conexão com internet
- Tente usar o loader alternativo

### Funcionalidades não funcionam:
- Alguns jogos têm proteções
- Tente reiniciar o script
- Verifique se o executor suporta

### Interface não aparece:
- Pressione RightShift
- Verifique se não foi minimizada
- Recarregue o script

## 📊 Compatibilidade

| Executor | Status | Notas |
|----------|--------|-------|
| Synapse X | ✅ | Totalmente compatível |
| KRNL | ✅ | Funciona perfeitamente |
| Fluxus | ✅ | Todas as funções |
| Oxygen U | ✅ | Suporte completo |
| Script-Ware | ✅ | Recomendado |
| Electron | ⚠️ | Algumas limitações |
| JJSploit | ❌ | Não recomendado |

## 🎉 Próximas Atualizações

- [ ] Sistema de configs salvos
- [ ] Mais opções de ESP
- [ ] Auto-farm específico por jogo
- [ ] Sistema de whitelist
- [ ] Interface customizável
- [ ] Suporte a mais jogos

---

**Criado por JP** | **Versão 2.0.0 Pro** | **2024**
