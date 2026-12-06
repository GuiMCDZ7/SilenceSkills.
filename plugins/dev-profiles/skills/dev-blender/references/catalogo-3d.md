# Recursos 3D verificados — 01/12/2026

Estes são recursos externos verificados por leitura, não bibliotecas incluídas nem instaladas por este pacote. Os perfis dev-* são instruções próprias e funcionam sem essas dependências. Um recurso em cache pode não estar habilitado na sessão.

## Já encontrado localmente

`blender-image-to-3d` de [majidmanzarpour/blender-game-skills](https://github.com/majidmanzarpour/blender-game-skills/tree/f0ef29385a03de139957e6f700b801cdc00b7e29) já existe em `~/.claude/skills`. O checkout de origem estava no commit acima. O mantenedor declara Blender 4.2+ e testes em 5.2. Reutilize-o para criação guiada por imagens; disponibilidade local não comprova teste na versão do Blender do projeto.

## Especialistas de EL4CTEO

[Repositório e revisão consultada](https://github.com/EL4CTEO/blender-skills/tree/ab601e27a247c18773924188eb580f81c561b249). O upstream declara Blender 5.2+ (verificado pelo mantenedor em 5.3). Não foi executado aqui. Confira a versão real antes de usar scripts; para Blender 4.x prefira a skill existente e a documentação correspondente. Não é necessário instalar toda a biblioteca.

| Perfil | Especialistas reais que podem ser reaproveitados |
|---|---|
| dev-blender | blender-core |
| dev-modeling | blender-hardsurface-modeling; blender-sculpting; blender-retopology-uv |
| dev-texturing | blender-retopology-uv; blender-pbr-materials; blender-texturing; blender-texture-baking |
| dev-rigging | blender-character-rigging; blender-facial-shapekeys |
| dev-animation | blender-animation |
| dev-procedural | blender-geometry-nodes |
| dev-assets | blender-game-optimization; blender-export-pipelines; blender-asset-qa |

Os SKILL.md desses especialistas foram lidos diretamente na revisão fixada; os links individuais estão em FONTES.md do pacote. Se já disponíveis, use só os necessários e suas dependências documentadas. Se ausentes, os perfis não tentam instalá-los.

## Controle do Blender e geração — atualização 02/12/2026

O MCP fixo atualmente configurado usa Blender Lab `blmcp` (`python -m blmcp`), pacote/add-on 1.0.3. Nesta máquina foi verificada comunicação real no Blender 5.2.2 LTS, numa cena vazia isolada: 26 ferramentas descobertas e leituras de versão/objetos e resumo da cena aprovadas. Isso não valida automaticamente rig, exportação ou o avatar do projeto. Use os nomes e schemas reais da sessão; exemplos incluem `execute_blender_code` e `get_objects_summary`. Para execução local no Windows, consulte [runtime local](runtime-local.md).

[MCP for Blender](https://github.com/ahujasid/mcp-for-blender) é uma integração alternativa, não o backend atual nem uma dependência a instalar. Não instale outra conexão para obter o nome de uma ferramenta de um exemplo.

A modelagem deste conjunto usa somente Blender local. `blender-image-to-3d` cria assets a partir de imagens usando bpy e scripts Blender; não chama uma API de geração 3D. Para descrição sem imagens ou edição de um asset existente, selecione as operações locais necessárias em vez de iniciar todas as fases desse pipeline. animation-studio cuida de vídeo desenhado, não substitui o fluxo 3D.
