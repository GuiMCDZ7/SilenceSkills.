---
name: dev-assets
description: Preparar, otimizar, exportar e validar assets Blender para Unity, VRChat, Roblox e web.
disable-model-invocation: true
---

# dev-assets

## Base geral e duração na conversa

Use este perfil enquanto estiver no contexto, sem exigir nova chamada a cada prompt. Se dev-core já foi chamado, aproveite sua base geral de Superpowers, ECC, setup, Context7, Ponytail e Caveman sem recarregar ou duplicar etapas. O usuário chama dev-core para iniciar essa base; este perfil sozinho não comprova que ela esteja ativa. Para coordenação e limites, consulte [integrações](references/integracoes.md) quando necessário.


Pedido: $ARGUMENTS

Use este perfil quando chamado, no escopo solicitado e respeitando instruções do projeto. Preserve arquivos originais e alterações existentes. Relate verificações e limitações com objetividade.

- Defina destino, versão, formato, escala/eixos, orçamento de tris, materiais, texturas, bones e clips de acordo com o projeto, sem impor limites universais.
- Preserve .blend mestre. Na cópia de entrega revise pivô, transformações, nomes, normais/tangentes, UVs, colisão e LOD; compare silhueta antes/depois da redução.
- Revise licenças/proveniência dos assets utilizados e referências de arquivos. Faça baking apenas do que o formato/importador não representa.
- Exporte, reimporte numa cena vazia e compare escala, geometria, materiais, imagens, rig e clips. Quando possível confirme no Unity/Roblox/VRChat real; a reimportação Blender não comprova o resultado na engine.
- Entregue manifesto curto com arquivos, unidades, contagens, texturas, clips e validações realizadas; informe perdas de conversão e dependências externas.

## Especialistas complementares

Use a skill local `blender-image-to-3d` somente quando a tarefa incluir criação ou reconstrução guiada por imagens. Para otimizar, exportar ou reimportar um asset existente, execute apenas essas etapas no Blender. EL4CTEO: `blender-game-optimization`, `blender-export-pipelines`, `blender-asset-qa` quando já instalados e compatíveis com Blender 5.2+. Unity ou roblox-dev para o destino. Este perfil usa Blender local; não inicie geração externa para otimizar ou exportar um asset. Localize o nome efetivamente disponível na sessão antes de carregar uma skill. Se ausente, siga com ferramentas e documentação disponíveis e informe a limitação. Não instale cópias nem ative plugins automaticamente. Não publique nem envie arquivos a serviços externos sem autorização para essa ação.

## Composição com outros perfis

Quando o usuário chamar dois, três ou mais perfis nesta conversa, combine os conteúdos efetivamente carregados numa única tarefa. Não imponha limite de dois, não exija um perfil intermediário e não reinicie o planejamento ou duplique testes para cada perfil. O pedido atual define a plataforma e o escopo; cada perfil contribui com sua especialidade. Se algum perfil citado não tiver sido carregado, não afirme que ele está ativo. Perfis em contexto orientam o trabalho; isso não implica agentes paralelos.
