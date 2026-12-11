# Base Converter (`radix`)

A command-line utility written in ARM64 assembly (AArch64) for macOS that converts an unsigned 64-bit integer between binary, octal, decimal, and hexadecimal using Darwin system calls only, with no library calls.

> **Status:** Scaffold only. The assembly source, `Makefile`, and tests have not been written yet.

---

## Overview

The program accepts one unsigned 64-bit integer, then displays that value in binary, octal, decimal, and hexadecimal. Use an optional base flag when the input has no prefix or when you want to make its base explicit.

### Key Features
- **Input Validation**: Accepts values in the 64-bit unsigned integer range (`0` to `18,446,744,073,709,551,615`, i.e. `2^64 - 1`).
- **Flexible Argument Order**: Allows `<integer> [flag]` or `[flag] <integer>`.
- **Base Selection**: Unprefixed values are decimal by default. The lowercase prefixes `0b`, `0o`, and `0x` select binary, octal, and hexadecimal. The flags `--bin`, `--oct`, `--dec`, and `--hex` set the input base for unprefixed values.
- **Flag/Prefix Consistency**: A prefix may accompany a flag only if both select the same base (`--hex 0xDEAD` is valid; `--hex 0b101` is invalid). Prefixes are case-sensitive.
- **Input Sanitization**: Underscores are ignored wherever they occur and their placement is not validated. Signs (`+`/`-`), invalid digits, a lone prefix, unsupported flags, missing or extra arguments, and out-of-range values are rejected with usage help.
- **Formatted Output**: Every valid input is shown in all four bases with digit grouping (see [Output Format](#output-format)).
- **Pure Darwin Assembly**: Direct macOS system calls (`write`, `exit`) via `svc #0x80`.

---

## Building and Running

### Build
Run `make` from the `radix` directory to assemble and link the executable:
```bash
make
```
The compiled binary will be placed at `bin/radix`.

### Clean
To remove object files and binaries:
```bash
make clean
```

### Running Tests
Execute the automated test suite covering valid inputs, base flags and prefixes, and invalid inputs:
```bash
make test
```
Or directly:
```bash
./test/run_tests.sh
```

---

## Usage

```bash
bin/radix <integer> [--bin | --oct | --dec | --hex]
# or
bin/radix [--bin | --oct | --dec | --hex] <integer>
```

### Parameters
- `<integer>`: An unsigned integer between `0` and `18446744073709551615`. May use a `0b`, `0o`, or `0x` prefix and may contain underscores.
- `[flag]`: Optional. One of `--bin`, `--oct`, `--dec`, or `--hex`. At most one flag may be given.

### Output Format
- **Binary**: Smallest whole-byte width that holds the value (minimum 8 bits). Nibbles are separated by underscores and bytes by spaces.
- **Octal**: No leading padding. Digits are grouped in threes from the right with underscores; the leftmost group may contain one or two digits.
- **Decimal**: Commas between groups of three digits.
- **Hexadecimal**: Uppercase, padded to the same width as the binary output. Bytes are separated by underscores. For a 64-bit value, a space separates the two 32-bit halves.

Zero is shown using 8 bits in binary and two digits in hexadecimal (`00`).

### Exit Codes
- `0`: Success (input parsed and converted).
- `1`: Error (invalid input; usage help is displayed).

---

## Examples

### Valid Conversions
```bash
$ bin/radix --hex 0xDEAD_BEEF
Binary:      1101_1110 1010_1101 1011_1110 1110_1111
Octal:       33_653_337_357
Decimal:     3,735,928,559
Hexadecimal: DEAD_BEEF

$ bin/radix 0x0123_4567_89AB_CDEF
Binary:      0000_0001 0010_0011 0100_0101 0110_0111 1000_1001 1010_1011 1100_1101 1110_1111
Octal:       44_321_263_611_552_746_757
Decimal:     81,985,529,216,486,895
Hexadecimal: 0123_4567 89AB_CDEF
```

### Other Accepted Forms
```bash
$ bin/radix 12345
$ bin/radix 0b1101_1110
$ bin/radix 0o33_653
$ bin/radix DEAD_BEEF --hex
```

### Invalid Input / Usage
The following all display usage help: unsupported flags, missing or extra arguments, invalid digits, a lone prefix, a sign, a mismatched flag and prefix, uppercase prefixes, and values above `18446744073709551615`.
```bash
$ bin/radix
$ bin/radix -5
$ bin/radix 0x
$ bin/radix --hex 0b101
$ bin/radix 0X1F
$ bin/radix 18446744073709551616
```

---

## Project Structure

- `src/`: ARM64 assembly source (to be written).
- `Makefile`: Build rules using `as` and `ld` targeting macOS ARM64 (to be written).
- `test/`: Bash test harness (`run_tests.sh`, `valid_input_tests.sh`, `invalid_input_tests.sh`) (to be written).
