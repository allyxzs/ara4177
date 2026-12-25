# Senior Pet Care Caregiver · ARA 4177

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara4177/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara4177/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Senior Pet Care Caregiver logo">

**Daily-care assistant for senior pet care with a checklist, notes and warning signs.** Crystal, local-first, trilingual (EN/PT/ES).

## What it does

Daily-care assistant for senior pet care with a checklist, notes and warning signs. The demo is offline and deterministic: same input, same output, every time.

- Small daily checks catch change early: appetite, energy, water, litter or stool, and anything that looks different from your pet's normal.
- Aging changes deserve regular veterinary checkups: appetite, weight, mobility or behavior changes in a senior pet are reasons to book a visit, not to wait and see.
- Progress is information, not pressure: a slower week is data for the plan, never a failure of care.
- Everything stays on this device: export a local JSON backup you control; nothing about your pet or you is sent anywhere.

![Screenshot](assets/print.png)

## Run it

You need [Crystal](https://crystal-lang.org/install/) 1.10+ (no shards, stdlib only).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Then open <http://127.0.0.1:41770> — EN by default, PT/ES in the selector (preference saved).

## Real example (deterministic demo)

Inputs (see `exemplo/entrada.json`):

- **Checklist items** = `14.0`
- **Checked today** = `6.0`
- **Checks per day** = `2.0`
- **Days in this cycle** = `6.0`

Outputs:

- **Items still open**: `8.0`
- **Needed per day**: `1.33`
- **Projected checked**: `14.0`
- **Checked so far (%)**: `42.86`

```console
$ ./bin/ara4177 demo
Senior Pet Care Caregiver
{"agent": "ara4177", "name": "Senior Pet Care Caregiver", "inputs": [14.0, 6.0, 2.0, 6.0], "result": [8.0, 1.33, 14.0, 42.86]}
$ ./bin/ara4177 calculate 14.0 6.0 2.0 6.0 1
```

![Headline figure by pace](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Trilingual web UI |
| `GET /api/health` | `{"ok":true,"agent":"ara4177","port":41770}` |
| `GET /api/demo` | Deterministic demo as JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Architecture

Single Crystal program: pure calculation core, CLI, and a stdlib `HTTP::Server` bound to `127.0.0.1` only. The trilingual page (EN default, PT, ES, preference saved in `localStorage`) is embedded in the binary; the same formula runs in the browser, the CLI and `POST /api/calculate`, and specs pin all three to the same numbers.

## Privacy

Local-first and private: no account, no cloud, no telemetry, no external requests. Data about your pet and about you never leaves this machine; export and import are local JSON files you control.

## Honest limits

Educational, local-first tool: it does not replace a veterinarian and gives no diagnosis or treatment. Health decisions belong with your vet; in an emergency, seek veterinary care immediately. Aging changes deserve regular veterinary checkups: appetite, weight, mobility or behavior changes in a senior pet are reasons to book a visit, not to wait and see.

## Tests

`make check` runs `crystal tool format --check`, `crystal spec` (core math with a hand-checked case, pace factor, validation, educational limits in the three languages, local export/import, trilingual page, accessibility example - skip link, visible focus, aria-live, reduced motion, alt text - linked READMEs, deterministic chart), the demo, a chart diff and a clean build.

## License

MIT © 2026 allyxzs. Part of the ARA family (41xx · Pets, Domestic Animals & Animal Care).
