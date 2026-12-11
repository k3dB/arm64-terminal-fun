OUTPUT_ZERO="Binary:      0000_0000
Octal:       0
Decimal:     0
Hexadecimal: 00"

OUTPUT_TEN="Binary:      0000_1010
Octal:       12
Decimal:     10
Hexadecimal: 0A"

OUTPUT_FIFTEEN="Binary:      0000_1111
Octal:       17
Decimal:     15
Hexadecimal: 0F"

OUTPUT_255="Binary:      1111_1111
Octal:       377
Decimal:     255
Hexadecimal: FF"

OUTPUT_256="Binary:      0000_0001 0000_0000
Octal:       400
Decimal:     256
Hexadecimal: 01_00"

OUTPUT_DEADBEEF="Binary:      1101_1110 1010_1101 1011_1110 1110_1111
Octal:       33_653_337_357
Decimal:     3,735,928,559
Hexadecimal: DEAD_BEEF"

OUTPUT_HEX64="Binary:      0000_0001 0010_0011 0100_0101 0110_0111 1000_1001 1010_1011 1100_1101 1110_1111
Octal:       44_321_263_611_552_746_757
Decimal:     81,985,529,216,486,895
Hexadecimal: 0123_4567 89AB_CDEF"

OUTPUT_UINT64_MAX="Binary:      1111_1111 1111_1111 1111_1111 1111_1111 1111_1111 1111_1111 1111_1111 1111_1111
Octal:       1_777_777_777_777_777_777_777
Decimal:     18,446,744,073,709,551,615
Hexadecimal: FFFF_FFFF FFFF_FFFF"

# Decimal is the default input base.
assert_output "$OUTPUT_ZERO" "$RADIX" 0
assert_output "$OUTPUT_TEN" "$RADIX" 10
assert_output "$OUTPUT_256" "$RADIX" 256

# Flags can select the input base before or after the integer.
assert_output "$OUTPUT_TEN" "$RADIX" --bin 1010
assert_output "$OUTPUT_TEN" "$RADIX" 1010 --bin
assert_output "$OUTPUT_FIFTEEN" "$RADIX" --oct 17
assert_output "$OUTPUT_FIFTEEN" "$RADIX" 17 --oct
assert_output "$OUTPUT_FIFTEEN" "$RADIX" --dec 15
assert_output "$OUTPUT_FIFTEEN" "$RADIX" 15 --dec
assert_output "$OUTPUT_255" "$RADIX" --hex FF
assert_output "$OUTPUT_255" "$RADIX" FF --hex

# Prefixes select a base, and a matching flag is accepted in either order.
assert_output "$OUTPUT_TEN" "$RADIX" 0b1010
assert_output "$OUTPUT_TEN" "$RADIX" --bin 0b1010
assert_output "$OUTPUT_TEN" "$RADIX" 0b1010 --bin
assert_output "$OUTPUT_FIFTEEN" "$RADIX" 0o17
assert_output "$OUTPUT_FIFTEEN" "$RADIX" --oct 0o17
assert_output "$OUTPUT_FIFTEEN" "$RADIX" 0o17 --oct
assert_output "$OUTPUT_255" "$RADIX" 0xFF
assert_output "$OUTPUT_255" "$RADIX" --hex 0xFF
assert_output "$OUTPUT_255" "$RADIX" 0xFF --hex

# Underscores are ignored in both prefixed and unprefixed input.
assert_output "$OUTPUT_DEADBEEF" "$RADIX" --hex 0xDEAD_BEEF
assert_output "$OUTPUT_DEADBEEF" "$RADIX" 0xD_E_A_D_B_E_E_F --hex
assert_output "$OUTPUT_HEX64" "$RADIX" 0x0123_4567_89AB_CDEF
assert_output "$OUTPUT_UINT64_MAX" "$RADIX" 18446744073709551615
