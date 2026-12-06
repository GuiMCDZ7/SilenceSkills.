---
name: dev-mcp
description: Criar ou revisar servidores MCP, schemas de ferramentas, autenticação e integração.
disable-model-invocation: true
---

# dev-mcp

## Base geral e duração na conversa

Use este perfil enquanto estiver no contexto, sem exigir nova chamada a cada prompt. Se dev-core já foi chamado, aproveite sua base geral de Superpowers, ECC, setup, Context7, Ponytail e Caveman sem recarregar ou duplicar etapas. O usuário chama dev-core para iniciar essa base; este perfil sozinho não comprova que ela esteja ativa. Para coordenação e limites, consulte [integrações](references/integracoes.md) quando necessário.


Pedido: $ARGUMENTS

Use este perfil quando chamado, no escopo solicitado e respeitando instruções do projeto. Preserve arquivos originais e alterações existentes. Relate verificações e limitações com objetividade.

- Identifique transporte, SDK/versão, cliente alvo, capacidades e serviço que o servidor deve expor.
- Defina ferramentas com entradas/saídas claras, erros úteis, limites de volume e cancelamento. Restrinja o acesso ao escopo necessário.
- Preserve segredos fora do código e logs; diferencie credenciais do serviço e permissões do cliente. Teste entradas inválidas e respostas do serviço.
- Valide descoberta e execução pelo cliente/inspector disponível. Documente como configurar, sem alterar clientes ou publicar o servidor além do pedido autorizado.

## Especialistas complementares

`mcp-builder` se já habilitado para criar servidores; Plugin Management para empacotamento/configuração solicitado. Context7 para SDKs. Usar um MCP já existente não requer construir nem instalar outro. Localize o nome efetivamente disponível na sessão antes de carregar uma skill. Se ausente, siga com ferramentas e documentação disponíveis e informe a limitação. Não instale cópias nem ative plugins automaticamente. Não publique nem envie arquivos a serviços externos sem autorização para essa ação.

## Composição com outros perfis

Quando o usuário chamar dois, três ou mais perfis nesta conversa, combine os conteúdos efetivamente carregados numa única tarefa. Não imponha limite de dois, não exija um perfil intermediário e não reinicie o planejamento ou duplique testes para cada perfil. O pedido atual define a plataforma e o escopo; cada perfil contribui com sua especialidade. Se algum perfil citado não tiver sido carregado, não afirme que ele está ativo. Perfis em contexto orientam o trabalho; isso não implica agentes paralelos.
