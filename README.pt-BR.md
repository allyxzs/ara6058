# Cronista de Árvores e Verde Urbano · ARA 6058

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara6058/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara6058/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Cronista de Árvores e Verde Urbano logo">

**Diário de floração das árvores do bairro.** Crystal, local-first, trilingual (EN/PT/ES).

## O que faz

Diário de floração das árvores do bairro. A demo é offline e determinística: mesma entrada, mesma saída, sempre.

- Primeira flor, floração cheia, primeiras pétalas no chão: três datas por árvore transformam a caminhada em calendário do bairro.
- Fotografe a mesma esquina toda semana; a sequência do diário mostra a estação melhor que qualquer foto bonita isolada.
- Progresso é informação, não pressão: uma semana de cidade mais lenta é dado para o plano, e a vida real dita o ritmo antes de qualquer prazo. Para decisões de saúde ou emergência, procure profissional habilitado ou serviços de emergência.
- Tudo fica neste aparelho: exporte um backup JSON local sob seu controle; nada sobre seus vizinhos, sua casa ou você é enviado a lugar nenhum.

![Captura de tela](assets/print.png)

## Como rodar

Você precisa de [Crystal](https://crystal-lang.org/install/) 1.10+ (sem shards, só stdlib).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Depois abra <http://127.0.0.1:60580> — EN por padrão, PT/ES no seletor (preferência salva).

## Exemplo real (demo determinística)

Entradas (veja `exemplo/entrada.json`):

- **Observações de floração planejadas** = `60.0`
- **Observações registradas** = `15.0`
- **Observações por semana** = `5.0`
- **Semanas da estação de floração** = `6.0`

Saídas:

- **Observações que faltam**: `45.0`
- **Necessário por semana**: `7.5`
- **Projeção de observações**: `45.0`
- **Progresso do diário (%)**: `25.0`

```console
$ ./bin/ara6058 demo
Urban Trees & Green Chronicler
{"agent": "ara6058", "name": "Urban Trees & Green Chronicler", "inputs": [60.0, 15.0, 5.0, 6.0], "result": [45.0, 7.5, 45.0, 25.0]}
$ ./bin/ara6058 calculate 60.0 15.0 5.0 6.0 1
```

![Figura principal por ritmo](assets/grafico.svg)

## API

| Rota | Descrição |
|---|---|
| `GET /` | Interface web trilíngue |
| `GET /api/health` | `{"ok":true,"agent":"ara6058","port":60580}` |
| `GET /api/demo` | Demo determinística em JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Arquitetura

Programa Crystal único: núcleo de cálculo puro, CLI e `HTTP::Server` da stdlib ligado só em `127.0.0.1`. A página trilíngue (EN padrão, PT, ES, preferência salva em `localStorage`) vai embutida no binário; a mesma fórmula roda no navegador, na CLI e no `POST /api/calculate`, e os specs prendem os três aos mesmos números.

## Privacidade

Local e privado: sem conta, sem nuvem, sem telemetria, sem requisições externas. Seus vizinhos, sua casa e suas notas nunca saem desta máquina; exportar e importar são arquivos JSON locais sob seu controle.

## Limites honestos

Ferramenta educativa e local: sem contas, sem rastreamento, nada sai deste aparelho e nenhum dado de vizinhos ou da sua casa é enviado a lugar nenhum. Não substitui profissional habilitado nem serviços de emergência e não dá recomendação personalizada de saúde ou segurança. Saúde e emergência são só educativos: em emergência, ligue para os serviços de emergência. Dias de coleta, ecopontos e manejo de árvores seguem os serviços da sua cidade: confira os horários oficiais antes de agir. Primeira flor, floração cheia, primeiras pétalas no chão: três datas por árvore transformam a caminhada em calendário do bairro.

## Testes

`make check` roda `crystal tool format --check`, `crystal spec` (matemática do núcleo com caso conferido à mão, fator de ritmo, validação, limites educativos nos três idiomas, exportar/importar local, página trilíngue, exemplo de acessibilidade - link de pulo, foco visível, aria-live, movimento reduzido, texto alternativo - READMEs linkados, gráfico determinístico), a demo, um diff do gráfico e um build limpo.

## License

MIT © 2026 allyxzs. Parte da família ARA (60xx · Bairro, Cidade & Vida Urbana).
