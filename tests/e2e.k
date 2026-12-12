import std;
import collections_bitset from "..";

fn main() {
    var a = collections_bitset::Bits { .. }; var b = collections_bitset::Bits { .. };
    for i in 512 { collections_bitset::set_bit(a, i * 2, true); collections_bitset::set_bit(b, i * 2 + 1, true); }
    var c = collections_bitset::union_bits(a, b);
    for i in 1024 { assert(collections_bitset::has(c, i) && collections_bitset::set_bit(c, i, false) && !collections_bitset::has(c, i)); }
    assert(collections_bitset::has(a, 0) && !collections_bitset::has(b, 0));
    print("E2E OK");
}
