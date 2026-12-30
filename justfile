# Print all available recipes
default:
    @just --list

# Run the formatter
fmt:
    @cargo fmt

# Run the formetter without changing files
fmt-check:
    @cargo fmt -- --check

# Run clippy on all targets
lint:
    @cargo clippy --all-targets -- --no-deps -D warnings

# Check fmt & clippy
check: fmt-check lint
