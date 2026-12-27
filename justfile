bindir := home_directory() / ".local/bin"

# List these commands
default:
    @just --list --unsorted

# Typecheck, lint and test
verify: check lint test pipe

# Typecheck
check:
    blood check

# Lint our packages (not their dependencies)
lint:
    blood lint ccgrep ccrender options transcript

# Run the tests, or only those whose name contains FILTER
test FILTER="":
    blood test {{ if FILTER == "" { "" } else { quote("-k=" + FILTER) } }}

# Build both tools, and check that ccrender can read what ccgrep finds
pipe: build
    ./test-pipe.sh

# Verify the pushed commit on this Mac, and record the result on GitHub
signoff:
    ./signoff.sh

# Build optimised binaries in ./bin
build:
    mkdir -p bin
    blood build ccgrep.main -o bin/ccgrep --opt 3
    blood build ccrender.main -o bin/ccrender --opt 3

# Build, then install to ~/.local/bin (or: just bindir=DIR install)
install: build
    install -d {{ quote(bindir) }}
    install -m 755 bin/ccgrep {{ quote(bindir / "ccgrep") }}
    install -m 755 bin/ccrender {{ quote(bindir / "ccrender") }}

# Delete the built binaries and Blood's cache
clean:
    rm -rf bin .blood
