def pisano(m: int):
  n = 1
  a, b = 1, 1

  while (a, b) != (0, 1):
    n += 1
    a, b = b, (a + b) % m

  return n

def alpha(m: int):
  n = 1
  a, b = 1, 1

  while a != 0:
    n += 1
    a, b = b, (a + b) % m

  return n

def omega(m: int):
  return pisano(m) / alpha(m)

print("p\tord(l1)\tord(l2)\tpi(p)\talpha(p)\tomega(p)")

for p in primes(10_000):
  if p == 2:
    pass

  if p % 5 == 2 or p % 5 == 3:
    pass

  A = matrix(GF(p), [[1, 1], [1, 0]])

  [phi1, phi2] = A.eigenvalues()

  al = alpha(p)

  pis = pisano(p)

  print(f"{p}\t{al}\t{omega(p)}\t{phi1.multiplicative_order()}\t{phi2.multiplicative_order()}\t{phi1^al}\t{phi2^al}\t{pis}\t{alpha(p)}\t{omega(p)}\t{phi1^{pis/4} if pis % 4 == 0 else ""}")


