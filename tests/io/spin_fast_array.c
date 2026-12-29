static u32 runs;

static Term SPIN_FAST(fill)(Env e, THR Term* o, Term n, Term a, u64 place,
    u32 i) {
  if (i + n > 1ull << blk_cls(a)) {
    return 0;
  }
  for (u64 k = 0; k < n; k += 1) {
    *blk_ptr(e.mem, place, i + k) = (i + k) * 3;
  }
  runs += 1;
  o[0] = a;
  return 1;
}

Term fast_runs_run(Env e, Term* f, IoWork* w) {
  return runs;
}

static void __attribute__((constructor)) fast_runs_use(void) {
  io_eff(CID(fast_runs), fast_runs_run);
}
