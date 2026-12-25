bindir := home_directory() / ".local/bin"

# List these commands
default:
    @just --list --unsorted

# Typecheck, lint and test
verify: check lint test

# Typecheck
check:
    blood check

# Lint this package (not its dependencies)
lint:
    blood lint ccgrep

# Run the tests, or only those whose name contains FILTER
test FILTER="":
    blood test {{ if FILTER == "" { "" } else { quote("-k=" + FILTER) } }}

# Build an optimised ./ccgrep
build:
    blood build ccgrep.main -o ./ccgrep --opt 3

# Build, then install to ~/.local/bin (or: just bindir=DIR install)
install: build
    install -d {{ quote(bindir) }}
    install -m 755 ccgrep {{ quote(bindir / "ccgrep") }}

# Delete the built binary and Blood's cache
clean:
    rm -rf ccgrep .blood
