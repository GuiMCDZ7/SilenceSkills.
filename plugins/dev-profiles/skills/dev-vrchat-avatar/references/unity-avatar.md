# Unity: conexão específica do projeto de avatar

Primeiro identifique o projeto habitual do usuário: Assets/, Packages/manifest.json e ProjectSettings/ProjectVersion.txt. Leia seus arquivos de conexão MCP, instruções e ferramentas expostas. O nome de um servidor não identifica sozinho um projeto: compare o diretório retornado pelo Editor com o projeto da tarefa. Se houver várias instâncias, selecione a correta usando o mecanismo da versão instalada e confirme de novo antes de escrever. Uma troca de projeto exige rever a conexão; não reutilize a URL/ID de um projeto anterior.

O MCP de Unity do usuário é AI Game Developer / IvanMurzak nos projetos consultados. Outros projetos podem usar outro conector. Descubra schemas reais: ferramentas de código C#, reflexão, inspeção de componentes, assets, Animator, menus e Console podem ter nomes diferentes dos exemplos Coplay. Não instale outro MCP para obter um nome de ferramenta conhecido. A conexão da Unity fica no contexto do projeto; a conexão fixa do Blender é independente.

Use leitura de cena/componentes ou consultas C# quando disponíveis para entender descritor, renderers, ossos, materiais, menus e Animator. Para alterações serializadas, prefira APIs do Editor, Undo e PrefabUtility/AssetDatabase compatíveis com a versão e com o escopo. Evite editar YAML bruto se não conseguir comprovar GUIDs e referências. Não mova assets do usuário para uma organização do Atelier.

As classes de inspeção e compilação Ryan6Vrc, o proxy vrc-mcp-proxy, CompileController/DecompileController e o emulador do Atelier completo não vêm com o perfil. Quando ausentes, use recursos do SDK/Editor e MCP atual. Não finja um relatório dessas ferramentas. Não copie o bootstrap nem introduza um projeto sandbox como requisito de trabalho.

Para validar composição não destrutiva, use um clone descartável e a cadeia de preprocessamento suportada pelo SDK e pelos pacotes instalados. Um método que roda apenas NDMF pode omitir transformações de VRCFury; confira o que sua versão executa. Faça o teste de comportamento necessário no Editor/Gesture Manager ou cliente, sem confundir build com teste de todas as transições. Nunca publique ou troque o blueprint ID apenas para testar.

Se só houver configuração mas não conexão ativa, informe a conexão/projeto que falta. Continue análise de arquivos quando útil. Não altere o projeto ou as configurações de outro Editor para fazer um teste passar.
