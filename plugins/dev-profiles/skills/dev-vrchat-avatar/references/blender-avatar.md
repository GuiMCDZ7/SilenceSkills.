# Blender: a mesma conexão, o arquivo certo

Reutilize o Blender MCP fixo do usuário. Consulte arquivo aberto, versão, objetos, armatures, seleção e modo antes de atuar. Se esse Blender estiver com outro trabalho, preserve-o e trate a abertura do arquivo correto sem perder alterações. Não crie um servidor por projeto e não suponha que a seleção atual é o avatar da Unity.

Trabalhe numa cópia do .blend/FBX adequada ao pedido, no local já usado pelo usuário. Registre o vínculo entre objeto Blender, FBX e asset Unity. Não imponha espelho de diretórios do Atelier. Preserve units, eixo, scale, rest pose, nomes usados por animações e referências de materiais.

## Operações de avatar

- **Pesos:** observe os vertex groups e os ossos deformadores/auxiliares da roupa. Restrinja transferência à região e ao esqueleto corretos. Compare deformação em poses que reproduzem o problema, não apenas uma métrica global de distância. Evite destruir influências de ossos exclusivos da peça ou normalizar tudo sem medir o efeito.
- **Shape keys e rest pose:** preserve nomes, ordem, relações e deltas relevantes. Aplicar modificadores, trocar Basis ou bakear pose pode alterar morphs; confira blink, visemas e formas corporais afetadas antes/depois. Não use um procedimento genérico que descarte shape keys.
- **Proporções e fitting:** mantenha base e roupa na mesma referência de esqueleto e configuração de corpo. Não exporte o corpo usado só como referência junto com o acessório. Diferencie mudar malha de mudar pose/escala de ossos; cada escolha tem efeitos no rig e na reimportação.
- **Exportação:** selecione apenas o rig e as malhas destinados ao asset. Confira múltiplas armatures, linked objects e referências descartáveis. Use configurações compatíveis com o importador Unity do projeto e reimporte uma amostra para verificar orientação, escala, bones, materiais e blendshapes. Não suponha sucesso apenas porque o FBX foi escrito.

Priorize modelagem e ajustes diretamente no Blender com o MCP e bpy. Corrija o avatar existente com operações locais; não envie a malha para um serviço externo de geração.

Use ferramentas existentes do MCP e bpy para operações comuns. AvatarPrep é opcional, se realmente disponível; seus botões/core podem ajudar, mas a distribuição vrc-blender-tools não é dependência deste perfil. Não use paths de uma antiga pasta de instalação nem invente scripts/clis. Se for necessário um recurso ausente, explique a necessidade específica, sem instalar todo um ambiente.

Uma conexão saudável não prova que o rig ou um procedimento de fitting funciona. Registre o que foi alterado e quais poses, shapes e exportações foram conferidos. Testes anteriores de um ambiente diferente não validam automaticamente este avatar.
