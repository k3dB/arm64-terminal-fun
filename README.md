# ARM64 Terminal Fun

A collection of lightweight command-line utilities written in ARM64 assembly (AArch64) targeting macOS on Apple Silicon. These projects demonstrate low-level systems programming concepts including manual string parsing, integer arithmetic, Darwin system calls, and automated test harnesses written in Bash.

---

## Projects Overview

| Project | Description | Key Features |
| :--- | :--- | :--- |
| **[`isprime`](isprime/)** | Prime number checker | Accepts 64-bit unsigned integers (`0` to `18446744073709551615`), input sanitization, leading-zero handling, divisibility checks up to the square root. |
| **[`leapyear`](leapyear/)** | Gregorian calendar leap year evaluator | Command-line argument parsing, 16-bit range validation (`1..65535`), leap year algorithmic checks, leading-zero normalization. |
| **[`tempconv`](tempconv/)** | Multi-unit temperature conversion tool | Conversions across Celsius, Fahrenheit, and Kelvin; flexible CLI argument ordering; absolute zero validation; half-up / away-from-zero rounding. |
| **[`radix`](radix/)** | Integer base converter | Accepts 64-bit unsigned integers (`0` to `18446744073709551615`), optional `--bin`/`--oct`/`--dec`/`--hex` flag in either argument order, `0b`/`0o`/`0x` prefixes, underscore separators, output in binary, octal, decimal, and hexadecimal. *(Scaffold only.)* |

---

## Prerequisites

- **Hardware**: Apple Silicon Mac (M1/M2/M3/M4 or compatible ARM64 processor).
- **Operating System**: macOS.
- **Toolchain**: Xcode Command Line Tools providing:
  - Assembler (`as`)
  - Linker (`ld`)
  - `xcrun` (to locate macOS SDK paths for `libSystem`)
  - GNU Make (`make`)
  - Bash (`bash`)

To install the Command Line Tools if not already available:
```bash
xcode-select --install
```

---

## Building and Testing

Each project has its own `Makefile` and `README.md` with detailed build, run, and test instructions (including expected output and exit codes). The Bash assertion helpers shared by all test suites live in `common/`. From the repository root you can build or test any project by entering its directory:

```bash
cd <project>
make        # Assembles and links the executable into bin/<project>
make clean  # Removes build artifacts
make test   # Cleans, rebuilds, and runs the automated test suite
```

Each project's README documents specifics such as test timing, reference output, and usage examples.

---

## Repository Structure

Each project lives in its own top-level directory and follows the same general layout. Shared test utilities live alongside the projects:

```text
common/
└── assertion_helpers.sh  # Shared Bash CLI assertions

<project>/
├── Makefile      # Build rules (as/ld → bin/<project>)
├── README.md     # Project-specific docs: usage, build, tests
├── src/          # ARM64 assembly sources
└── test/         # Bash test harnesses
```

Each project's own README documents its exact file layout; see the [Projects Overview](#projects-overview) for the list of projects.
