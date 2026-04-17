def pisano(m: int):
  n = 1
  a, b = 1, 1

  while (a, b) != (0, 1):
    n += 1
    a, b = b, (a + b) % m

  return n

def optimized_constant_columns(p: int):
  n = pisano(p)

  A = matrix(Zmod(p**2), [[1, 1], [1, 0]])

  D = (A**n - matrix.identity(2)) / p

  cols = set()

  Fj = vector([1, 0])
  for j in range(n):
    if D.row(1).dot_product(Fj) % p == 0:
      cols.add(j)

    Fj = A * Fj

  return cols

def optimized_constant_columns_symmetric(p: int, cols: set | None = None):
  if cols is None:
    cols = optimized_constant_columns(p)
  N = pisano(p)

  return all((N - x) in cols for x in cols)
