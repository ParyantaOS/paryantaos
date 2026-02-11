.PHONY: build build-image boot boot-test clean help

EXOKERNEL_DIR = exokernel

help: ## Show this help
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | \
		awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-15s\033[0m %s\n", $$1, $$2}'

build: ## Build the exokernel (release)
	cd $(EXOKERNEL_DIR) && CARGO_TARGET_DIR=target cargo build --release

build-image: build ## Create bootable BIOS/UEFI disk images
	cd $(EXOKERNEL_DIR) && bash tools/build-image.sh

boot: build-image ## Boot in QEMU (serial on stdio)
	qemu-system-x86_64 \
		-drive format=raw,file=$(EXOKERNEL_DIR)/target/boot/paryantaos-bios.img \
		-serial stdio \
		-display none

boot-test: build-image ## Run QEMU boot test (non-interactive, verifies output)
	timeout 15 qemu-system-x86_64 \
		-drive format=raw,file=$(EXOKERNEL_DIR)/target/boot/paryantaos-bios.img \
		-serial file:/tmp/paryanta-boot-test.log \
		-display none -no-reboot 2>/dev/null || true
	@echo "=== Boot Test Output ==="
	@cat /tmp/paryanta-boot-test.log
	@echo ""
	@grep -q "Exokernel ready" /tmp/paryanta-boot-test.log && \
		echo "✅ BOOT TEST PASSED" || \
		(echo "❌ BOOT TEST FAILED" && exit 1)

clean: ## Clean build artifacts
	cd $(EXOKERNEL_DIR) && cargo clean
