# Erebus Signal Telemetry & Observability (`erebus-telemetry`)

[![CI Verification](https://github.com/Toomer1980/erebus-telemetry/actions/workflows/ci.yml/badge.svg)](https://github.com/Toomer1980/erebus-telemetry/actions/workflows/ci.yml) [![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE) [![Autonomous Upkeep](https://img.shields.io/badge/Autonomous_Upkeep-Active-brightgreen.svg)](https://github.com/Toomer1980)

> **Cross-node system observability, real-time event listeners, revenue/YouTube analytics pullers, financial telemetry, and automated health digests.**

Part of the **Oracle Systems / SovereignCore** autonomous engineering portfolio architected by **Thomas Toomer II** (Oxford, NY).

---

## Repository Telemetry

| Metric | Value |
| :--- | :--- |
| **Deduplicated Verified Files** | `14` (`12` Python / `2` PowerShell / `0` Linux-Bash / `0` Web-GLSL / `0` Android-Termux) |
| **Core Stack** | Python 3.11+, PowerShell 5.1, SQLite, REST/WebSocket Telemetry |
| **Security Posture** | Automated pre-commit secret firewall (`.env`, API keys, tokens, and SQLite databases excluded by design) |
| **Quality Gate** | 100% Python AST compile-verified + PowerShell AST verified + GitHub Actions CI |
| **Last Verified Sync** | `2026-12-20 19:18:08 EST` |

## Key Python Modules

- `src/python/b2b_reply_monitor.py`
- `src/python/daily_revenue_telemetry.py`
- `src/python/live_orders_monitor.py`
- `src/python/mempool_monitor.py`
- `src/python/network_telemetry.py`
- `src/python/ngrok_monitor.py`
- `src/python/phase38_telemetry_router.py`
- `src/python/quant_spread_monitor.py`
- `src/python/telemetry_daemon.py`
- `src/python/weekly_health_digest_443.py`
- `src/python/youtube_analytics_puller.py`
- `src/python/youtube_analytics_tracker.py`

## PowerShell Automation Scripts

- `scripts/powershell/MempoolMonitor.ps1`
- `scripts/powershell/SovereignCore_AutoApply_And_ResponseMonitor_v13.ps1`

## Local Quick Start

```bash
git clone https://github.com/Toomer1980/erebus-telemetry.git
cd erebus-telemetry
pip install -r requirements.txt
python -m compileall .
```

1. Place required API keys in a local `.env` file (never commit `.env`).
2. Ensure **Python 3.11+** and **Ollama** (for local LLM inference) are installed.
3. Execute modules under `src/python/` or orchestration scripts under `scripts/powershell/`.

---

*Architected by **Thomas Toomer II** | [Portfolio Hub](https://github.com/Toomer1980) | [Live Storefront](https://sovereigncore-gateway.onrender.com/catalog)*
