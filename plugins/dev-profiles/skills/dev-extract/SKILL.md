---
name: dev-extract
description: Extrair, recuperar e converter recursos de arquivos, pacotes, aplicativos e jogos locais de diferentes formatos.
disable-model-invocation: true
---

# dev-extract

## Base geral e duração na conversa

Use este perfil enquanto estiver no contexto, sem exigir nova chamada a cada prompt. Se dev-core já foi chamado, aproveite sua base geral de Superpowers, ECC, setup, Context7, Ponytail e Caveman sem recarregar ou duplicar etapas. O usuário chama dev-core para iniciar essa base; este perfil sozinho não comprova que ela esteja ativa. Para coordenação e limites, consulte [integrações](references/integracoes.md) quando necessário.


Pedido: $ARGUMENTS

Use este perfil para recuperar recursos ou dados de arquivos, aplicações, jogos, instaladores ou pacotes que o usuário possa analisar. O fluxo é genérico: nenhum jogo ou programa específico é obrigatório. Identifique a entrada e o resultado desejado: código para estudo, modelos, materiais, imagens, áudio, textos, animações ou dados estruturados.

## Escolha o recurso existente

- Se a tarefa for decompilar, desmontar ou entender software compilado, aproveite a skill `/reverse-engineering` já instalada. Ela cobre vários tipos de binários, bytecode e frameworks; não crie um segundo pacote de engenharia reversa. Verifique o nome efetivamente exposto na sessão, que pode incluir namespace.
- Se o usuário já chamou reverse-engineering, use o fluxo carregado e acrescente a recuperação/conversão necessária. Caso ela não esteja disponível nesta sessão, informe a limitação e use as ferramentas existentes; não alegue que carregou uma skill que não leu. Com invocação manual exigida pelo host, peça ao usuário chamar o comando real.
- Faça inventário de scripts, extratores, catálogos e ferramentas já presentes antes de sugerir instalação. Leia [mapa de formatos e ferramentas](references/formatos-e-ferramentas.md) somente para as opções relevantes.

## Recuperação

1. Identifique formato e versão pelo conteúdo/cabeçalho, não apenas pela extensão. Separe contêiner, compressão, serialização, bytecode, código nativo e criptografia; erros de parser não provam criptografia.
2. Preserve a entrada e grave resultados em pasta separada. Para arquivos/pacotes, normalize nomes e mantenha os caminhos de saída dentro do destino. Não execute o programa apenas para enumerar recursos.
3. Extraia uma amostra e registre identificadores de origem para evitar colisão de nomes. Resolva dependências necessárias: por exemplo mesh/material/textura/rig, classes e recursos, arquivos externos ou índices de pacote.
4. Escolha o conversor pelo formato de destino. Não prometa recuperação do projeto-fonte original, shaders idênticos ou exportação completa só porque o arquivo abriu. Trabalhe apenas nos tipos de recurso solicitados.
5. Valide o conteúdo recuperado com um leitor/importador independente quando disponível: tamanho e estrutura, imagens, duração de áudio, contagens e dimensões 3D, rig/clips ou dados legíveis. Para assets 3D use o perfil dev-assets se o usuário também o escolheu.
6. Entregue os arquivos e um manifesto curto com origem, ferramenta/versão, formato, dependências e perdas conhecidas. Diferencie extraído, convertido, decompilado e inferido.

Quando houver criptografia real, determine o formato e os parâmetros/chave disponíveis no escopo autorizado; não prometa abrir qualquer arquivo sem os requisitos. A extração não concede por si só direitos de redistribuição. Não instale duplicatas, habilite plugins nem modifique a instalação de origem por consequência automática deste perfil.

## Composição com outros perfis

Quando o usuário chamar dois, três ou mais perfis nesta conversa, combine os conteúdos efetivamente carregados numa única tarefa. Não imponha limite de dois, não exija um perfil intermediário e não reinicie o planejamento ou duplique testes para cada perfil. O pedido atual define a plataforma e o escopo; cada perfil contribui com sua especialidade. Se algum perfil citado não tiver sido carregado, não afirme que ele está ativo. Perfis em contexto orientam o trabalho; isso não implica agentes paralelos.
