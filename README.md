# Urban Trees & Green Chronicler · ARA 6058

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara6058/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara6058/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Urban Trees & Green Chronicler logo">

**Diary of neighborhood tree flowering.** Crystal, local-first, trilingual (EN/PT/ES).

## What it does

Diary of neighborhood tree flowering. The demo is offline and deterministic: same input, same output, every time.

- First flower, full bloom, first fallen petals: three dates per tree turn a walk into a neighborhood calendar.
- Photograph the same corner every week; the diary sequence shows the season better than any single pretty shot.
- Progress is information, not pressure: a slower city week is data for the plan, and real life sets the pace before any deadline. For health or emergency decisions, seek a qualified professional or emergency services.
- Everything stays on this device: export a local JSON backup you control; nothing about your neighbors, your home or you is sent anywhere.

![Screenshot](assets/print.png)

## Run it

You need [Crystal](https://crystal-lang.org/install/) 1.10+ (no shards, stdlib only).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Then open <http://127.0.0.1:60580> — EN by default, PT/ES in the selector (preference saved).

## Real example (deterministic demo)

Inputs (see `exemplo/entrada.json`):

- **Flowering observations planned** = `60.0`
- **Observations recorded** = `15.0`
- **Observations per week** = `5.0`
- **Weeks of flowering season** = `6.0`

Outputs:

- **Observations still to record**: `45.0`
- **Needed per week**: `7.5`
- **Projected observations**: `45.0`
- **Diary progress (%)**: `25.0`

```console
$ ./bin/ara6058 demo
Urban Trees & Green Chronicler
{"agent": "ara6058", "name": "Urban Trees & Green Chronicler", "inputs": [60.0, 15.0, 5.0, 6.0], "result": [45.0, 7.5, 45.0, 25.0]}
$ ./bin/ara6058 calculate 60.0 15.0 5.0 6.0 1
```

![Headline figure by pace](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Trilingual web UI |
| `GET /api/health` | `{"ok":true,"agent":"ara6058","port":60580}` |
| `GET /api/demo` | Deterministic demo as JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Architecture

Single Crystal program: pure calculation core, CLI, and a stdlib `HTTP::Server` bound to `127.0.0.1` only. The trilingual page (EN default, PT, ES, preference saved in `localStorage`) is embedded in the binary; the same formula runs in the browser, the CLI and `POST /api/calculate`, and specs pin all three to the same numbers.

## Privacy

Local-first and private: no account, no cloud, no telemetry, no external requests. Your neighbors, home and notes never leave this machine; export and import are local JSON files you control.

## Honest limits

Educational, local-first tool: no accounts, no tracking, nothing leaves this device; no data about neighbors or your home is sent anywhere. It does not replace a qualified professional or emergency services and gives no personalized health or safety recommendation. Health and emergencies are educational only: in an emergency, call the emergency services. Collection days, eco-points and tree work follow your city services: check official schedules before acting. First flower, full bloom, first fallen petals: three dates per tree turn a walk into a neighborhood calendar.

## Tests

`make check` runs `crystal tool format --check`, `crystal spec` (core math with a hand-checked case, pace factor, validation, educational limits in the three languages, local export/import, trilingual page, accessibility example - skip link, visible focus, aria-live, reduced motion, alt text - linked READMEs, deterministic chart), the demo, a chart diff and a clean build.

## License

MIT © 2026 allyxzs. Part of the ARA family (60xx · Neighborhood, City & Urban Life).
