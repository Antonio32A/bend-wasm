# many forks open ONE fresh shared tree at once, round after round: owners
# (mirror hands its last level's subtrees on, so it takes the fields) race to
# wrap the same raw fields, borrowers (sum only reads) walk them meanwhile,
# and the last owner frees. A lost wrapper or a double free breaks the sum.
import Base

type Tree is Data:
  Lf{v: U32}
  Nd{a: Tree, b: Tree}

law gen:
  for +d: Nat
  for +i: U32
  Tree

def gen(d, i):
  match d:
    case 0n:
      Lf{i}
    case 1n+e:
      Nd{gen(e, U32.mul(i, 2)), gen(e, U32.add(U32.mul(i, 2), 1))}

law mirror:
  for +d: Nat
  for t: Tree
  Tree

def mirror(d, t):
  match d:
    case 0n:
      t
    case 1n+e:
      match t:
        case Lf{v}:
          Lf{v}
        case Nd{a, b}:
          Nd{mirror(e, b), mirror(e, a)}

law sum:
  for t: Tree
  U32

def sum(t):
  match t:
    case Lf{v}:
      v
    case Nd{a, b}:
      U32.add(sum(a), sum(b))

law stampede:
  for +d: Nat
  for +t: Tree
  U32

def stampede(d, t):
  match d:
    case 0n:
      U32.add(sum(t), sum(mirror(5n, t)))
    case 1n+e:
      x y = stampede(e, t) stampede(e, t)
      U32.add(x, y)

law rounds:
  for +n: Nat
  for acc: U32
  U32

def rounds(n, acc):
  match n:
    case 0n:
      acc
    case 1n+m:
      rounds(m, U32.add(acc, stampede(6n, gen(6n, 1))))

law main:
  IO(Unit)

def main():
  IO.print(U32.show(rounds(200n, 0)))

#|156467200
