# A SPIN_FAST def may take and give an array of words: the fast path gets the
# block's place, writes it in place and hands the array back, or declines.
import Base

def fast_runs() -> IO(U32):
  import "./spin_fast_array.c"
  import "./spin_fast_array.js"

def fill(n: Nat, a: Array<U32>, +i: U32) -> Array<U32>:
  match n:
    case 0n:
      a
    case 1n+p:
      a[i] <- (i * 3 : U32)
      fill(p, a, (i + 1 : U32))

def added(got: Array<U32> & U32, +acc: U32) -> Array<U32> & U32:
  (a, +v) = got
  (a, (acc + v : U32))

def sum(n: Nat, got: Array<U32> & U32, +i: U32) -> U32:
  match n:
    case 0n:
      Pair.snd(Array<U32>, U32, got)
    case 1n+p:
      (a, +acc) = got
      sum(p, added(a[i], acc), (i + 1 : U32))

def filled(+n: Nat) -> U32:
  sum(8n, (fill(n, Array.new(U32, 3n, 1), 0), 0), 0)

def main() -> IO(Unit):
  do IO<Unit>:
    +before : U32 <- fast_runs()
    IO.print(U32.show(filled(U32.to_nat((before + 5 : U32)))) ++ " " ++ U32.show(filled(U32.to_nat((before + 9 : U32)))))
    after : U32 <- fast_runs()
    IO.print(U32.show(after))

#|33 108
#|1
