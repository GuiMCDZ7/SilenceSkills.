# Execução local do Blender no Windows

O MCP e o executável Blender são componentes diferentes. Reutilize o MCP fixo existente para a cena aberta; antes de editar, confira arquivo, seleção e modo. Para scripts em segundo plano, resolva o executável já instalado e teste `--version` antes de iniciar o trabalho.

Ordem de descoberta: `BLENDER_BIN`, `BLENDER_PATH`, `blender` no PATH; depois a configuração MCP ativa do cliente. Na instalação deste usuário, o servidor `BlenderMCP` tem o executável no campo `env.BLENDER_PATH` de `~/.claude.json`. O diretório do cliente pode mudar com `CLAUDE_CONFIG_DIR`; não suponha que todo cliente use o mesmo arquivo. Se houver uma instância já conectada, `bpy.app.binary_path` também identifica o executável dessa instância.

No PowerShell, para a configuração de usuário padrão já verificada:

```powershell
$blenderClientConfig = Get-Content -LiteralPath (Join-Path $env:USERPROFILE '.claude.json') -Raw | ConvertFrom-Json
$blenderExecutable = $blenderClientConfig.mcpServers.BlenderMCP.env.BLENDER_PATH
if (!(Test-Path -LiteralPath $blenderExecutable -PathType Leaf)) { throw 'Executável Blender configurado não encontrado.' }
$env:BLENDER_BIN = $blenderExecutable
& $env:BLENDER_BIN --version
```

`BLENDER_BIN` acima só existe nesse processo e nos filhos dele. Em outro processo, resolva de novo ou passe o caminho explicitamente. Use o operador `&` com caminhos que contêm espaços. Não mude PATH, registro, variáveis permanentes ou configuração MCP para corrigir somente uma chamada de script. Não imprima o conteúdo completo da configuração, pois ela pode conter credenciais de outros serviços.

Em outro computador, descubra a instalação real em vez de copiar um caminho deste usuário. Caminhos de macOS não são fallback Windows. O servidor deste usuário usa `python -m blmcp`, pacote/add-on 1.0.3, e respondeu no Blender 5.2.2 LTS. Nomes de ferramentas variam entre servidores: descubra os schemas expostos antes de usar exemplos.
