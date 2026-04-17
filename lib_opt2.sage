def pisano(m: int):
  n = 1
  a, b = 1, 1

  while (a, b) != (0, 1):
    n += 1
    a, b = b, (a + b) % m

  return n

def pisano_seq(m: int, n: int | None = None):
  seq = [0]
  a, b = 1, 1

  while (a, b) != (0, 1):
    if len(seq) >= n:
      break

    seq.append(a)
    a, b = b, (a + b) % m

  return seq

def pisano_diffs_opt2(p: int):
  Z = Zmod(p)

  n = pisano(p)
  seq = pisano_seq(p ** 2, n * 2)

  return [Z((seq[i+n] - seq[i]) / p) for i in range(n)]

def constant_columns_opt2(p: int):
  n = pisano(p)
  seq = pisano_seq(p ** 2, n * 2)

  return {i for i in range(n) if seq[i] == seq[i + n]}
