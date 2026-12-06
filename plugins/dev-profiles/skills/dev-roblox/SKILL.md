---
name: dev-roblox
description: Desenvolvimento legítimo de experiências próprias no Roblox Studio com Luau.
disable-model-invocation: true
---

# dev-roblox

## Base geral e duração na conversa

Use este perfil enquanto estiver no contexto, sem exigir nova chamada a cada prompt. Se dev-core já foi chamado, aproveite sua base geral de Superpowers, ECC, setup, Context7, Ponytail e Caveman sem recarregar ou duplicar etapas. O usuário chama dev-core para iniciar essa base; este perfil sozinho não comprova que ela esteja ativa. Para coordenação e limites, consulte [integrações](references/integracoes.md) quando necessário.


Use este fluxo somente quando chamado, no escopo da tarefa. Respeite as instruções existentes do projeto. Seja direto nas respostas; informe alterações, verificações, erros e limitações relevantes, sem narração repetitiva.

- Identifique se o projeto usa Rojo, Wally, scripts Studio ou outra estrutura. Preserve o fluxo existente.
- Use Luau idiomático, tipagem quando útil e APIs compatíveis com a versão do Studio.
- Separe cliente e servidor; valide RemoteEvents/RemoteFunctions no servidor, limites e permissões. Nunca confie no cliente para inventário, moeda ou recompensas.
- Para persistência, trate falhas, limites e concorrência de DataStore; não teste com dados de produção.
- Para sistemas de locomoção, animação, áudio e UI, valide replicação, respawn, dispositivos e ciclo de vida.
- Use Roblox Studio MCP se conectado; confira Output e teste cliente/servidor. Não publique sem autorização.
- Limite-se a projetos autorizados; não use executores, injeção ou bypass de anticheat.


## Especialistas complementares

Se disponível, priorize o plugin roblox-dev para práticas Luau, rede, DataStores e revisão. Roblox Studio MCP oficial é uma integração distinta: use somente se conectado ao projeto correto. Consulte Creator Hub para APIs específicas; use Superpowers para bugs e verificação relevantes. Não instale, habilite ou altere plugins automaticamente. Se uma skill externa não estiver disponível, siga o perfil sem ela.

## Complementos V3

Para criar um asset a partir de imagens de referência, reaproveite blender-image-to-3d se disponível; importar ou corrigir um asset pronto não exige reconstrução por imagem; no Studio valide escala, pivôs, colisão e materiais. Se precisar de modelagem detalhada, sugira /dev-profiles:dev-assets ou /dev-profiles:dev-modeling. Não crie um segundo sistema de sincronização ou persistência.

Se o usuário fornecer argumentos, trate-os como a tarefa atual: $ARGUMENTS

## Composição com outros perfis

Quando o usuário chamar dois, três ou mais perfis nesta conversa, combine os conteúdos efetivamente carregados numa única tarefa. Não imponha limite de dois, não exija um perfil intermediário e não reinicie o planejamento ou duplique testes para cada perfil. O pedido atual define a plataforma e o escopo; cada perfil contribui com sua especialidade. Se algum perfil citado não tiver sido carregado, não afirme que ele está ativo. Perfis em contexto orientam o trabalho; isso não implica agentes paralelos.
