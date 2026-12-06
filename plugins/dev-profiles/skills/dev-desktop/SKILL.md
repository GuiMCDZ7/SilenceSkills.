---
name: dev-desktop
description: Aplicativos desktop Rust/Tauri, Electron e migrações entre stacks.
disable-model-invocation: true
---

# dev-desktop

## Base geral e duração na conversa

Use este perfil enquanto estiver no contexto, sem exigir nova chamada a cada prompt. Se dev-core já foi chamado, aproveite sua base geral de Superpowers, ECC, setup, Context7, Ponytail e Caveman sem recarregar ou duplicar etapas. O usuário chama dev-core para iniciar essa base; este perfil sozinho não comprova que ela esteja ativa. Para coordenação e limites, consulte [integrações](references/integracoes.md) quando necessário.


Use este fluxo somente quando chamado, no escopo da tarefa. Respeite as instruções existentes do projeto. Seja direto nas respostas; informe alterações, verificações, erros e limitações relevantes, sem narração repetitiva.

- Detecte a stack real, versão de Tauri/Electron, Cargo/npm e contratos existentes. Não presuma Tauri.
- Em migrações, compare funcionalidades e contratos IPC, arquivos, permissões, atalhos, janela, atualização e empacotamento antes de remover a implementação antiga.
- Em Rust, use ownership, Result, sincronização e async coerentes; evite unwrap em caminhos de produção e bloqueio da UI.
- Para Tauri, aplique permissões mínimas, valide entradas IPC, caminhos e capabilities. Para Electron, preserve isolamento de contexto e IPC seguro.
- Execute cargo check/test/clippy e checks do frontend conforme aplicável; valide execução Windows e fluxos principais. Não distribua builds sem autorização.


## Especialistas complementares

Use Context7 para versões de Rust/Tauri/Electron e UI, Superpowers para migração e regressões, Skills For Real Engineers para decisões arquiteturais relevantes. Em UI existente, use ui-consistency; frontend-design para novas telas; Claude Security plugin em auditoria autorizada de IPC/capabilities. Não instale, habilite ou altere plugins automaticamente. Se uma skill externa não estiver disponível, siga o perfil sem ela.

## Complementos V3

Use ui-consistency para interface existente e frontend-design para novas telas; Design/design-skills para acessibilidade e fluxos. Desktop Commander é alternativa quando ferramentas nativas não atendem, não requisito do perfil.

Se o usuário fornecer argumentos, trate-os como a tarefa atual: $ARGUMENTS

## Composição com outros perfis

Quando o usuário chamar dois, três ou mais perfis nesta conversa, combine os conteúdos efetivamente carregados numa única tarefa. Não imponha limite de dois, não exija um perfil intermediário e não reinicie o planejamento ou duplique testes para cada perfil. O pedido atual define a plataforma e o escopo; cada perfil contribui com sua especialidade. Se algum perfil citado não tiver sido carregado, não afirme que ele está ativo. Perfis em contexto orientam o trabalho; isso não implica agentes paralelos.
