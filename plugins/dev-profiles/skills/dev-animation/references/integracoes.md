# Coordenação da base geral V3.3

## Onde entra a base

O usuário chama dev-core uma vez no começo de cada conversa. Core carrega a base geral abaixo. Um perfil de especialidade, como dev-vrchat-avatar, dev-shaders ou dev-web, aproveita a base já carregada e acrescenta seu domínio; não recarrega os seis complementos por turno. Usar um perfil especializado sozinho não significa que dev-core foi chamado ou que a base inteira já foi carregada.

## Seis complementos padrão de dev-core

| Complemento existente | Responsabilidade |
|---|---|
| Superpowers | Método de trabalho: entender o pedido, planejar proporcionalmente, investigar bugs, implementar e verificar |
| ECC (Everything Claude Code) | Base conjunta de engenharia: padrões, implementação e revisão/verificação adequadas à stack |
| Claude Code Setup | Análise inicial do projeto e dos recursos adequados; recomendação, não configuração automática |
| Context7 | Documentação de versões e APIs quando a tarefa exigir consulta |
| Ponytail | Implementação completa com menos código novo e reaproveitamento do projeto |
| Caveman | Comunicação objetiva; detalhes, erros e evidências preservados; opt-out manual respeitado |

Superpowers e ECC fazem parte da base por padrão; nenhum deles é reduzido a um recurso usado só quando o outro falhar. Coordene uma única sequência de trabalho. Ambos podem contribuir com suas orientações sem gerar dois planos ou executar os mesmos testes/revisões duas vezes.

## Primeiro contato com o projeto

Na primeira tarefa pertinente, localize as skills reais e recursos expostos na sessão. Se o usuário pediu apenas carregar o perfil e aguardar, aguarde; não inicie análise antes da tarefa. Se o projeto ainda não foi identificado, não invente versões nem caminhos.

- **Setup:** use a skill existente `claude-automation-recommender`, do plugin `claude-code-setup`, uma vez para análise inicial em modo de leitura. Ela identifica stack, estrutura e recursos úteis. Reaproveite instruções/diagnóstico já existentes. Resuma apenas achados relevantes; não produza um novo catálogo de recomendações a cada prompt. Não crie CLAUDE.md, regras, hooks, MCPs, agentes ou instalações sem pedido específico. Refaça a análise só se o projeto ou sua configuração mudar materialmente.
- **Superpowers:** localize `using-superpowers` e as skills pertinentes à tarefa, como `systematic-debugging`, `writing-plans` e `verification-before-completion`, quando disponíveis. Não invente um comando genérico /superpowers; use os nomes/namespace expostos. Preserve o planejamento e as verificações já feitos.
- **ECC:** descubra os componentes reais da versão instalada. Referências possíveis são `coding-standards`, `search-first`, `tdd-workflow` e `verification-loop`, quando cabíveis. ECC é uma biblioteca, não um slash command /ecc ou /scc. Adapte exemplos à stack; não rode npm ou TypeScript numa tarefa Unity/Blender só porque estão no exemplo. Não transforme uma explicação ou uma pequena edição visual em uma sequência de testes sem relação.
- **Context7:** confira skill ou ferramentas disponíveis para consultar documentação. Consultas são feitas quando há dúvida de API/versão ou necessidade concreta de fonte; não baixe documentação de todas as bibliotecas no primeiro prompt.
- **Ponytail:** carregue a orientação existente para código; preserve requisitos, erros, segurança e validação. Não force nível ultra nem reative após opt-out. Em tarefas sem código, não imponha uma etapa de implementação artificial.
- **Caveman:** siga o estado escolhido no dev-core. Se o usuário pedir detalhes, explique com a profundidade solicitada. Para desligar só o estilo, prefira “desativar Caveman” ou `--caveman=off`. “normal mode” pode afetar também Ponytail pela definição do próprio plugin.

## Carregamento e limites reais

Uma instalação baixada, um cache presente e uma skill disponível na sessão são estados diferentes. Carregue os complementos existentes pelo mecanismo de skills quando o host permitir. Se leitura direta de SKILL.md acessível for suportada, identifique isso como orientação aplicada por leitura; não finja invocação nativa. Se um recurso exigir chamada manual, estiver desabilitado/bloqueado ou não for acessível, informe qual falta; não contorne bloqueios nem reinstale por inferência.

Esta coordenação não altera configurações reais, hooks de plugins, permissões, memória, projetos ou regras globais. Não autoriza publicação, commits, instalação de dependências ou agentes paralelos fora do pedido. Outros plugins de engenharia podem cobrir necessidades específicas sem duplicar a base.

As instruções persistem nesta conversa enquanto estiverem no contexto. Não releia o mesmo conteúdo em toda mensagem. Em conversa nova, o usuário chama core e as especialidades novamente; após compactação, recarregue apenas se o conteúdo necessário tiver sido perdido.
