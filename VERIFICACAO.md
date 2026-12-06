# Verificação do marketplace — 3.6.0

O marketplace declara um plugin dev-profiles, localizado em plugins/dev-profiles. O plugin contém 27 skills manuais e suas referências; não declara hooks, agentes, MCPs nem dependências com instalação automática.

O instalador pessoal conserva suas verificações de integridade, backup e preservação de personalizações. Seu diretório de origem foi ajustado para o layout do plugin. Os exemplos de marketplace usam o namespace dev-profiles; os nomes internos dos perfis foram preservados.

RESULTADOS-MARKETPLACE.json registra a validação dos manifests, a instalação isolada e a descoberta dos comandos. As verificações de publicação remota são registradas à parte depois do envio ao GitHub. Elas não comprovam a execução de todas as tarefas do modelo nem a autenticação dos conectores de outra conta.
