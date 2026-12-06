---
name: dev-vrchat-world
description: 'Unity para mundos VRChat: UdonSharp, SDK Worlds, VRSL, AudioLink e sincronização.'
disable-model-invocation: true
---

# dev-vrchat-world

## Base geral e duração na conversa

Use este perfil enquanto estiver no contexto, sem exigir nova chamada a cada prompt. Se dev-core já foi chamado, aproveite sua base geral de Superpowers, ECC, setup, Context7, Ponytail e Caveman sem recarregar ou duplicar etapas. O usuário chama dev-core para iniciar essa base; este perfil sozinho não comprova que ela esteja ativa. Para coordenação e limites, consulte [integrações](references/integracoes.md) quando necessário.


Use este fluxo somente quando chamado, no escopo da tarefa. Respeite as instruções existentes do projeto. Seja direto nas respostas; informe alterações, verificações, erros e limitações relevantes, sem narração repetitiva.

- Aplique os princípios Unity relevantes (versões, referências serializadas, GUIDs, cena correta e compilação). Identifique Unity, VCC/VPM, SDK Worlds, UdonSharp, VRSL e AudioLink instalados; não migre pacotes.
- Verifique APIs expostas pelo Udon e limitações do compilador; não presuma que todo C# é suportado.
- Defina autoridade, ownership, sincronização, serialização, late join e recuperação de estado. Separe estado local de estado global; limite tráfego.
- Para iluminação e VFX, preserve controladores existentes, blackout, LOD, orçamento de GPU, regras de cor e compatibilidade do projeto. Não introduza um segundo sistema de controle concorrente.
- Teste ClientSim quando disponível, Console, compilação UdonSharp, comportamento multiplayer e Build & Test local quando possível. ClientSim não comprova toda a rede real.
- Não publique mundo, troque blueprint ou altere pacotes sem autorização.


## Especialistas complementares

Use plugin Unity como complemento para engine e performance. Consulte documentação oficial VRChat/UdonSharp, VRSL e AudioLink da versão instalada. Use Superpowers para bugs e validação; não substitua requisitos Udon por recomendações genéricas de Unity. Não instale, habilite ou altere plugins automaticamente. Se uma skill externa não estiver disponível, siga o perfil sem ela.

## Complementos V3

Para kits de cenário e materiais, sugira /dev-profiles:dev-modeling, /dev-profiles:dev-texturing ou /dev-profiles:dev-assets conforme a necessidade; use o plugin Unity somente dentro das restrições do SDK instalado.

Se o usuário fornecer argumentos, trate-os como a tarefa atual: $ARGUMENTS

## Composição com outros perfis

Quando o usuário chamar dois, três ou mais perfis nesta conversa, combine os conteúdos efetivamente carregados numa única tarefa. Não imponha limite de dois, não exija um perfil intermediário e não reinicie o planejamento ou duplique testes para cada perfil. O pedido atual define a plataforma e o escopo; cada perfil contribui com sua especialidade. Se algum perfil citado não tiver sido carregado, não afirme que ele está ativo. Perfis em contexto orientam o trabalho; isso não implica agentes paralelos.
