---
name: dev-shaders
description: Shaders Unity, HLSL, ShaderLab, VFX, iluminação e integração AudioLink/VRSL.
disable-model-invocation: true
---

# dev-shaders

## Base geral e duração na conversa

Use este perfil enquanto estiver no contexto, sem exigir nova chamada a cada prompt. Se dev-core já foi chamado, aproveite sua base geral de Superpowers, ECC, setup, Context7, Ponytail e Caveman sem recarregar ou duplicar etapas. O usuário chama dev-core para iniciar essa base; este perfil sozinho não comprova que ela esteja ativa. Para coordenação e limites, consulte [integrações](references/integracoes.md) quando necessário.


Use este fluxo somente quando chamado, no escopo da tarefa. Respeite as instruções existentes do projeto. Seja direto nas respostas; informe alterações, verificações, erros e limitações relevantes, sem narração repetitiva.

- Detecte pipeline, versão Unity, plataforma alvo e shader base; não presuma URP/HDRP em VRChat.
- Preserve propriedades, materiais e compatibilidade de variantes. Verifique stereo instancing, fog, alpha, depth, blending e iluminação quando relevantes.
- Em efeitos AudioLink/VRSL, use APIs e sinais reais do projeto; preserve blackout e propriedade de cor, evitando controladores duplicados.
- Minimize variantes, overdraw, loops caros, texturas e amostragens; mantenha fallback compatível quando necessário.
- Compile shader, inspecione materiais e teste em cena, incluindo estados extremos. Não alegue melhora de GPU sem medição.


## Especialistas complementares

Use plugin Unity e documentação da versão instalada; Context7 quando houver cobertura. Consulte VRSL/AudioLink diretamente se pertinente. Use Superpowers para regressões e dev-performance como referência de critérios de medição, sem executar fluxos duplicados. Não instale, habilite ou altere plugins automaticamente. Se uma skill externa não estiver disponível, siga o perfil sem ela.

## Complementos V3

Para materiais Blender, verifique blender-pbr-materials ou blender-stylized-npr se já disponíveis. Diferencie nós Blender, Shader Graph, HLSL/ShaderLab e o render pipeline de destino. Materiais procedurais podem exigir baking na exportação.

Se o usuário fornecer argumentos, trate-os como a tarefa atual: $ARGUMENTS

## Composição com outros perfis

Quando o usuário chamar dois, três ou mais perfis nesta conversa, combine os conteúdos efetivamente carregados numa única tarefa. Não imponha limite de dois, não exija um perfil intermediário e não reinicie o planejamento ou duplique testes para cada perfil. O pedido atual define a plataforma e o escopo; cada perfil contribui com sua especialidade. Se algum perfil citado não tiver sido carregado, não afirme que ele está ativo. Perfis em contexto orientam o trabalho; isso não implica agentes paralelos.
