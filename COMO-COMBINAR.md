# Combinar perfis sem intermediário

Use dois, três ou mais perfis na mesma conversa. Eles contribuem com conhecimentos diferentes para uma tarefa; não precisam virar uma skill nova nem dois agentes paralelos.

No terminal interativo: `/dev-profiles:dev-unity /dev-profiles:dev-procedural /dev-profiles:dev-shaders Crie um shader procedural para o pipeline deste projeto.`

No Desktop, se a interface não expandir vários comandos numa mesma entrada, chame um perfil por mensagem na mesma conversa e peça para aguardar até o último. As instruções dos perfis já carregados permanecem no contexto. Não é preciso desligar os anteriores para chamar o próximo.

A expansão de vários comandos numa entrada foi documentada para terminal, não testada no Desktop nesta entrega. O terminal suporta até seis skills inline por mensagem; print/SDK carregam só a primeira nessa sintaxe. [Fonte oficial](https://code.claude.com/docs/en/skills#stack-several-skills-in-one-message).

Exemplo de conjunto: dev-unity define ambiente e APIs; dev-procedural define geração e parâmetros; dev-shaders define implementação e validação visual do shader. Para decompilação, use a skill reverse-engineering já existente, junto de dev-extract se também quiser recuperar/converter recursos.
