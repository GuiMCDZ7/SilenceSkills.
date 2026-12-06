---
name: dev-blender
description: Coordenar tarefas Blender e escolher recursos de modelagem, texturas, rigging, animação, procedural e exportação.
disable-model-invocation: true
---

# dev-blender

## Base geral e duração na conversa

Use este perfil enquanto estiver no contexto, sem exigir nova chamada a cada prompt. Se dev-core já foi chamado, aproveite sua base geral de Superpowers, ECC, setup, Context7, Ponytail e Caveman sem recarregar ou duplicar etapas. O usuário chama dev-core para iniciar essa base; este perfil sozinho não comprova que ela esteja ativa. Para coordenação e limites, consulte [integrações](references/integracoes.md) quando necessário.


Pedido: $ARGUMENTS

Esta é a rota de criação e edição diretamente no Blender. Use Blender local e as ferramentas já instaladas. Confirme Blender, arquivo/cena aberta, unidade, escala, eixo e destino. Preserve o .blend original e alterações da sessão. Use MCP já conectado para trabalho na cena aberta; sem MCP, use Blender local em segundo plano quando disponível. Skills fornecem instruções; não instalam Blender nem criam conexão com o Editor.

Para criação a partir de imagens, priorize a skill local `blender-image-to-3d` já existente. Confira proporções, silhueta e vistas de referência antes de detalhar; registre o que foi inferido. Não reinstale nem copie seus scripts para outra pasta de skills.

Se `blender-core` de EL4CTEO já estiver disponível e for compatível com a versão instalada, use-o para ambiente e selecione só o especialista necessário. Consulte [catálogo verificado](references/catalogo-3d.md) para nomes reais e compatibilidade. Não aplique APIs 5.x automaticamente a Blender 4.x.

| Tarefa | Perfil manual sugerido |
|---|---|
| Malha, escultura, cenário, prop | /dev-profiles:dev-modeling |
| UV, PBR, pintura, baking | /dev-profiles:dev-texturing |
| Esqueleto, pesos, face | /dev-profiles:dev-rigging |
| Keyframes, clips, loops | /dev-profiles:dev-animation |
| Geometry Nodes e geração parametrizada | /dev-profiles:dev-procedural |
| Otimização e entrega para engine | /dev-profiles:dev-assets |

Faça apenas etapas necessárias. Organize coleções, nomes, pivôs e materiais; preserve modificadores e rig no arquivo mestre. Revise com renders/vistas e medições, exporte uma cópia e confira reimportação quando aplicável. Relate arquivo salvo, versões, validações e limitações reais.

Modele e refine diretamente no Blender; este perfil não usa geração externa. Escolha entre descrição, imagens de referência e edição de um asset pronto pelo pedido; leia [modelagem local](references/modelagem-local.md) quando for criar ou reconstruir uma malha. Para localizar o executável no Windows ou executar scripts em segundo plano, leia [execução local](references/runtime-local.md); use a instalação já existente, sem alterar PATH ou regras globais. watch-video serve para referências em vídeo. animation-studio não é rigging 3D. Não instale plugins ou altere permissões por conta deste perfil.

## Composição com outros perfis

Quando o usuário chamar dois, três ou mais perfis nesta conversa, combine os conteúdos efetivamente carregados numa única tarefa. Não imponha limite de dois, não exija um perfil intermediário e não reinicie o planejamento ou duplique testes para cada perfil. O pedido atual define a plataforma e o escopo; cada perfil contribui com sua especialidade. Se algum perfil citado não tiver sido carregado, não afirme que ele está ativo. Perfis em contexto orientam o trabalho; isso não implica agentes paralelos.
