# ParyantaOS

> **"The Compiler is the Kernel"**

A next-generation operating system with:
- **Exokernel Architecture** — Minimal kernel, OS as library
- **Single Address Space** — Rust-enforced memory safety
- **Wasm-Native Apps** — Universal binary format
- **Database-First Storage** — Everything is tagged and indexed
- **Capability-Based Security** — Zero ambient authority
- **AI-Native Kernel (Prana)** — Built-in local AI assistant

## Current Status

| Component | Status |
|-----------|--------|
| Exokernel | ✅ Boots in QEMU, GDT/IDT/TSS, heap allocator |
| lib-core | ⬜ Not started |
| lib-alloc | ⬜ Not started |
| lib-caps | ⬜ Not started |
| lib-objstore | ⬜ Not started |
| lib-wasm | ⬜ Not started |
| lib-prana | ⬜ Not started |
| shell | ⬜ Not started |

## Quick Start

```bash
# Clone with submodules
git clone --recursive https://github.com/ParyantaOS/paryantaos.git
cd paryantaos

# Build and boot
make boot
# Press Ctrl+A, X to exit QEMU
```

### Manual Build

```bash
cd exokernel
cargo build --release
bash tools/build-image.sh
qemu-system-x86_64 \
  -drive format=raw,file=target/boot/paryantaos-bios.img \
  -serial stdio -display none
```

## Make Targets

| Target | Description |
|--------|-------------|
| `make build` | Build the exokernel (release) |
| `make build-image` | Create BIOS/UEFI disk images |
| `make boot` | Boot in QEMU (serial on stdio) |
| `make boot-test` | Non-interactive QEMU boot test |
| `make clean` | Clean build artifacts |

## Project Structure

```
paryantaos/
├── exokernel/          # Minimal kernel (git submodule)
│   ├── src/
│   │   ├── main.rs     # Entry point
│   │   ├── serial.rs   # COM1 output
│   │   ├── memory/     # Frame allocator + heap
│   │   └── arch/       # GDT, IDT, TSS
│   └── tools/
│       └── build-image.sh
├── Makefile            # Build orchestration
└── .github/workflows/  # CI (build + QEMU boot test)
```

## Documentation

See the [docs repository](https://github.com/ParyantaOS/docs) for:
- [Philosophy & Vision](https://github.com/ParyantaOS/docs/blob/main/01-PHILOSOPHY.md)
- [Architecture](https://github.com/ParyantaOS/docs/blob/main/02-ARCHITECTURE.md)
- [Exokernel Docs](https://github.com/ParyantaOS/docs/tree/main/exokernel)

## License

MIT OR Apache-2.0
