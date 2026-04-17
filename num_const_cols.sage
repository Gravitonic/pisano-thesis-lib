load("src/lib_opt2.sage")

for p in primes(10000):
  if p == 2:
    continue

  if p % 5 != 1 and p % 5 != 4:
    continue

  pi_p = pisano(p)

  if pi_p == p - 1:
    const_cols = constant_columns_opt2(p)

    print(f"p={p}\tp mod 20={p % 20}\tpi(p)={pi_p}\tconst_cols={const_cols}\tnum_const_cols={len(const_cols)}")
