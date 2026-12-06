---
name: dev-procedural
description: 'Geração procedural em Unity, Blender ou outras stacks: geometria, cenários, materiais, ruído e sistemas paramétricos.'
disable-model-invocation: true
---

# dev-procedural

## Base geral e duração na conversa

Use este perfil enquanto estiver no contexto, sem exigir nova chamada a cada prompt. Se dev-core já foi chamado, aproveite sua base geral de Superpowers, ECC, setup, Context7, Ponytail e Caveman sem recarregar ou duplicar etapas. O usuário chama dev-core para iniciar essa base; este perfil sozinho não comprova que ela esteja ativa. Para coordenação e limites, consulte [integrações](references/integracoes.md) quando necessário.


Pedido: $ARGUMENTS

Este perfil trata da lógica procedural, em conjunto com a plataforma escolhida pelo usuário. Se também foram chamados dev-unity e dev-shaders, use Unity como ambiente e o pipeline de shader do projeto; não mude a tarefa para Geometry Nodes.

- Identifique a stack e o tipo de saída: shader/material, mesh, instâncias, terreno, distribuição de objetos, animação ou dados. Confirme versão, parâmetros de controle, escala e objetivo visual.
- Defina seed quando aplicável, domínio/coordenadas, limites e comportamento dos parâmetros. Separe geração em editor/bake de execução em tempo real, conforme o projeto.
- Em Unity, aproveite o plugin Unity e APIs da versão instalada. Para shader procedural, use HLSL/Shader Graph e o render pipeline escolhido; alinhe ruído, UV/coordenadas, continuidade e custo com dev-shaders se ele estiver carregado.
- Em Blender, use Geometry Nodes/bpy e especialistas já disponíveis, verificando sockets, domains, fields e identificadores da versão. Preserve a rede editável e faça bake/realização de instâncias só quando necessário.
- Em outra stack, use as ferramentas/documentação correspondentes; não transplante APIs Unity ou Blender sem verificar.
- Teste uma amostra antes de gerar grande volume. Limite densidade, subdivisão, iterações e memória. Compare qualidade e custo em parâmetros extremos e no tamanho/escala de uso.
- Entregue um sistema reutilizável com parâmetros claros, resultado visual conferido e medições ou limites relevantes. Não refaça geração, planejamento ou testes que outro perfil já cobriu na mesma tarefa.

Recursos condicionais: Unity/Context7 para a engine; especialistas Blender como blender-geometry-nodes se já presentes e compatíveis; algorithmic-art para tarefas pertinentes de arte procedural. Não instale plugins nem carregue todos os recursos simultaneamente.

## Composição com outros perfis

Quando o usuário chamar dois, três ou mais perfis nesta conversa, combine os conteúdos efetivamente carregados numa única tarefa. Não imponha limite de dois, não exija um perfil intermediário e não reinicie o planejamento ou duplique testes para cada perfil. O pedido atual define a plataforma e o escopo; cada perfil contribui com sua especialidade. Se algum perfil citado não tiver sido carregado, não afirme que ele está ativo. Perfis em contexto orientam o trabalho; isso não implica agentes paralelos.
