---
name: dev-unity
description: Desenvolvimento geral em Unity/C#, cenas, prefabs, componentes e Editor.
disable-model-invocation: true
---

# dev-unity

## Base geral e duração na conversa

Use este perfil enquanto estiver no contexto, sem exigir nova chamada a cada prompt. Se dev-core já foi chamado, aproveite sua base geral de Superpowers, ECC, setup, Context7, Ponytail e Caveman sem recarregar ou duplicar etapas. O usuário chama dev-core para iniciar essa base; este perfil sozinho não comprova que ela esteja ativa. Para coordenação e limites, consulte [integrações](references/integracoes.md) quando necessário.


Use este fluxo somente quando chamado, no escopo da tarefa. Respeite as instruções existentes do projeto. Seja direto nas respostas; informe alterações, verificações, erros e limitações relevantes, sem narração repetitiva.

- Leia ProjectSettings/ProjectVersion.txt, Packages/manifest.json, pacotes instalados e pipeline de renderização. Não atualize versões sem autorização.
- Confirme que a cena/projeto aberto no Unity MCP corresponde ao diretório real editado, especialmente se houver worktree.
- Preserve GUIDs, arquivos .meta, referências serializadas e overrides de prefab; não edite cenas por YAML quando ferramentas de Editor forem mais seguras.
- Separe código runtime e Editor; evite alocações por frame, Find repetido e dependências desnecessárias.
- Verifique Console, compilação, referências e Play Mode; saia do Play Mode antes de finalizar se você o iniciou.
- Não faça build, upload ou alterações externas irreversíveis sem autorização, exceto builds locais de teste previstos no escopo.


## Especialistas complementares

Use as skills do plugin Unity para tarefas compatíveis com a versão instalada. Consulte documentação Unity e dos pacotes via Context7 quando indexados, ou fontes oficiais. Aproveite o fluxo Superpowers já carregado no core para diagnóstico, planejamento e validação. Não presuma que o plugin Unity fornece um MCP conectado. Não instale, habilite ou altere plugins automaticamente. Se uma skill externa não estiver disponível, siga o perfil sem ela.

## Complementos V3

Escolha somente a skill Unity do subsistema afetado, verificando sua presença. Unity e conexão com o Editor são capacidades distintas: um plugin de instruções não comprova controle do Editor. Para assets, sugira /dev-profiles:dev-assets; para UI, /dev-profiles:dev-ui. Não inicie migração de render pipeline por recomendação genérica.

Se o usuário fornecer argumentos, trate-os como a tarefa atual: $ARGUMENTS

## Composição com outros perfis

Quando o usuário chamar dois, três ou mais perfis nesta conversa, combine os conteúdos efetivamente carregados numa única tarefa. Não imponha limite de dois, não exija um perfil intermediário e não reinicie o planejamento ou duplique testes para cada perfil. O pedido atual define a plataforma e o escopo; cada perfil contribui com sua especialidade. Se algum perfil citado não tiver sido carregado, não afirme que ele está ativo. Perfis em contexto orientam o trabalho; isso não implica agentes paralelos.
