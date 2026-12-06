# Fluxos Atelier adaptados para projetos existentes

Selecione o fluxo pelo pedido, não execute a lista inteira. Esta adaptação preserva decisões úteis do Atelier e substitui a dependência do workspace por ferramentas Unity/Blender disponíveis. Nenhuma pasta Atelier, plugin vrc-skills ou kit de scripts próprio é requisito. Os nomes abaixo indicam a origem conceitual; são fluxos internos deste perfil, não novos slash commands nem invocações nativas confirmadas.

## Importar, preparar e vestir

- **import-vendor-asset:** confira formato, dependências e pacotes de materiais antes de importar. Use o importador do Editor para manter GUIDs; observe colisões entre versões do mesmo pacote. Preserve o pacote original e use o local de assets adotado pelo projeto. Não execute instaladores/patchers do fornecedor automaticamente.
- **own-base:** para uma alteração durável na base, faça uma cópia editável suficiente para a tarefa. Confira humanoid, Avatar Descriptor, materiais e referências após a troca. Não normalize toda a base, remova partes de identidade nem limpe blueprint ID por consequência de editar um avatar.
- **own-mergeable:** prepare uma roupa, cabelo ou acessório editável quando precisar mudar geometria. Separe a referência do corpo do objeto a exportar; mantenha armature, materiais, dinâmica e animações necessárias ao acessório. Copiar material e copiar geometria são decisões independentes.
- **compose-mergeable:** para uma peça já pronta, prefira composição não destrutiva usando Modular Avatar ou VRCFury conforme o asset e o projeto. Verifique ossos de encaixe, escala, paths de animação, referências e parâmetros. Não troque o framework só por preferência do exemplo original. Uma peça pode estar certa em T-pose e quebrar ao se mover.
- **map-outfit-shapes:** mapeie como blendshapes, estados FX e componentes MA/VRCFury afetam corpo e roupa. Registre dependências antes de esconder malhas ou criar toggles. Peso zero no Editor não prova ausência de efeito; a animação ou o build pode mudar o valor. Não apague cobertura necessária quando a roupa puder ser desligada.

## Aparência e controles

- **own-material:** se for apenas escolher uma variante pronta, troque a referência. Para editar a aparência, copie o material e só as texturas que realmente mudarem, mantendo o original. Confira shader, propriedades, máscaras, transparência e plataforma alvo. Conversão para Poiyomi ou outro shader precisa atender ao pedido, não ser uma etapa obrigatória.
- **author-menu:** inventarie controles/parâmetros existentes e suas dependências antes de adicionar menus, toggles e radiais. Defina nomes sem colisão, valor inicial, saved/synced, submenu e o componente que controla o recurso. Conte os parâmetros do avatar resultante, não apenas os declarados em um asset isolado. Teste cada controle afetado e o retorno ao estado esperado.
- **author-gimmick:** para uma interação nova com contacts, grabs, constraints, props ou pets, defina estados locais/sincronizados e transições. Construa um módulo com limites claros; confira posse, sincronização, estado inicial e parâmetros conforme os recursos do SDK. Use Animator/FX e componentes de avatar, não Udon.
- **own-gimmick:** antes de cortar ou alterar um sistema existente, identifique quais layers, parâmetros, clips, menus e objetos dependem uns dos outros. Copie a parte editada e preserve o fechamento das referências; remover só o objeto visível pode deixar curvas e estados dirigindo alvos errados.

## Geometria, ajuste e física

- **fix-clipping:** localize onde e em qual pose/movimento ocorre. Separe erro de estado FX/blendshape, mau encaixe, pesos e dinâmica. Use a correção reversível adequada à causa; aumentar collider ou encolher o corpo sem diagnóstico pode agravar o problema. Avalie a peça composta no estado que reproduz o defeito.
- **weightpaint:** corrija pesos de skin quando a deformação mostrar esse problema. Preserve ossos auxiliares e influências próprias da peça, avalie regiões e grupos antes de transferir e compare poses antes/depois. Não execute transferência de pesos em toda roupa automaticamente. Consulte blender-avatar.md.
- **rig-skirt:** para uma reconstrução de física de saia/avental, meça custo e comportamento do rig atual. Escolha ajustes de PhysBones, constraints e colliders compatíveis com o resultado pedido. Refaça o rig apenas se necessário; teste pernas, inclinação, movimento e toggles contra a referência anterior.
- **reproportion:** ajuste proporções numa cópia com parâmetros recuperáveis, mantendo roupas e base coerentes. Confira posição no chão, escala, bone rest pose, IK e shape keys depois. Uma mudança só na base pode invalidar todo o conjunto de roupas.
- **mochifit:** adaptação entre bases de topologia diferente requer ferramenta/perfis apropriados ou outro método de fitting realmente disponível. MochiFitter não está incluído neste perfil. Se estiver instalado, leia sua versão e documentação; não prometa conversão arbitrária nem baixe uma ferramenta comercial automaticamente. Ajustes simples no Blender podem atender a tarefas menores sem esse sistema.
- **shoot-thumbnail:** quando solicitado, enquadre o avatar com pose, expressão e fundo adequados e confira a imagem final. Uma thumbnail não valida rig, clipping ou funcionamento do avatar.

## Verificação e limites

Escolha a evidência proporcional: inspecionar assets e bindings; avaliar a composição num clone pelo fluxo SDK suportado; entrar em Play/Gesture Manager quando isso responder à mudança; testar no VRChat quando depender do cliente ou de rede. A prévia sem build não resolve todos os componentes de MA/VRCFury. Preserve o original e informe o que o teste cobre.

O perfil não inclui os automatismos de upload-avatar, showcase-record e fitting-session do ambiente original. Publicar, gravar tela e executar campanhas com agentes não decorrem de editar um avatar. Se forem solicitados, trate como tarefas separadas com ferramentas e autorização adequadas; não herde permissões, contas, caminhos ou convenções do autor.

Origem: [Atelier](https://github.com/Ryan6-VRC/atelier) e [vrc-skills](https://github.com/Ryan6-VRC/vrc-skills), Ryan6-VRC, MIT. A adaptação é própria para este perfil; hashes de origem e licença estão em [fontes](atelier-fontes.json) e [licença](atelier-LICENSE.txt).
