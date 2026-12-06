# Tapirus Tech Lab Homebrew Tap

Official Homebrew formulas for **TapirusDB**, **TapisaurusDB**, and **Cipanion** on macOS (Apple Silicon & Intel) and Linux (x86_64 & ARM64).

## Quick Install

```bash
brew tap tapiruslab/tap

# Embedded AI-native database (v1.3.0)
brew install tapirus

# Unified multi-model database server with 6 wire protocols (v0.5.1)
brew install tapisaurus

# Local Rust LLM inference engine (v0.3.17)
brew install cipanion
```

Or install directly without tapping first:

```bash
brew install tapiruslab/tap/tapirus
brew install tapiruslab/tap/tapisaurus
brew install tapiruslab/tap/cipanion
```

## Background Services (macOS & Linux)

```bash
brew services start tapisaurus
brew services start cipanion
```

## Links

- **TapirusDB:** https://tapirusdb.com
- **TapisaurusDB:** https://tapirusdb.com/tapisaurus
- **Cipanion:** https://tapirusdb.com/cipanion
- **TenukMemory Live App:** https://memory.tapirusdb.com

Maintained by **Ahmad Faiz** (`faiz@tapirusdb.com`).
