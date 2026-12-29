# nodes wider than a take's buffer (40 fields), as wide as the box mask (64)
# and wider (70): 32 forks take ONE fresh shared list of them at once, turn
# its fields around and read it, and a fresh list of 300 drops whole. Then a
# 40-ary tree drops, whose second level already outgrows what a drop holds.
# Build with CCC_OVERRIDE_OPTIONS=+-DBEND_POISON to also fail a read of a
# freed node, a hole in a node and a live field the mask leaves out.
import Base

type Tree is Data:
  Lf{v: U32}
  Nd{a: Tree, b: Tree}

def tree(+d: Nat, +i: U32) -> Tree:
  match d:
    case 0n:
      Lf{i}
    case 1n+e:
      Nd{tree(e, i), tree(e, U32.add(i, 1))}

def sum(t: Tree) -> U32:
  match t:
    case Lf{v}:
      v
    case Nd{a, b}:
      U32.add(sum(a), sum(b))

type W40 is Data:
  E40{}
  N40{a0: U32, a1: Tree, a2: Tree, a3: U32, a4: Tree, a5: Tree, a6: U32, a7: Tree, a8: Tree, a9: U32, a10: Tree, a11: Tree, a12: U32, a13: Tree, a14: Tree, a15: U32, a16: Tree, a17: Tree, a18: U32, a19: Tree, a20: Tree, a21: U32, a22: Tree, a23: Tree, a24: U32, a25: Tree, a26: Tree, a27: U32, a28: Tree, a29: Tree, a30: U32, a31: Tree, a32: Tree, a33: U32, a34: Tree, a35: Tree, a36: U32, a37: Tree, a38: Tree, rest: W40}

def make40(+n: Nat, +s: U32) -> W40:
  match n:
    case 0n:
      E40{}
    case 1n+m:
      N40{1, tree(1n, U32.add(s, 1)), tree(1n, U32.add(s, 2)), 1, tree(1n, U32.add(s, 4)), tree(1n, U32.add(s, 5)), 1, tree(1n, U32.add(s, 7)), tree(1n, U32.add(s, 8)), 1, tree(1n, U32.add(s, 10)), tree(1n, U32.add(s, 11)), 1, tree(1n, U32.add(s, 13)), tree(1n, U32.add(s, 14)), 1, tree(1n, U32.add(s, 16)), tree(1n, U32.add(s, 17)), 1, tree(1n, U32.add(s, 19)), tree(1n, U32.add(s, 20)), 1, tree(1n, U32.add(s, 22)), tree(1n, U32.add(s, 23)), 1, tree(1n, U32.add(s, 25)), tree(1n, U32.add(s, 26)), 1, tree(1n, U32.add(s, 28)), tree(1n, U32.add(s, 29)), 1, tree(1n, U32.add(s, 31)), tree(1n, U32.add(s, 32)), 1, tree(1n, U32.add(s, 34)), tree(1n, U32.add(s, 35)), 1, tree(1n, U32.add(s, 37)), tree(1n, U32.add(s, 38)), make40(m, U32.add(s, 1))}

def total40(x: W40) -> U32:
  match x:
    case E40{}:
      0
    case N40{a0, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25, a26, a27, a28, a29, a30, a31, a32, a33, a34, a35, a36, a37, a38, rest}:
      U32.add(sum(a38), U32.add(sum(a37), U32.add(a36, U32.add(sum(a35), U32.add(sum(a34), U32.add(a33, U32.add(sum(a32), U32.add(sum(a31), U32.add(a30, U32.add(sum(a29), U32.add(sum(a28), U32.add(a27, U32.add(sum(a26), U32.add(sum(a25), U32.add(a24, U32.add(sum(a23), U32.add(sum(a22), U32.add(a21, U32.add(sum(a20), U32.add(sum(a19), U32.add(a18, U32.add(sum(a17), U32.add(sum(a16), U32.add(a15, U32.add(sum(a14), U32.add(sum(a13), U32.add(a12, U32.add(sum(a11), U32.add(sum(a10), U32.add(a9, U32.add(sum(a8), U32.add(sum(a7), U32.add(a6, U32.add(sum(a5), U32.add(sum(a4), U32.add(a3, U32.add(sum(a2), U32.add(sum(a1), U32.add(a0, total40(rest))))))))))))))))))))))))))))))))))))))))

def turn40(x: W40) -> W40:
  match x:
    case E40{}:
      E40{}
    case N40{a0, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25, a26, a27, a28, a29, a30, a31, a32, a33, a34, a35, a36, a37, a38, rest}:
      N40{a0, a38, a37, a3, a35, a34, a6, a32, a31, a9, a29, a28, a12, a26, a25, a15, a23, a22, a18, a20, a19, a21, a17, a16, a24, a14, a13, a27, a11, a10, a30, a8, a7, a33, a5, a4, a36, a2, a1, turn40(rest)}

def waste40(x: W40) -> U32:
  0

def fan40(+d: Nat, +t: W40) -> U32:
  match d:
    case 0n:
      U32.add(total40(t), total40(turn40(t)))
    case 1n+e:
      x y = fan40(e, t) fan40(e, t)
      U32.add(x, y)

type W64 is Data:
  E64{}
  N64{a0: U32, a1: Tree, a2: Tree, a3: U32, a4: Tree, a5: Tree, a6: U32, a7: Tree, a8: Tree, a9: U32, a10: Tree, a11: Tree, a12: U32, a13: Tree, a14: Tree, a15: U32, a16: Tree, a17: Tree, a18: U32, a19: Tree, a20: Tree, a21: U32, a22: Tree, a23: Tree, a24: U32, a25: Tree, a26: Tree, a27: U32, a28: Tree, a29: Tree, a30: U32, a31: Tree, a32: Tree, a33: U32, a34: Tree, a35: Tree, a36: U32, a37: Tree, a38: Tree, a39: U32, a40: Tree, a41: Tree, a42: U32, a43: Tree, a44: Tree, a45: U32, a46: Tree, a47: Tree, a48: U32, a49: Tree, a50: Tree, a51: U32, a52: Tree, a53: Tree, a54: U32, a55: Tree, a56: Tree, a57: U32, a58: Tree, a59: Tree, a60: U32, a61: Tree, a62: Tree, rest: W64}

def make64(+n: Nat, +s: U32) -> W64:
  match n:
    case 0n:
      E64{}
    case 1n+m:
      N64{1, tree(1n, U32.add(s, 1)), tree(1n, U32.add(s, 2)), 1, tree(1n, U32.add(s, 4)), tree(1n, U32.add(s, 5)), 1, tree(1n, U32.add(s, 7)), tree(1n, U32.add(s, 8)), 1, tree(1n, U32.add(s, 10)), tree(1n, U32.add(s, 11)), 1, tree(1n, U32.add(s, 13)), tree(1n, U32.add(s, 14)), 1, tree(1n, U32.add(s, 16)), tree(1n, U32.add(s, 17)), 1, tree(1n, U32.add(s, 19)), tree(1n, U32.add(s, 20)), 1, tree(1n, U32.add(s, 22)), tree(1n, U32.add(s, 23)), 1, tree(1n, U32.add(s, 25)), tree(1n, U32.add(s, 26)), 1, tree(1n, U32.add(s, 28)), tree(1n, U32.add(s, 29)), 1, tree(1n, U32.add(s, 31)), tree(1n, U32.add(s, 32)), 1, tree(1n, U32.add(s, 34)), tree(1n, U32.add(s, 35)), 1, tree(1n, U32.add(s, 37)), tree(1n, U32.add(s, 38)), 1, tree(1n, U32.add(s, 40)), tree(1n, U32.add(s, 41)), 1, tree(1n, U32.add(s, 43)), tree(1n, U32.add(s, 44)), 1, tree(1n, U32.add(s, 46)), tree(1n, U32.add(s, 47)), 1, tree(1n, U32.add(s, 49)), tree(1n, U32.add(s, 50)), 1, tree(1n, U32.add(s, 52)), tree(1n, U32.add(s, 53)), 1, tree(1n, U32.add(s, 55)), tree(1n, U32.add(s, 56)), 1, tree(1n, U32.add(s, 58)), tree(1n, U32.add(s, 59)), 1, tree(1n, U32.add(s, 61)), tree(1n, U32.add(s, 62)), make64(m, U32.add(s, 1))}

def total64(x: W64) -> U32:
  match x:
    case E64{}:
      0
    case N64{a0, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25, a26, a27, a28, a29, a30, a31, a32, a33, a34, a35, a36, a37, a38, a39, a40, a41, a42, a43, a44, a45, a46, a47, a48, a49, a50, a51, a52, a53, a54, a55, a56, a57, a58, a59, a60, a61, a62, rest}:
      U32.add(sum(a62), U32.add(sum(a61), U32.add(a60, U32.add(sum(a59), U32.add(sum(a58), U32.add(a57, U32.add(sum(a56), U32.add(sum(a55), U32.add(a54, U32.add(sum(a53), U32.add(sum(a52), U32.add(a51, U32.add(sum(a50), U32.add(sum(a49), U32.add(a48, U32.add(sum(a47), U32.add(sum(a46), U32.add(a45, U32.add(sum(a44), U32.add(sum(a43), U32.add(a42, U32.add(sum(a41), U32.add(sum(a40), U32.add(a39, U32.add(sum(a38), U32.add(sum(a37), U32.add(a36, U32.add(sum(a35), U32.add(sum(a34), U32.add(a33, U32.add(sum(a32), U32.add(sum(a31), U32.add(a30, U32.add(sum(a29), U32.add(sum(a28), U32.add(a27, U32.add(sum(a26), U32.add(sum(a25), U32.add(a24, U32.add(sum(a23), U32.add(sum(a22), U32.add(a21, U32.add(sum(a20), U32.add(sum(a19), U32.add(a18, U32.add(sum(a17), U32.add(sum(a16), U32.add(a15, U32.add(sum(a14), U32.add(sum(a13), U32.add(a12, U32.add(sum(a11), U32.add(sum(a10), U32.add(a9, U32.add(sum(a8), U32.add(sum(a7), U32.add(a6, U32.add(sum(a5), U32.add(sum(a4), U32.add(a3, U32.add(sum(a2), U32.add(sum(a1), U32.add(a0, total64(rest))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

def turn64(x: W64) -> W64:
  match x:
    case E64{}:
      E64{}
    case N64{a0, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25, a26, a27, a28, a29, a30, a31, a32, a33, a34, a35, a36, a37, a38, a39, a40, a41, a42, a43, a44, a45, a46, a47, a48, a49, a50, a51, a52, a53, a54, a55, a56, a57, a58, a59, a60, a61, a62, rest}:
      N64{a0, a62, a61, a3, a59, a58, a6, a56, a55, a9, a53, a52, a12, a50, a49, a15, a47, a46, a18, a44, a43, a21, a41, a40, a24, a38, a37, a27, a35, a34, a30, a32, a31, a33, a29, a28, a36, a26, a25, a39, a23, a22, a42, a20, a19, a45, a17, a16, a48, a14, a13, a51, a11, a10, a54, a8, a7, a57, a5, a4, a60, a2, a1, turn64(rest)}

def waste64(x: W64) -> U32:
  0

def fan64(+d: Nat, +t: W64) -> U32:
  match d:
    case 0n:
      U32.add(total64(t), total64(turn64(t)))
    case 1n+e:
      x y = fan64(e, t) fan64(e, t)
      U32.add(x, y)

type W70 is Data:
  E70{}
  N70{a0: U32, a1: Tree, a2: Tree, a3: U32, a4: Tree, a5: Tree, a6: U32, a7: Tree, a8: Tree, a9: U32, a10: Tree, a11: Tree, a12: U32, a13: Tree, a14: Tree, a15: U32, a16: Tree, a17: Tree, a18: U32, a19: Tree, a20: Tree, a21: U32, a22: Tree, a23: Tree, a24: U32, a25: Tree, a26: Tree, a27: U32, a28: Tree, a29: Tree, a30: U32, a31: Tree, a32: Tree, a33: U32, a34: Tree, a35: Tree, a36: U32, a37: Tree, a38: Tree, a39: U32, a40: Tree, a41: Tree, a42: U32, a43: Tree, a44: Tree, a45: U32, a46: Tree, a47: Tree, a48: U32, a49: Tree, a50: Tree, a51: U32, a52: Tree, a53: Tree, a54: U32, a55: Tree, a56: Tree, a57: U32, a58: Tree, a59: Tree, a60: U32, a61: Tree, a62: Tree, a63: U32, a64: Tree, a65: Tree, a66: U32, a67: Tree, a68: Tree, rest: W70}

def make70(+n: Nat, +s: U32) -> W70:
  match n:
    case 0n:
      E70{}
    case 1n+m:
      N70{1, tree(1n, U32.add(s, 1)), tree(1n, U32.add(s, 2)), 1, tree(1n, U32.add(s, 4)), tree(1n, U32.add(s, 5)), 1, tree(1n, U32.add(s, 7)), tree(1n, U32.add(s, 8)), 1, tree(1n, U32.add(s, 10)), tree(1n, U32.add(s, 11)), 1, tree(1n, U32.add(s, 13)), tree(1n, U32.add(s, 14)), 1, tree(1n, U32.add(s, 16)), tree(1n, U32.add(s, 17)), 1, tree(1n, U32.add(s, 19)), tree(1n, U32.add(s, 20)), 1, tree(1n, U32.add(s, 22)), tree(1n, U32.add(s, 23)), 1, tree(1n, U32.add(s, 25)), tree(1n, U32.add(s, 26)), 1, tree(1n, U32.add(s, 28)), tree(1n, U32.add(s, 29)), 1, tree(1n, U32.add(s, 31)), tree(1n, U32.add(s, 32)), 1, tree(1n, U32.add(s, 34)), tree(1n, U32.add(s, 35)), 1, tree(1n, U32.add(s, 37)), tree(1n, U32.add(s, 38)), 1, tree(1n, U32.add(s, 40)), tree(1n, U32.add(s, 41)), 1, tree(1n, U32.add(s, 43)), tree(1n, U32.add(s, 44)), 1, tree(1n, U32.add(s, 46)), tree(1n, U32.add(s, 47)), 1, tree(1n, U32.add(s, 49)), tree(1n, U32.add(s, 50)), 1, tree(1n, U32.add(s, 52)), tree(1n, U32.add(s, 53)), 1, tree(1n, U32.add(s, 55)), tree(1n, U32.add(s, 56)), 1, tree(1n, U32.add(s, 58)), tree(1n, U32.add(s, 59)), 1, tree(1n, U32.add(s, 61)), tree(1n, U32.add(s, 62)), 1, tree(1n, U32.add(s, 64)), tree(1n, U32.add(s, 65)), 1, tree(1n, U32.add(s, 67)), tree(1n, U32.add(s, 68)), make70(m, U32.add(s, 1))}

def total70(x: W70) -> U32:
  match x:
    case E70{}:
      0
    case N70{a0, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25, a26, a27, a28, a29, a30, a31, a32, a33, a34, a35, a36, a37, a38, a39, a40, a41, a42, a43, a44, a45, a46, a47, a48, a49, a50, a51, a52, a53, a54, a55, a56, a57, a58, a59, a60, a61, a62, a63, a64, a65, a66, a67, a68, rest}:
      U32.add(sum(a68), U32.add(sum(a67), U32.add(a66, U32.add(sum(a65), U32.add(sum(a64), U32.add(a63, U32.add(sum(a62), U32.add(sum(a61), U32.add(a60, U32.add(sum(a59), U32.add(sum(a58), U32.add(a57, U32.add(sum(a56), U32.add(sum(a55), U32.add(a54, U32.add(sum(a53), U32.add(sum(a52), U32.add(a51, U32.add(sum(a50), U32.add(sum(a49), U32.add(a48, U32.add(sum(a47), U32.add(sum(a46), U32.add(a45, U32.add(sum(a44), U32.add(sum(a43), U32.add(a42, U32.add(sum(a41), U32.add(sum(a40), U32.add(a39, U32.add(sum(a38), U32.add(sum(a37), U32.add(a36, U32.add(sum(a35), U32.add(sum(a34), U32.add(a33, U32.add(sum(a32), U32.add(sum(a31), U32.add(a30, U32.add(sum(a29), U32.add(sum(a28), U32.add(a27, U32.add(sum(a26), U32.add(sum(a25), U32.add(a24, U32.add(sum(a23), U32.add(sum(a22), U32.add(a21, U32.add(sum(a20), U32.add(sum(a19), U32.add(a18, U32.add(sum(a17), U32.add(sum(a16), U32.add(a15, U32.add(sum(a14), U32.add(sum(a13), U32.add(a12, U32.add(sum(a11), U32.add(sum(a10), U32.add(a9, U32.add(sum(a8), U32.add(sum(a7), U32.add(a6, U32.add(sum(a5), U32.add(sum(a4), U32.add(a3, U32.add(sum(a2), U32.add(sum(a1), U32.add(a0, total70(rest))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

def turn70(x: W70) -> W70:
  match x:
    case E70{}:
      E70{}
    case N70{a0, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25, a26, a27, a28, a29, a30, a31, a32, a33, a34, a35, a36, a37, a38, a39, a40, a41, a42, a43, a44, a45, a46, a47, a48, a49, a50, a51, a52, a53, a54, a55, a56, a57, a58, a59, a60, a61, a62, a63, a64, a65, a66, a67, a68, rest}:
      N70{a0, a68, a67, a3, a65, a64, a6, a62, a61, a9, a59, a58, a12, a56, a55, a15, a53, a52, a18, a50, a49, a21, a47, a46, a24, a44, a43, a27, a41, a40, a30, a38, a37, a33, a35, a34, a36, a32, a31, a39, a29, a28, a42, a26, a25, a45, a23, a22, a48, a20, a19, a51, a17, a16, a54, a14, a13, a57, a11, a10, a60, a8, a7, a63, a5, a4, a66, a2, a1, turn70(rest)}

def waste70(x: W70) -> U32:
  0

def fan70(+d: Nat, +t: W70) -> U32:
  match d:
    case 0n:
      U32.add(total70(t), total70(turn70(t)))
    case 1n+e:
      x y = fan70(e, t) fan70(e, t)
      U32.add(x, y)

type Rose is Data:
  Bud{v: U32}
  Rose{r0: Rose, r1: Rose, r2: Rose, r3: Rose, r4: Rose, r5: Rose, r6: Rose, r7: Rose, r8: Rose, r9: Rose, r10: Rose, r11: Rose, r12: Rose, r13: Rose, r14: Rose, r15: Rose, r16: Rose, r17: Rose, r18: Rose, r19: Rose, r20: Rose, r21: Rose, r22: Rose, r23: Rose, r24: Rose, r25: Rose, r26: Rose, r27: Rose, r28: Rose, r29: Rose, r30: Rose, r31: Rose, r32: Rose, r33: Rose, r34: Rose, r35: Rose, r36: Rose, r37: Rose, r38: Rose, r39: Rose}

def rose(+d: Nat, +i: U32) -> Rose:
  match d:
    case 0n:
      Bud{i}
    case 1n+e:
      Rose{rose(e, 0), rose(e, 1), rose(e, 2), rose(e, 3), rose(e, 4), rose(e, 5), rose(e, 6), rose(e, 7), rose(e, 8), rose(e, 9), rose(e, 10), rose(e, 11), rose(e, 12), rose(e, 13), rose(e, 14), rose(e, 15), rose(e, 16), rose(e, 17), rose(e, 18), rose(e, 19), rose(e, 20), rose(e, 21), rose(e, 22), rose(e, 23), rose(e, 24), rose(e, 25), rose(e, 26), rose(e, 27), rose(e, 28), rose(e, 29), rose(e, 30), rose(e, 31), rose(e, 32), rose(e, 33), rose(e, 34), rose(e, 35), rose(e, 36), rose(e, 37), rose(e, 38), rose(e, 39)}

def wilt(x: Rose) -> U32:
  0

def main() -> IO(Unit):
  IO.print(String.join([U32.show(U32.add(waste40(make40(300n, 1)), fan40(5n, make40(9n, 1)))), U32.show(U32.add(waste64(make64(300n, 1)), fan64(5n, make64(9n, 1)))), U32.show(U32.add(waste70(make70(300n, 1)), fan70(5n, make70(9n, 1)))), U32.show(wilt(rose(3n, 0)))], " "))

#|756288 1802304 2132928 0
