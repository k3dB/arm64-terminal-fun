EXPECTED_USAGE="Usage:
    radix <integer> [--bin | --oct | --dec | --hex]
    radix [--bin | --oct | --dec | --hex] <integer>

Without a flag or prefix, the integer is decimal. A flag selects the
input base: --bin (binary), --oct (octal), --dec (decimal), or --hex
(hexadecimal). Prefixes 0b, 0o, and 0x select binary, octal, and
hexadecimal. If both a flag and prefix are given, they must match.

Underscores are ignored. Enter one unsigned integer from 0 through
18,446,744,073,709,551,615. Signs are not accepted."

# Missing, empty, or extra arguments.
assert_cli 1 "$EXPECTED_USAGE" "$RADIX"
assert_cli 1 "$EXPECTED_USAGE" "$RADIX" ""
assert_cli 1 "$EXPECTED_USAGE" "$RADIX" 1 2
assert_cli 1 "$EXPECTED_USAGE" "$RADIX" --bin
assert_cli 1 "$EXPECTED_USAGE" "$RADIX" 1 --bin --oct

# Unsupported flags and malformed or signed values.
assert_cli 1 "$EXPECTED_USAGE" "$RADIX" --binary 101
assert_cli 1 "$EXPECTED_USAGE" "$RADIX" --HEX FF
assert_cli 1 "$EXPECTED_USAGE" "$RADIX" --hex 0xFF --dec
assert_cli 1 "$EXPECTED_USAGE" "$RADIX" abc
assert_cli 1 "$EXPECTED_USAGE" "$RADIX" 12abc
assert_cli 1 "$EXPECTED_USAGE" "$RADIX" -1
assert_cli 1 "$EXPECTED_USAGE" "$RADIX" +1
assert_cli 1 "$EXPECTED_USAGE" "$RADIX" 1.5
assert_cli 1 "$EXPECTED_USAGE" "$RADIX" " 1"
assert_cli 1 "$EXPECTED_USAGE" "$RADIX" "1 "

# Invalid digits and incomplete or unsupported prefixes.
assert_cli 1 "$EXPECTED_USAGE" "$RADIX" 0b
assert_cli 1 "$EXPECTED_USAGE" "$RADIX" 0o
assert_cli 1 "$EXPECTED_USAGE" "$RADIX" 0x
assert_cli 1 "$EXPECTED_USAGE" "$RADIX" 0b102
assert_cli 1 "$EXPECTED_USAGE" "$RADIX" --oct 18
assert_cli 1 "$EXPECTED_USAGE" "$RADIX" --hex 0xG
assert_cli 1 "$EXPECTED_USAGE" "$RADIX" 0XFF

# A flag and prefix must identify the same base.
assert_cli 1 "$EXPECTED_USAGE" "$RADIX" --bin 0o10
assert_cli 1 "$EXPECTED_USAGE" "$RADIX" 0x10 --oct

# Values outside the unsigned 64-bit range are rejected.
assert_cli 1 "$EXPECTED_USAGE" "$RADIX" 18446744073709551616
assert_cli 1 "$EXPECTED_USAGE" "$RADIX" --hex 10000000000000000
