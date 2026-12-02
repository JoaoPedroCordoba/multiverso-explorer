# Arquitetura inicial

O aplicativo está organizado em camadas simples para separar responsabilidades:

- `models/`: representa e converte os dados recebidos da API.
- `services/`: concentra a comunicação HTTP e o tratamento de respostas.
- `pages/`: contém as telas e o estado de apresentação.
- `widgets/`: reúne componentes visuais reutilizáveis.

## Fluxo de dados

1. A tela solicita personagens ao `CharacterService`.
2. O serviço faz uma requisição HTTP para a API Rick and Morty.
3. O JSON é convertido em objetos `CharacterPage` e `Character`.
4. A tela apresenta os personagens usando `CharacterCard`.

Esta é uma estrutura inicial e deve ser ajustada conforme os requisitos finais do projeto.
