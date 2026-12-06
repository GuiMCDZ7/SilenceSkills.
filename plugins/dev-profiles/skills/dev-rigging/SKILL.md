---
name: dev-rigging
description: 'Rigging Blender: esqueleto, pesos, constraints, shape keys e deformações para jogos.'
disable-model-invocation: true
---

# dev-rigging

## Base geral e duração na conversa

Use este perfil enquanto estiver no contexto, sem exigir nova chamada a cada prompt. Se dev-core já foi chamado, aproveite sua base geral de Superpowers, ECC, setup, Context7, Ponytail e Caveman sem recarregar ou duplicar etapas. O usuário chama dev-core para iniciar essa base; este perfil sozinho não comprova que ela esteja ativa. Para coordenação e limites, consulte [integrações](references/integracoes.md) quando necessário.


Pedido: $ARGUMENTS

Use este perfil quando chamado, no escopo solicitado e respeitando instruções do projeto. Preserve arquivos originais e alterações existentes. Relate verificações e limitações com objetividade.

- Identifique Blender, esqueleto e animações existentes, pose de repouso, destino Humanoid/Generic/Roblox e requisitos faciais.
- Preserve nomes de ossos, bind/rest pose, shape keys e referências que animações existentes usam. Não aplique transforms de um rig já vinculado sem avaliar o efeito.
- Separe controles e ossos de deformação; escolha Rigify ou outro rig apenas quando compatível e necessário. Verifique hierarquia, eixos, IK/FK e dependências de constraints.
- Corrija pesos sem apagar grupos úteis; examine vértices sem peso, normalização, influências permitidas pelo destino e deformações em poses extremas.
- Teste face e articulações em render/vistas. Faça bake para o esqueleto de exportação quando necessário e confirme no destino. Sugira /dev-profiles:dev-animation para clips.

## Especialistas complementares

EL4CTEO: `blender-character-rigging` e `blender-facial-shapekeys` se instalados e compatíveis com Blender 5.2+. Use `blender-image-to-3d` somente se o pedido incluir criar ou reconstruir um asset a partir de imagens; uma correção de pesos ou rig existente usa apenas a operação Blender necessária. Para diagnosticar pose, retarget ou foot sliding, ECC `blender-motion-state-inspection` pode contribuir quando realmente disponível; Unity pode auxiliar a verificação da importação, se houver ferramenta conectada. Não presuma que limites genéricos de peso correspondem ao SDK do projeto. Localize o nome efetivamente disponível na sessão antes de carregar uma skill. Se ausente, siga com ferramentas e documentação disponíveis e informe a limitação. Não instale cópias nem ative plugins automaticamente. Não publique nem envie arquivos a serviços externos sem autorização para essa ação.

## Composição com outros perfis

Quando o usuário chamar dois, três ou mais perfis nesta conversa, combine os conteúdos efetivamente carregados numa única tarefa. Não imponha limite de dois, não exija um perfil intermediário e não reinicie o planejamento ou duplique testes para cada perfil. O pedido atual define a plataforma e o escopo; cada perfil contribui com sua especialidade. Se algum perfil citado não tiver sido carregado, não afirme que ele está ativo. Perfis em contexto orientam o trabalho; isso não implica agentes paralelos.
