def pisano(m: int):
  n = 1
  a, b = 1, 1

  while (a, b) != (0, 1):
    n += 1
    a, b = b, (a + b) % m

  return n

def pisano_seq(m: int):
  """
  Returns the Fibonacci sequence modulo m until it repeats.
  """
  seq = Sequence([0])
  a, b = 1, 1

  while (a, b) != (0, 1):
    seq.append(a)
    a, b = b, (a + b) % m

  return seq

def pisano_mtx(p: int, exp: int = 2, nrow_exp: int = 1):
  ncol_exp = (exp - 1) - nrow_exp
  return matrix(p ** nrow_exp, (p ** ncol_exp) * pisano(p), pisano_seq(p ** exp))

def pisano_diffs(mtx, div: int = 1):
  diffs = []

  for i in range(mtx.ncols()):
    first_row = mtx[0][i]
    second_row = mtx[1][i]
    diffs.append((second_row - first_row) / div)

  return diffs

def constant_columns(mtx: matrix):
  return [j for j in range(mtx.ncols()) if len(set(mtx.column(j))) == 1]

def constant_columns_symmetric(mtx: matrix):
  # this works for even numbers, so it works for pi(p) where p > 2

  cols = constant_columns(mtx)
  N = mtx.ncols()
  return all((N - x) in cols for x in cols)

def entry_point(m: int):
  n = 1
  a, b = 1, 1

  while a != 0:
    n += 1
    a, b = b, (a + b) % m

  return n
