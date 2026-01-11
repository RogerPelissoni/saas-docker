## Tutorial para inicialização do projeto

### WSL
- Entre na Microsoft Store e procure por Ubuntu, efetue o download (preferencialmente a última versão LTS disponível)
- Após o download finalizado, procure por este App na barra de pesquisa e o inicialize
  - Após inicilizar irá perguntar o nome de usuário que deseja atribuir e também uma senha (importante lembrar)

### Git
- Agora vamo gerar uma chave SSH para efetuar o clone dos repositórios necessários, execute os seguintes comandos:
  - ssh-keygen -t ed25519 -C "seu-email@exemplo.com"
  - eval "$(ssh-agent -s)"
  - ssh-add ~/.ssh/id_ed25519
  - cat ~/.ssh/id_ed25519.pub
- Este último comando irá exibir a chave SSH, copie a mesma, entre no seu GitHub, clique no seu avatar de perfil, procure por Settings, acesse a aba "SSH and GPG Keys", clique em "New SSH key", escolha um Título para a chave SSH, e cole exatamente o conteúdo que foi exibido no terminal no campo Key, após pode adicionar a chave em "Add SSH key"

### Adicionando repositórios necessários