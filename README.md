# ParyantaOS

> **"The Compiler is the Kernel"**

A next-generation operating system with:
- **Single Address Space** — Rust-enforced memory safety
- **Exokernel Architecture** — Minimal kernel, OS as library
- **Wasm-Native Apps** — Universal binary format
- **Database-First Storage** — Everything is tagged and indexed
- **Capability-Based Security** — Zero ambient authority
- **AI-Native Kernel (Prana)** — Built-in local AI assistant

## Quick Start

```bash
# Install Rust nightly
rustup override set nightly-2024-12-01

# Build
cargo build

# Run in QEMU
./tools/run-qemu/run.sh
```

## Project Structure

```
├── exokernel/              # Minimal kernel (boots, multiplexes hardware)
├── libparyanta/            # Library OS crates
│   ├── paryanta-core/      # Core types
│   ├── paryanta-alloc/     # Memory allocator
│   ├── paryanta-sched/     # Scheduler
│   ├── paryanta-caps/      # Capability manager
│   ├── paryanta-objstore/  # Object Store
│   ├── paryanta-wasm/      # Wasm runtime
│   └── paryanta-prana/     # AI engine
├── shell/                  # Wasm shell
└── tools/                  # Build and run scripts
```

## Documentation

See the [docs repository](https://github.com/paryantaos/docs) for:
- Philosophy & Vision
- Architecture Overview
- Technical Design Decisions
- Roadmap

## License

MIT OR Apache-2.0
