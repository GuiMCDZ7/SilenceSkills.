# Instalar na outra conta do Claude

## Instalar pelo marketplace do Claude

1. Entre na conta do Claude em que deseja usar o pacote.
2. Abra **Plugins → Adicionar/Add → Adicionar marketplace/Add marketplace**.
3. Escolha a opção de repositório e cole **https://github.com/GuiMCDZ7/SilenceSkills.**.
4. Sincronize o marketplace, abra **Dev Profiles** e conclua **Adicionar/Instalar**.
5. Confira o plugin habilitado em Seus plugins e abra uma conversa nova.

Nome do marketplace: `dev-profiles-marketplace`. Plugin: `dev-profiles`.

Na aba Code, use uma sessão local para trabalhar nos arquivos do projeto e acessar seus MCPs Blender/Unity. A instalação do plugin não executa o instalador pessoal deste repositório e não instala cópias dos complementos externos.

### Comandos

O Claude acrescenta o nome do plugin aos comandos:

```text
/dev-profiles:dev-core
/dev-profiles:dev-vrchat-avatar
/dev-profiles:dev-shaders
/dev-profiles:dev-blender
```

Envie os perfis que deseja em mensagens separadas na mesma conversa e depois descreva a tarefa. Não precisa repeti-los em todo prompt enquanto as instruções permanecerem no contexto. O Core mantém Caveman por padrão quando o complemento estiver disponível; diga “desativar Caveman” para desligar só o estilo.

Os comandos pessoais antigos, como `/dev-core`, podem continuar existindo neste PC. Para usar a edição instalada pelo marketplace, selecione `/dev-profiles:dev-core`. O pacote não remove seus arquivos pessoais.


## 1. Entrar na conta que será usada

Abra o Claude Desktop, entre na outra conta e abra Plugins ou Personalizar/Customize. Os nomes do menu variam com a versão. Faça a instalação dos complementos nessa conta pelo catálogo do Claude.

Os plugins adicionados pela interface do Claude ficam na conta. A instalação pessoal antiga mantém comandos dev-* no computador. A edição de marketplace fornece os comandos dev-profiles:dev-* pelo plugin associado à conta. No mesmo usuário do Windows, não é necessário reinstalar esses perfis só porque a conta mudou. Em outro computador, instale o pacote deste repositório.

[Como o Claude salva os plugins na conta](https://support.claude.com/en/articles/13837440-use-plugins-in-claude).

## 2. Adicionar os seis recursos da base

Procure os nomes abaixo em Descobrir/Discover. Abra cada resultado, confira o autor e use Adicionar/Instalar. Depois confira em Seus plugins se o recurso está instalado e habilitado; aparecer apenas como adicionado ao catálogo pode não concluir a instalação.

| Recurso | Para que serve | Fonte do autor |
|---|---|---|
| superpowers | Método de desenvolvimento, depuração e verificação. | [Abrir fonte](https://github.com/obra/superpowers) |
| ecc | Padrões de engenharia e componentes adequados à stack. | [Abrir fonte](https://github.com/affaan-m/ECC) |
| claude-code-setup | Diagnóstico inicial do projeto em leitura e recomendações. | [Abrir fonte](https://github.com/anthropics/claude-plugins-official) |
| context7 | Documentação atual de APIs; é também uma integração MCP. | [Abrir fonte](https://github.com/upstash/context7) |
| ponytail | Implementação com reaproveitamento e menos código novo. | [Abrir fonte](https://github.com/DietrichGebert/ponytail) |
| caveman | Respostas curtas; opt-out manual. | [Abrir fonte](https://github.com/akramsystems/caveman) |

Context7 também pode aparecer em Conectores. Use uma integração Context7 e conclua o login se for solicitado. Se ela já estiver funcionando, aproveite a conexão existente. Não é preciso adicionar duas integrações equivalentes.

Se um plugin não aparecer na busca, abra a fonte do autor na tabela. Se a sua interface oferecer adicionar um marketplace por URL, use a origem documentada pelo autor. Se oferecer envio de ZIP, use o pacote de plugin publicado pelo autor, com .claude-plugin/plugin.json na raiz do plugin. Uma biblioteca inteira de skills não vira automaticamente um plugin instalável: siga o formato de instalação documentado na fonte.

Os comandos de terminal `claude plugin install` e `/plugin install` são mecanismos de instalação do Claude Code na máquina. Eles não adicionam o recurso à sua conta no site. Para reproduzir a configuração vinculada à conta, faça a adição pela interface do Claude. [Diferença documentada](https://code.claude.com/docs/en/plugins/install#plugins-from-your-claudeai-account).

## 3. Adicionar as especialidades que você usa

Estes são os demais plugins encontrados no conjunto anterior. Você pode adicioná-los para reproduzir esse conjunto completo. Eles não são todos necessários para começar um projeto e o Core não deve carregar bibliotecas inteiras sem relação com a tarefa.

| Recurso | Para que serve | Fonte do autor |
|---|---|---|
| animation-studio | Vídeo desenhado por código; distinto da animação 3D no Blender. | [Abrir fonte](https://github.com/i-afaqrashid/claude-animation-studio) |
| anti-ai-writing | Revisar o estilo de textos. | [Abrir fonte](https://github.com/avectats7/anti-ai-writing) |
| claude-md-management | Manutenção de instruções quando solicitada. | [Abrir fonte](https://github.com/anthropics/claude-plugins-official) |
| claude-security | Revisão de segurança quando necessária. | [Abrir fonte](https://github.com/anthropics/claude-plugins-official) |
| cowork-plugin-management | Criar e adaptar plugins quando solicitado. | [Abrir fonte](https://github.com/anthropics/knowledge-work-plugins) |
| design | Fluxos de design, UX e acessibilidade. | [Abrir fonte](https://github.com/anthropics/knowledge-work-plugins) |
| design-skills | Pesquisa, crítica e trabalho de UX. | [Abrir fonte](https://github.com/cuellarfr/design-skills) |
| desktop-commander | Ferramentas de terminal e arquivos via MCP. | [Abrir fonte](https://github.com/wonderwhy-er/DesktopCommanderMCP) |
| engineering | Arquitetura, revisão e documentação técnica. | [Abrir fonte](https://github.com/anthropics/knowledge-work-plugins) |
| frontend-design | Criação de interfaces web. | [Abrir fonte](https://github.com/anthropics/claude-plugins-official) |
| mattpocock-skills | Práticas de engenharia e investigação de requisitos. | [Abrir fonte](https://github.com/mattpocock/skills) |
| product-management | Especificações e planejamento de produto. | [Abrir fonte](https://github.com/anthropics/knowledge-work-plugins) |
| reverse-engineering | Analisar e decompilar arquivos conforme o formato. | [Abrir fonte](https://github.com/EncidXVII/claude-reverse-engineering-skill) |
| roblox-dev | Desenvolvimento Roblox/Luau. | [Abrir fonte](https://github.com/ivar-anon/roblox-dev) |
| skill-creator | Criar e revisar skills quando solicitado. | [Abrir fonte](https://github.com/anthropics/claude-plugins-official) |
| superdesign | Design e implementação de interfaces. | [Abrir fonte](https://github.com/superdesigndev/superdesign-skill) |
| ui-consistency | Manter a interface coerente com o projeto. | [Abrir fonte](https://github.com/kamenkurtev/ui-consistency) |
| unity | Orientações da plataforma Unity; não substitui a conexão MCP do projeto. | [Abrir fonte](https://github.com/Unity-Technologies/unity-agent-plugin) |
| unslop | Refinar a aparência de interfaces em dev-web. | [Abrir fonte](https://github.com/heydamir/unslop) |
| watch-video | Analisar referências em vídeo; dependências conforme o autor. | [Abrir fonte](https://github.com/MarcinSufa/claude-watch-video) |
| zizi-skills | Planejamento, revisão e continuidade do trabalho. | [Abrir fonte](https://github.com/ziazon/zizi-skills) |

As versões em plugins-externos.json registram as fontes usadas na preparação. Instale as versões oferecidas pelo autor e confira os nomes de skills disponíveis na sessão; elas podem mudar.

## 4. Conferir Blender e avatar

Neste mesmo PC, o Blender e a skill pessoal blender-image-to-3d continuam instalados. A troca de conta não apaga essas instalações locais. Essa skill adicional é de [majidmanzarpour/blender-game-skills](https://github.com/majidmanzarpour/blender-game-skills) e não é redistribuída neste repositório. Em outro computador, instale-a pela fonte do autor se quiser criação guiada por imagens.

Os especialistas de [EL4CTEO/blender-skills](https://github.com/EL4CTEO/blender-skills) são complementos opcionais para modelagem, UVs, materiais, rig e animação. Escolha uma versão compatível com o Blender instalado. O catálogo de recursos 3D dos perfis registra as referências consultadas; presença de uma referência não significa que a biblioteca foi instalada.

Os fluxos Atelier adaptados já acompanham dev-vrchat-avatar. Não precisa baixar um ambiente Atelier separado para usar esse perfil. O controle real depende das ferramentas Blender e Unity disponíveis na sessão.

O MCP do Blender usa a conexão fixa existente. A Unity usa a conexão de cada projeto: abra o projeto correto e confira qual Editor está conectado. O pacote não transforma essas conexões da Unity numa conexão global e não altera suas configurações. Não há geração por Meshy neste conjunto.

## 5. Instalação pessoal alternativa, sem o plugin

Esta alternativa só é necessária para skills pessoais sem instalação pelo marketplace. Os comandos pessoais usam nomes como /dev-core.

1. Baixe ou clone este repositório e extraia o ZIP inteiro, se usar ZIP.
2. Abra SIMULAR.cmd para ver o plano.
3. Abra INSTALAR.cmd para aplicar a instalação com backup e preservação de personalizações.
4. Mantenha cada SKILL.md com suas referências. O instalador não baixa os plugins das tabelas.
5. Termine trabalhos em andamento e reabra o Claude. Abra uma sessão local na aba Code e selecione o projeto.

Blender, Unity, Node, ILSpy e outros programas são instalações próprias da máquina. Neste PC eles foram preservados. Em outro computador, instale as dependências adequadas ao trabalho. [Blender](https://www.blender.org/download/), [Unity](https://unity.com/download), [Node](https://nodejs.org/en/download) e [ILSpy](https://github.com/icsharpcode/ILSpy) são fontes dos respectivos projetos. ILSpy é usado no fluxo pertinente de decompilação; este guia não fixa um jogo ou projeto de exemplo.

## 6. Conferir antes de começar

1. Na nova conta, confira os complementos em Seus plugins e o Context7 conectado quando precisar de documentação.
2. No Claude Code local, digite / e procure dev-core e os perfis desejados.
3. Envie /dev-profiles:dev-core. Acrescente, por exemplo, /dev-profiles:dev-vrchat-avatar em outra mensagem na mesma conversa.
4. Se quiser confirmar o estilo diretamente, use /caveman:caveman. Para desligar só o estilo, diga “desativar Caveman”.
5. Continue com mensagens normais. Os perfis não precisam ser repetidos a cada mensagem enquanto as orientações estiverem no contexto. Em um chat novo, chame novamente os perfis desejados.

Core coordena instruções e chamadas conforme a tarefa. Disponibilidade não comprova carregamento, e carregamento não garante que o modelo siga cada orientação em toda resposta. Se algum recurso não estiver disponível, o perfil deve informar a limitação. A integração não exige um perfil intermediário para combinar duas, três ou mais especialidades.
