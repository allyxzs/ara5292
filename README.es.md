# 🍂 ARA 5292 · Cronista · Residuos Orgánicos

[![CI](https://github.com/allyxzs/ara5292/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5292/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5292/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5292/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5292/)

## Acerca de
Agente local-first y trilingüe para **Residuos Orgánicos** en el rol de **Cronista**. Conduce el día: guion, bienvenida y plan B.

- 🍂 Metas de residuos orgánicos
- 🍂 Kit de residuos orgánicos
- 🍂 Calendario de residuos orgánicos
- 🍂 Favoritos de residuos orgánicos

## Captura
![ARA 5292 screenshot](docs/screenshot.png)

## Demostración
![ARA 5292 demo](docs/demo.gif)

## Cómo usar
Abre la página en vivo, elige English, Português o Español (la elección se guarda) y usa las herramientas de la página. Tus entradas se guardan automáticamente en este navegador.

## Privacidad y límites
Todo funciona localmente: los datos quedan en tu navegador (localStorage), sin cuentas y sin rastreo. Herramienta educativa: orientación general, sin sustituir normas y servicios oficiales.

## Desarrollo
Crystal is the primary language: the tested core lives in `src/ara5292.cr` with specs in `spec/ara5292_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
