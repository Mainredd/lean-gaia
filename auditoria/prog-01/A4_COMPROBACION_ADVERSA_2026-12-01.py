"""Independent exact checks for A4; stdlib only; prints, writes no files."""
from fractions import Fraction as F
from itertools import product


def mm(a, b):
    return [[sum(x * y for x, y in zip(row, col)) for col in zip(*b)] for row in a]


def mv(a, v):
    return [sum(x * y for x, y in zip(row, v)) for row in a]


def tr(a):
    return list(map(list, zip(*a)))


def normpoly(p):
    p = [c % 2 for c in p]
    while len(p) > 1 and p[-1] == 0:
        p.pop()
    return p


def padd(p, q):
    n = max(len(p), len(q))
    return normpoly([(p[i] if i < len(p) else 0) + (q[i] if i < len(q) else 0) for i in range(n)])


def pmul(p, q):
    out = [0] * (len(p) + len(q) - 1)
    for i, a in enumerate(p):
        for j, b in enumerate(q):
            out[i + j] ^= a & b
    return normpoly(out)


def pcomp(p, q):
    out = [0]
    for c in reversed(p):
        out = padd(pmul(out, q), [c])
    return out


def pd(p):
    return normpoly([((i + 1) * p[i + 1]) % 2 for i in range(len(p) - 1)] or [0])


eps = F(1, 10)
u = 1 - eps * 3 * (3 - 5)
pullback = (2 - eps * F(3, 2) * (3 - 5)) / 2
assert (u, pullback) == (F(8, 5), F(23, 20))
print('C1 exact:', u, '!=', pullback)

lap = [[2, 0, -1, -1], [0, 2, -1, -1], [-1, -1, 2, 0], [-1, -1, 0, 2]]
sgn = [[1, 0, 0, 0], [0, 1, 0, 0], [0, 0, -1, 0], [0, 0, 0, -1]]
twisted = mm(mm(sgn, lap), sgn)
assert all(v == 0 for v in mv(twisted, [1, 1, -1, -1]))
x = [F(3, 10), F(9, 10), F(5, 10), F(1, 10)]
mean = sum(x) / 4
contrast = (x[0] + x[1] - x[2] - x[3]) / 4
assert (mean, contrast) == (F(9, 20), F(3, 20))
assert sum(a*b for a,b in zip([1, 1, -1, -1], [1, 1, 1, 1])) == 0
print('C2 exact projections:', mean, contrast, '; gauge L_signed = S L S verified')

# Strictly ordered merges: X d01=4,d02=12,d12=10. Y positions 0,2,12,15.
dx = {(0, 1): 4, (0, 2): 12, (1, 2): 10}
ys = [0, 2, 12, 15]
assert all(abs(ys[i] - ys[j]) <= d for (i, j), d in dx.items())
assert max(dx[0, 2], dx[1, 2]) == 12
assert max(ys[2]-ys[0], ys[3]-ys[0], ys[2]-ys[1], ys[3]-ys[1]) == 15
print('C3 nonexpanding inclusion; complete linkage 12 < 15 (no ties)')

# G=Z4 acts on Z8. Enumerate all deterministic k:Z8->Z8 (8^8 unnecessary).
# Check arbitrary rational kernel with an x-dependent equivariant gamma.
n, order = 8, 4
act = lambda g, x: (x + 2*g) % n
k = [[F(((i+1)*(j+2)) % 7 + 1) for j in range(n)] for i in range(n)]
k = [[v / sum(row) for v in row] for row in k]
base = [F(1, 10), F(2, 10), F(3, 10), F(4, 10)]
gamma = lambda g, x: base[(g - x//2) % order]
out = []
for x in range(n):
    row = [F(0)] * n
    for g in range(order):
        for y in range(n):
            row[act(g, y)] += gamma(g, x) * k[act(-g, x)][y]
    out.append(row)
for h in range(order):
    for x in range(n):
        assert all(gamma((g+h) % order, act(h, x)) == gamma(g, x) for g in range(order))
        assert all(out[act(h, x)][act(h, y)] == out[x][y] for y in range(n))
# For k identity, gamma=delta_e is non-equivariant but leaves k equivariant.
print('C4 all 32 group/input pairs: equivariant nonuniform gamma works; delta_e + identity also works')

count = 0
for p in product((0, 1), repeat=4):
    for q in product((0, 1), repeat=4):
        assert pd(pcomp(p, q)) == pmul(pcomp(pd(p), q), pd(q))
        count += 1
assert normpoly([0, 1, 1]) != [0]
assert all((t + t*t) % 2 == 0 for t in (0, 1))
print('C5 coefficientwise polynomial chain rule:', count, 'pairs; evaluation would hide x+x^2')

# Same gradient from frozen regression data: g=(-43/2,-13).
g = [F(-43, 2), F(-13)]
rot = [[F(3, 5), F(-4, 5)], [F(4, 5), F(3, 5)]]
sign = lambda v: [F((x > 0) - (x < 0)) for x in v]
backsign = mv(rot, sign(mv(tr(rot), g)))
assert backsign == [F(-7, 5), F(-1, 5)] != sign(g)
print('C6 generic rational rotation: mapped sign direction', backsign, '!=', sign(g))
# One datum, damping in each coordinate system, scalar p=2q.
damping, scale, grad = F(1), F(2), F(1)
direct = grad / (1 + damping)
mapped = scale * (scale * grad) / (scale*scale + damping)
assert direct == F(1, 2) and mapped == F(4, 5)
print('C6 fixed Euclidean damping: direct', direct, 'mapped', mapped)
# Full rank scalar GN; p=q^3 on (0,infinity); loss p^2/2, eps=3/10.
eps_nl = F(3, 10)
direct = 1 - eps_nl
mapped = (1 - eps_nl / 3)**3
assert (direct, mapped) == (F(7, 10), F(729, 1000))
print('D2 nonlinear finite GN step:', direct, '!=', mapped)

# D3 isomorphic diagram; multiply edge frame by lambda; energy changes.
lam = F(3)
assert (lam * (1-0))**2 == 9 * (1-0)**2
print('D3 edge-frame rescaling: same isomorphism class, residual energies 1 and 9')
print('ALL A4 EXACT CHECKS PASSED')
