namespace collections_bitset;

import std;

struct Bits { data: u8[128] = [0; 128] }
fn set_bit(b: Bits&, i: i64, on: bool) -> bool {
    if i < 0 || i >= 1024 { return false; }
    let mask = (1 << (i % 8)) as u8;
    if on { b.data[i / 8] |= mask; } else { b.data[i / 8] &= 255 - mask; }
    return true;
}
fn has(b: Bits&, i: i64) -> bool {
    return i >= 0 && i < 1024 && (b.data[i / 8] & (1 << (i % 8)) as u8) != 0;
}
fn union_bits(a: Bits&, b: Bits&) -> Bits {
    var c = Bits { .. }; for i in 128 { c.data[i] = a.data[i] | b.data[i]; } return c;
}
fn bitset_diagnostic(i: i64) -> const u8[:] { if i < 0 || i >= 1024 { return "out of bounds"; } return ""; }
