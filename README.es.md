# 🚜 ARA 5582 · Cronista · Agua en la Agricultura

[![CI](https://github.com/allyxzs/ara5582/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5582/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5582/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5582/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5582/)

## Acerca de
Agente local-first y trilingüe para **Agua en la Agricultura** en el rol de **Cronista**. Conduce el día: guion, bienvenida y plan B.

- 🚜 Fundamentos de agua en la agricultura
- 🚜 Plan semanal de agua en la agricultura
- 🚜 Lista de verificación de agua en la agricultura
- 🚜 Notas de agua en la agricultura

## Captura
![ARA 5582 screenshot](docs/screenshot.png)

## Demostración
![ARA 5582 demo](docs/demo.gif)

## Cómo usar
Abre la página en vivo, elige English, Português o Español (la elección se guarda) y usa las herramientas de la página. Tus entradas se guardan automáticamente en este navegador.

## Privacidad y límites
Todo funciona localmente: los datos quedan en tu navegador (localStorage), sin cuentas y sin rastreo. Herramienta educativa: orientación general, sin sustituir organismos oficiales y profesionales.

## Desarrollo
Crystal is the primary language: the tested core lives in `src/ara5582.cr` with specs in `spec/ara5582_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
