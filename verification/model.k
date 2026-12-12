import std;
import collections_bitset from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for j in 1028 { let i = j - 2; var a = collections_bitset::Bits { .. }; var b = collections_bitset::Bits { .. }; collections_bitset::set_bit(b, 511, true);
        let ok = collections_bitset::set_bit(a, i, true); var c = collections_bitset::union_bits(a, b);
        var valid = true; for k in 1024 { if collections_bitset::has(c, k) != (k == 511 || k == i) || collections_bitset::has(a, k) != (k == i) { valid = false; } }
        law(j, j >= 2 && j < 1026, ok, valid); }
}
