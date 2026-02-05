#!/bin/bash
# Run ParyantaOS in QEMU

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
KERNEL="$PROJECT_ROOT/target/x86_64-unknown-none/release/exokernel"

# Check if kernel exists
if [ ! -f "$KERNEL" ]; then
    echo "Kernel not found. Building..."
    cargo build --release -p exokernel
fi

# Run QEMU
qemu-system-x86_64 \
    -kernel "$KERNEL" \
    -serial stdio \
    -display none \
    -no-reboot \
    "$@"
