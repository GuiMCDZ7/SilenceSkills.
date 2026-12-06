---
name: dev-performance
description: Otimização e profiling orientados por evidências em jogos e software.
disable-model-invocation: true
---

# dev-performance

## Base geral e duração na conversa

Use este perfil enquanto estiver no contexto, sem exigir nova chamada a cada prompt. Se dev-core já foi chamado, aproveite sua base geral de Superpowers, ECC, setup, Context7, Ponytail e Caveman sem recarregar ou duplicar etapas. O usuário chama dev-core para iniciar essa base; este perfil sozinho não comprova que ela esteja ativa. Para coordenação e limites, consulte [integrações](references/integracoes.md) quando necessário.


Use este fluxo somente quando chamado, no escopo da tarefa. Respeite as instruções existentes do projeto. Seja direto nas respostas; informe alterações, verificações, erros e limitações relevantes, sem narração repetitiva.

- Reproduza e meça baseline em cenário comparável antes de alterar. Identifique CPU, GPU, memória, I/O ou rede como gargalo.
- Use profiler, frame debugger, métricas e ferramentas adequadas; registre versão, hardware e condições quando conhecidos.
- Priorize gargalos comprovados e preserve aparência, comportamento, precisão e compatibilidade.
- Compare antes/depois no mesmo cenário. Separe estimativas de medições; relate regressões e tradeoffs.
- Não aplique otimizações invasivas, remoções de recursos ou mudanças de configuração global sem necessidade.


## Especialistas complementares

Use plugin Unity ou roblox-dev conforme a plataforma, além das ferramentas nativas de profiling. Use Superpowers para investigar regressões; não acumule revisões genéricas. Documente apenas medições relevantes. Não instale, habilite ou altere plugins automaticamente. Se uma skill externa não estiver disponível, siga o perfil sem ela.

## Complementos V3

Meça antes/depois na mesma cena e dispositivo, com orçamento de CPU/GPU, memória e carregamento. Para malhas, verifique blender-game-optimization já disponível; não aplique limites de outro motor como se fossem universais.

Se o usuário fornecer argumentos, trate-os como a tarefa atual: $ARGUMENTS

## Composição com outros perfis

Quando o usuário chamar dois, três ou mais perfis nesta conversa, combine os conteúdos efetivamente carregados numa única tarefa. Não imponha limite de dois, não exija um perfil intermediário e não reinicie o planejamento ou duplique testes para cada perfil. O pedido atual define a plataforma e o escopo; cada perfil contribui com sua especialidade. Se algum perfil citado não tiver sido carregado, não afirme que ele está ativo. Perfis em contexto orientam o trabalho; isso não implica agentes paralelos.
