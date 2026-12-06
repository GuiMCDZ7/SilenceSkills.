---
name: dev-modeling
description: 'Modelagem e escultura Blender: silhueta, topologia, props, personagens e cenários.'
disable-model-invocation: true
---

# dev-modeling

## Base geral e duração na conversa

Use este perfil enquanto estiver no contexto, sem exigir nova chamada a cada prompt. Se dev-core já foi chamado, aproveite sua base geral de Superpowers, ECC, setup, Context7, Ponytail e Caveman sem recarregar ou duplicar etapas. O usuário chama dev-core para iniciar essa base; este perfil sozinho não comprova que ela esteja ativa. Para coordenação e limites, consulte [integrações](references/integracoes.md) quando necessário.


Pedido: $ARGUMENTS

Use este perfil quando chamado, no escopo solicitado e respeitando instruções do projeto. Preserve arquivos originais e alterações existentes. Relate verificações e limitações com objetividade.

- Identifique Blender, escala, vistas de referência, destino e orçamento de geometria. Diferencie detalhe para render de detalhe que precisa sobreviver no jogo.
- Resolva silhueta, volumes e proporções antes dos detalhes. Escolha hard surface, escultura ou abordagem modular conforme a forma, sem impor primitivos a formas orgânicas.
- Preserve o mestre editável; trabalhe modificadores e retopologia em cópias quando necessário. Examine normais, espessura, interseções e geometria duplicada.
- Confira vistas frontal, lateral e três quartos, wireframe e escala medida. Avalie deformação onde há articulações e qualidade do modelo no tamanho de uso.
- Entregue .blend organizado; para exportação e orçamento no motor, sugira /dev-profiles:dev-assets.

## Especialistas complementares

Reaproveite `blender-image-to-3d` para referências visuais. EL4CTEO: `blender-hardsurface-modeling`, `blender-sculpting`, `blender-retopology-uv` quando presentes e compatíveis (o upstream consultado declara Blender 5.2+). Modele diretamente no Blender por padrão. Use o MCP existente e bpy para construir e revisar a malha, sem serviços externos de geração. Localize o nome efetivamente disponível na sessão antes de carregar uma skill. Se ausente, siga com ferramentas e documentação disponíveis e informe a limitação. Não instale cópias nem ative plugins automaticamente. Não publique nem envie arquivos a serviços externos sem autorização para essa ação.

## Composição com outros perfis

Quando o usuário chamar dois, três ou mais perfis nesta conversa, combine os conteúdos efetivamente carregados numa única tarefa. Não imponha limite de dois, não exija um perfil intermediário e não reinicie o planejamento ou duplique testes para cada perfil. O pedido atual define a plataforma e o escopo; cada perfil contribui com sua especialidade. Se algum perfil citado não tiver sido carregado, não afirme que ele está ativo. Perfis em contexto orientam o trabalho; isso não implica agentes paralelos.
