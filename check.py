"""Rational tests for the small degrees of type D. Python standard library."""



def coeffs(n):
    a = [1]
    b = [1]
    for i in range(1, n + 1):
        b = [(2*k+1)*u + (2*(i-k)+1)*v
             for k, (u, v) in enumerate(zip(b+[0], [0]+b))]
        if i < n:
            a = [(k+1)*u + (i-k)*v
                 for k, (u, v) in enumerate(zip(a+[0], [0]+a))]
    c = [0] + [n*2**(n-1)*u for u in a]
    return b, c


def numerator(co, p, q):
    value = 0
    d = 1
    for v in reversed(co):
        value = p*value + d*v
        d *= q
    return value



def pairs(n):
    b, c = coeffs(n)
    grid = [101]
    for _ in range(2050):
        grid.append(grid[-1] + grid[-1]//100)
    tests = []
    for j in range(1, n//2):
        for phase in (1, -1):
            while grid:
                q = grid.pop()
                p = -100
                u = (-1)**j * numerator(b, p, q)
                v = (-1)**j * numerator(c, p, q)
                w = (q-p)**(n-n%2) * (q+p)**(n%2)
                if u > w and phase*v > 0:
                    tests.append(q)
                    break
            else:
                raise ArithmeticError((n, j, phase, tests))
    return tests


if __name__ == "__main__":
    from pathlib import Path
    root = Path(__file__).resolve().parent
    source = (root / "Certificate.lean").read_text(encoding="utf-8")
    rows = []
    for n in range(4, 20):
        qs = pairs(n)
        row = " ".join(map(str, [n] + qs))
        print(row)
        rows.append(row)
        if f"theorem n{n} : good {n} {qs} = true" not in source:
            raise SystemExit(f"Lean data mismatch at n={n}")
    if (root / "certificates.txt").read_text(encoding="utf-8").splitlines() != rows + ["PASS"]:
        raise SystemExit("Certificate transcript mismatch")
    print("PASS")
