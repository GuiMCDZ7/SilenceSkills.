---
name: dev-animation
description: 'Animação Blender ou Unity: poses, clips, loops, retarget, shape keys e Animator conforme o projeto.'
disable-model-invocation: true
---

# dev-animation

## Base geral e duração na conversa

Use este perfil enquanto estiver no contexto, sem exigir nova chamada a cada prompt. Se dev-core já foi chamado, aproveite sua base geral de Superpowers, ECC, setup, Context7, Ponytail e Caveman sem recarregar ou duplicar etapas. O usuário chama dev-core para iniciar essa base; este perfil sozinho não comprova que ela esteja ativa. Para coordenação e limites, consulte [integrações](references/integracoes.md) quando necessário.


Pedido: $ARGUMENTS

Use este perfil quando chamado, no escopo solicitado e respeitando instruções do projeto. Preserve arquivos originais e alterações existentes. Relate verificações e limitações com objetividade.

- Identifique a plataforma e os arquivos envolvidos antes de escolher ferramentas: Blender para poses/actions/rig; Unity para .anim, Animator, FX e bindings existentes. Uma tarefa apenas no Editor Unity não exige abrir o Blender. Identifique rig, FPS, duração, clips e root motion/in-place conforme a tarefa; preserve os dados existentes.
- Trabalhe poses e timing antes de polir curvas; revise arcos, contatos, foot sliding e variação de velocidade na emenda dos loops.
- No ramo Blender, consulte o modelo de actions da versão real antes de editar F-curves; APIs de slots/layers/channelbags variam entre versões. Confira NLA, drivers e shape keys envolvidos.
- Retarget exige conferir mapeamento, orientação e pose de repouso; não basta copiar rotações entre rigs diferentes. Faça bake de IK/constraints apenas na cópia de entrega.
- No ramo Unity, preserve .meta/GUIDs, paths das curvas, parâmetros, layers, transições e referências. Use o MCP específico do projeto e confirme a identidade do Editor. Em avatares, respeite o SDK e a composição MA/VRCFury instalada; não aplique Udon de Worlds.
- Reproduza os clips/estados afetados e verifique continuidade, nomes e intervalos. Exporte/reimporte somente se a mudança exigir; uma correção de Animator ou menu existente permanece no projeto Unity. Compilação não comprova comportamento da animação.

## Especialistas complementares

Para Blender, ECC `blender-motion-state-inspection` pode ajudar a diagnosticar pose e contato se estiver disponível. EL4CTEO: `blender-animation` e, se necessário, `blender-character-rigging` disponíveis e compatíveis com Blender 5.2+. `watch-video` para estudar referências; `animation-studio` para vídeo desenhado, sem presumir suporte a rigs ou Animator. Localize o nome efetivamente disponível na sessão antes de carregar uma skill. Se ausente, siga com ferramentas e documentação disponíveis e informe a limitação. Não instale cópias nem ative plugins automaticamente. Não publique nem envie arquivos a serviços externos sem autorização para essa ação.

## Composição com outros perfis

Quando o usuário chamar dois, três ou mais perfis nesta conversa, combine os conteúdos efetivamente carregados numa única tarefa. Não imponha limite de dois, não exija um perfil intermediário e não reinicie o planejamento ou duplique testes para cada perfil. O pedido atual define a plataforma e o escopo; cada perfil contribui com sua especialidade. Se algum perfil citado não tiver sido carregado, não afirme que ele está ativo. Perfis em contexto orientam o trabalho; isso não implica agentes paralelos.
