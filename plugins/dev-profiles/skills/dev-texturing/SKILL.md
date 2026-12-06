---
name: dev-texturing
description: UV, materiais PBR, pintura de texturas e baking Blender para render ou jogos.
disable-model-invocation: true
---

# dev-texturing

## Base geral e duração na conversa

Use este perfil enquanto estiver no contexto, sem exigir nova chamada a cada prompt. Se dev-core já foi chamado, aproveite sua base geral de Superpowers, ECC, setup, Context7, Ponytail e Caveman sem recarregar ou duplicar etapas. O usuário chama dev-core para iniciar essa base; este perfil sozinho não comprova que ela esteja ativa. Para coordenação e limites, consulte [integrações](references/integracoes.md) quando necessário.


Pedido: $ARGUMENTS

Use este perfil quando chamado, no escopo solicitado e respeitando instruções do projeto. Preserve arquivos originais e alterações existentes. Relate verificações e limitações com objetividade.

- Identifique Blender, engine/render pipeline, resolução, densidade de texels e convenção de normal map do destino.
- Inspecione UVs, margens, distorção e sobreposições intencionais; confira com checker antes de pintar ou fazer bake.
- Escolha mapas e canais compatíveis com o importador. Diferencie texturas de cor e dados; verifique color space de cada mapa, costuras e transparência.
- Para high-to-low, teste um bake pequeno, cage/distância de raios, tangentes e triangulação consistente. Preserve mapas e materiais originais.
- Revise material com luz móvel e no motor de destino; não trate nós procedurais como se fossem portáveis em FBX/GLB. Entregue imagens, UVs e .blend.

## Especialistas complementares

EL4CTEO: `blender-retopology-uv`, `blender-pbr-materials`, `blender-texturing`, `blender-texture-baking` se disponíveis e compatíveis com Blender 5.2+. Use a etapa correspondente de `blender-image-to-3d` existente em projetos guiados por imagens. Localize o nome efetivamente disponível na sessão antes de carregar uma skill. Se ausente, siga com ferramentas e documentação disponíveis e informe a limitação. Não instale cópias nem ative plugins automaticamente. Não publique nem envie arquivos a serviços externos sem autorização para essa ação.

## Composição com outros perfis

Quando o usuário chamar dois, três ou mais perfis nesta conversa, combine os conteúdos efetivamente carregados numa única tarefa. Não imponha limite de dois, não exija um perfil intermediário e não reinicie o planejamento ou duplique testes para cada perfil. O pedido atual define a plataforma e o escopo; cada perfil contribui com sua especialidade. Se algum perfil citado não tiver sido carregado, não afirme que ele está ativo. Perfis em contexto orientam o trabalho; isso não implica agentes paralelos.
