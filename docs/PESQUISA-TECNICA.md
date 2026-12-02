# Pesquisa técnica — Multiverso Explorer

## Comunicação HTTP e API REST

O aplicativo consome a API pública Rick and Morty por meio de requisições HTTP GET. A API disponibiliza recursos de personagens em formato JSON.

## JSON e desserialização

JSON é o formato usado pela API para representar os dados. O método `Character.fromJson` converte um mapa de valores recebido em uma instância tipada de `Character`.

## Programação assíncrona em Dart

A chamada HTTP é assíncrona. O uso de `Future` e `async`/`await` permite aguardar a resposta sem bloquear a interface enquanto a operação está em andamento.

## Tratamento de erros

O serviço verifica o código HTTP, trata a ausência de resultados e aplica um limite de tempo à requisição. A tela apresenta estados de carregamento, erro e lista vazia.

## Referências para validação

- Dart. *Asynchronous programming: futures, async, await*. https://dart.dev/libraries/async/async-await
- Flutter. *Networking*. https://docs.flutter.dev/cookbook/networking
- Rick and Morty API. *Documentation*. https://rickandmortyapi.com/documentation

> Antes de entregar o trabalho acadêmico, confira as fontes, a data de acesso e as regras de referência exigidas pela instituição. Este documento é um ponto de partida, não uma revisão bibliográfica final.
