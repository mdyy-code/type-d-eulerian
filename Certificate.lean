import Std

/-!
Integer certificates for the test-point lemma in the type-D paper.
Only the finite inequalities are checked here. No numerical approximation
to roots or to powers of transcendental constants is used.
-/
set_option maxHeartbeats 10000000
set_option maxRecDepth 8192
namespace TypeD

-- The current row has length i, including the last zero for type A.
def next (isB : Bool) (i : Nat) (v : List Nat) : List Nat :=
  (List.range (i+1)).map fun k =>
    let l := if isB then 2*k+1 else k+1
    let r := if isB then 2*(i-k)+1 else i-k
    l * (v[k]?.getD 0) + r * ((0 :: v)[k]?.getD 0)

def row (isB : Bool) : Nat → List Nat
  | 0 => [1]
  | n+1 => next isB (n+1) (row isB n)

-- p > 0, q > 0. The test argument is -p/q.
def hom (p q : Nat) : List Nat → Int
  | [] => 0
  | a :: rest => ((a * q^rest.length : Nat) : Int) - p * hom p q rest

def test (n j q : Nat) (first : Bool) : Bool :=
  let p := 100
  let b := hom p q (row true n)
  let u := if j % 2 == 1 then -b else b
  let c := - ((n * 2^(n-1) * p : Nat) : Int) * hom p q (row false (n-1))
  let v := if j % 2 == 1 then -c else c
  let w := (q+p)^(n-n%2) * (q-p)^(n%2)
  decide (u > (w : Int)) && (if first then decide (v > 0) else decide (v < 0))

def passes (n : Nat) : Nat → Nat → List Nat → Bool
  | j, _, [] => j == n/2
  | _, _, [_] => false
  | j, last, q :: r :: rest =>
    100 < r && r < q && q < last && test n j q true && test n j r false &&
      passes n (j+1) r rest

def good (n : Nat) (qs : List Nat) : Bool := passes n 1 100000000000 qs

theorem n4 : good 4 [3239, 372] = true := by decide +kernel
#print axioms n4
theorem n5 : good 5 [10897, 987] = true := by decide +kernel
#print axioms n5
theorem n6 : good 6 [34104, 2301, 1182, 232] = true := by decide +kernel
#print axioms n6
theorem n7 : good 7 [104870, 5093, 2257, 454] = true := by decide +kernel
#print axioms n7
theorem n8 : good 8 [319531, 10897, 4183, 810, 608, 186] = true := by decide +kernel
#print axioms n8
theorem n9 : good 9 [973785, 22697, 7484, 1391, 978, 312] = true := by decide +kernel
#print axioms n9
theorem n10 : good 10 [2909371, 46870, 13154, 2301, 1517, 494, 418, 164] = true := by decide +kernel
#print axioms n10
theorem n11 : good 11 [8779434, 95892, 22923, 3754, 2301, 753, 608, 250] = true := by decide +kernel
#print axioms n11
theorem n12 : good 12 [26493388, 194305, 39585, 5963, 3436, 1105, 874, 366, 327, 151] = true := by decide +kernel
#print axioms n12
theorem n13 : good 13 [79156772, 393776, 67707, 9397, 5093, 1607, 1216, 517, 450, 216] = true := by decide +kernel
#print axioms n13
theorem n14 : good 14 [238869329, 798071, 114691, 14815, 7484, 2301, 1687, 718, 608, 300, 276, 142] = true := by decide +kernel
#print axioms n14
theorem n15 : good 15 [713693012, 1601483, 194305, 22923, 11005, 3271, 2301, 978, 810, 402, 366, 194] = true := by decide +kernel
#print axioms n15
theorem n16 : good 16 [2132369895, 3213751, 329212, 35487, 15881, 4570, 3114, 1313, 1065, 532, 474, 258, 244, 136] = true := by decide +kernel
#print axioms n16
theorem n17 : good 17 [6434799593, 6449185, 557804, 54950, 22923, 6390, 4224, 1737, 1391, 698, 608, 336, 312, 179] = true := by decide +kernel
#print axioms n17
theorem n18 : good 18 [19225876105, 12941940, 935791, 84262, 33102, 8854, 5620, 2301, 1788, 898, 774, 430, 396, 232, 220, 131] = true := by decide +kernel
#print axioms n18
theorem n19 : good 19 [41364894401, 25971365, 1569928, 127950, 47338, 12152, 7484, 3024, 2301, 1149, 978, 547, 494, 294, 276, 168] = true := by decide +kernel
#print axioms n19
end TypeD
