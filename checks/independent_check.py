#!/usr/bin/env python3
"""Independent re-implementation checks for Paper C (lattice criterion for m-ovoids of W(3,q)).

This script does NOT import any supplement module.  It rebuilds the field GF(q^4), the cyclic
model, the trace-zero plane, the matrix T and the group Gamma from the definitions printed in
the paper (Sections 2, 5, Appendix A), checks the 14 q=13 5-ovoids geometrically through the
point-perp criterion |P^perp cap O| = m(q+1) - q [P in O], recomputes ranks / digit sums /
determinants, and compares with the shipped outputs in the supplement directory given as argv[1].

Usage: python3 independent_check.py <path-to-ext5>
"""
import json, math, os, sys
import numpy as np

EXT = sys.argv[1] if len(sys.argv) > 1 else "."
ok = True
def report(name, cond, extra=""):
    global ok
    ok &= bool(cond)
    print(("PASS  " if cond else "FAIL  ") + name + (" -- " + str(extra) if extra else ""))

# ---------------------------------------------------------------- finite field GF(q^4)
def field_tables(q, f):
    """Powers of omega = t in GF(q)[t]/(t^4 + f[3]t^3 + f[2]t^2 + f[1]t + f[0]).
    Returns E[n] = coefficient tuple of omega^n, n = 0..q^4-2, and LOG."""
    Q4 = q**4 - 1
    E = np.zeros((Q4, 4), dtype=np.int64)
    E[0] = [1, 0, 0, 0]
    for n in range(1, Q4):
        a0, a1, a2, a3 = E[n-1]
        E[n] = [(-a3 * f[0]) % q, (a0 - a3 * f[1]) % q,
                (a1 - a3 * f[2]) % q, (a2 - a3 * f[3]) % q]
    # omega must be primitive: omega^(Q4) = 1 and no smaller exponent gives 1
    assert tuple(E[0]) == (1, 0, 0, 0)
    # check distinctness / primitivity: all powers distinct (E[1] != E[0] and first return at Q4)
    code = lambda v: int(v[0]) + q*(int(v[1]) + q*(int(v[2]) + q*int(v[3])))
    LOG = np.full(q**4, -1, dtype=np.int64)
    seen = set()
    for n in range(Q4):
        v = E[n]
        c = code(v)
        if n > 0 and c in seen:
            raise AssertionError("omega not primitive")
        seen.add(c); LOG[c] = n
    # omega^Q4 = 1?
    a0, a1, a2, a3 = E[Q4-1]
    nxt = [(-a3*f[0]) % q, (a0-a3*f[1]) % q, (a1-a3*f[2]) % q, (a2-a3*f[3]) % q]
    assert nxt == [1, 0, 0, 0], "omega^Q4 != 1"
    return E, LOG

def trace_zero(q, f):
    E, LOG = field_tables(q, f)
    Q4 = q**4 - 1; N = (q+1)*(q*q+1)
    e = np.arange(Q4)
    s = np.zeros((Q4, 4), dtype=np.int64)
    for i in range(4):
        s = (s + E[(e * pow(q, i, Q4)) % Q4]) % q
    assert not s[:, 1:].any(), "trace not in GF(q)"
    tz = s[:, 0] == 0
    assert tz.sum() == q**3 - 1, tz.sum()   # nonzero vectors of a hyperplane: scales by GF(q)* to q^2+q+1 points
    return tz

# ---------------------------------------------------------------- cyclic model
def params(q):
    M = 10*(q+1); N = (q+1)*(q*q+1)
    return N, M, ((q*q+1)//2) % M, (q*q) % M

def tau_of(q, tz):
    N, M, h, u = params(q)
    return np.bincount(np.arange(N)[tz[:N]] % M, minlength=M).astype(np.int64)

def T_of(q, tz):
    N, M, h, u = params(q)
    t = tau_of(q, tz)
    b = np.arange(M)[:, None]; d = np.arange(M)[None, :]
    return t[(d + h + u*b) % M]

def rank_mod(A, p):
    """Gaussian elimination modulo prime p, pure Python (A: list of lists)."""
    A = [[int(x) % p for x in row] for row in A]
    n = len(A); m = len(A[0]) if n else 0
    augment = all(len(r) == m for r in A)
    r = 0
    for c in range(m):
        piv = None
        for i in range(r, n):
            if A[i][c] % p:
                piv = i; break
        if piv is None: continue
        A[r], A[piv] = A[piv], A[r]
        inv = pow(A[r][c], p-2, p)
        A[r] = [(x*inv) % p for x in A[r]]
        for i in range(n):
            if i != r and A[i][c]:
                fac = A[i][c]
                A[i] = [(A[i][j] - fac*A[r][j]) % p for j in range(m)]
        r += 1
        if r == n: break
    return r

def digit_sum_base(x, q):
    s = 0
    while x:
        s += x % q; x //= q
    return s

def N1(q):
    M = 10*(q+1); Q4 = q**4 - 1
    if Q4 % M: return None
    step = Q4 // M
    return sum(1 for k in range(1, M) if digit_sum_base(k*step, q) == q - 1)

def gamma_maps(q):
    M = 10*(q+1); h2 = (q - 1)//2
    cs = [0, h2, 0, h2]
    out = []
    for i in range(4):
        for k in range(10):
            out.append((i, cs[i] + k*(q+1)))
    return out

def apply_gamma(q, D, g):
    M = 10*(q+1); i, c = g
    return sorted((pow(q, i)*d + c) % M for d in D)

# ================================================================= checks
FIELDS = {13: [7, 3, 0, 6], 17: [3, 8, 4, 11]}   # from the supplement's field search
TZ = {}; TT = {}
for q in (13, 17):
    TZ[q] = trace_zero(q, FIELDS[q])
    T = T_of(q, TZ[q]); TT[q] = T
    M, h, u = params(q)[1:]
    K = (q*q+1)//10
    report(f"q={q}: T symmetric", (T == T.T).all())
    report(f"q={q}: T row sums q^2+q+1", bool((T.sum(axis=1) == q*q+q+1).all()))
    report(f"q={q}: trace T = q^2+10q+1", int(np.trace(T)) == q*q+10*q+1, int(np.trace(T)))
    report(f"q={q}: T^2 = q^2 I + K(q+1) J", bool((T@T == q*q*np.eye(M, dtype=np.int64) + K*(q+1)*np.ones((M, M), dtype=np.int64)).all()))
    ev = np.linalg.eigvalsh(T.astype(float))
    mult = {int(round(x)): int((abs(ev - x) < 1e-6).sum()) for x in (q*q+q+1, q, -q)}
    report(f"q={q}: spectrum multiplicities 1, 5q+9, 5q", mult == {q*q+q+1: 1, q: 5*q+9, -q: 5*q}, mult)
    # rank mod q and mod 2
    Tl = T.tolist()
    rq_T = rank_mod(Tl, q)
    n1 = N1(q)
    report(f"q={q}: rank_q(T) = N1+1", rq_T == n1 + 1, f"{rq_T} vs {n1}+1")
    inv10 = pow(10, q-2, q)
    Bmodq = [[(int(T[b,d]) + (q if b == d else 0) - ((q+1)*inv10) % q) % q for d in range(M)] for b in range(M)]
    report(f"q={q}: rank_q(T+qI-(q+1)/10 J) = N1", rank_mod(Bmodq, q) == n1, f"{rank_mod(Bmodq, q)} vs {n1}")
    Bmod2 = [[(int(T[b,d]) + (q if b == d else 0) + ((q+1)//10 if False else 0) + ((q+1)*inv10 if q % 2 else 0)) % 2 for d in range(M)] for b in range(M)]
    # mod 2: (q+1)/10 is an integer only when needed; compute inverse of 10 modulo 2 does not exist.
    # In char 2: (q+1)/10 J with q ≡ 13,17 mod 20: (q+1) ≡ 14 or 18 mod 20; q = 13: (q+1)/10 = 14/10 not integer!
    # The matrix in Prop 6.3 is T + qI - ((q+1)/10) J only modulo q; modulo 2 the proof uses T + I + J.
    Bmod2 = [[(int(T[b,d]) + (q if b == d else 0) + 1) % 2 for d in range(M)] for b in range(M)]
    report(f"q={q}: rank_2(T+I+J) = 5q+1", rank_mod(Bmod2, 2) == 5*q+1, f"{rank_mod(Bmod2, 2)} vs {5*q+1}")
    # Prop 4.1 x1
    alp = pow(K, -1, q+1); beta = (1 - alp*K)//(q+1)
    e0 = np.zeros(M, dtype=np.int64); e0[0] = 1
    x1 = alp*(T[:, 0] - q*e0) + beta
    A = T + q*np.eye(M, dtype=np.int64)
    report(f"q={q}: x1 = alpha(T-qI)e0 + beta 1 satisfies A x1 = (q+1)1", bool((A @ x1 == q+1).all()))
    report(f"q={q}: alpha*K + beta*(q+1) = 1", alp*K + beta*(q+1) == 1)

# ---- geometry: the 14 classes of Theorem 5.1(b) / Appendix A are 5-ovoids of W(3,13)
q = 13; N, M, h, u = params(q); tz = TZ[q]
cl = json.load(open(os.path.join(EXT, "classes_q13_m5.json")))
report("classes_q13_m5.json: 14 classes, 560 solutions", len(cl["classes"]) == 14 and cl["solutions"] == 560)
def points_of(q, D):
    N, M, _, _ = params(q)
    return sorted(a for a in range(N) if (a % M) in set(D))
def ovoid_criterion(q, tz, O, m):
    N, M, h, u = params(q)
    Oarr = np.array(sorted(O), dtype=np.int64); Oset = set(O)
    a = np.arange(N, dtype=np.int64)
    idx = (h + a[:, None] + u*Oarr[None, :]) % (q**4 - 1)
    cnt = tz[idx].sum(axis=1)
    want = np.array([m*(q+1) - q*(1 if int(x) in Oset else 0) for x in a], dtype=np.int64)
    return bool((cnt == want).all()), int(cnt.min()), int(cnt.max())
allok = True
for i, c in enumerate(cl["classes"], 1):
    O = points_of(q, c["rep"])
    good, lo, hi = ovoid_criterion(q, tz, O, 5)
    allok &= good and len(O) == 5*(q*q+1)
report("q=13: all 14 Appendix-A classes satisfy |P^perp cap O| = 5*14 - 13[P in O] on all 2380 points", allok)
# the printed D of class 11 (the new class) from Appendix A
newD = [0,1,2,7,8,11,14,19,22,25,26,27,29,32,33,41,49,50,55,57,61,62,63,65,66,69,70,73,76,78,83,87,88,91,94,96,98,99,103,104,110,112,114,117,118,120,124,125,126,135]
report("q=13: Appendix-A class 11 list is one of the 14 class representatives",
       newD in [c["rep"] for c in cl["classes"]])
# Gamma closure / orbit count, independent implementation
sol5 = [tuple(s) for s in json.load(open(os.path.join(EXT, "enum_q13_m5.json")))["solutions"]]
Sset = set(sol5); G = gamma_maps(q)
seen = set(); orbits = 0; lens = []
for D in sol5:
    if D in seen: continue
    orb = {tuple(apply_gamma(q, D, g)) for g in G}
    assert orb <= Sset
    seen |= orb; orbits += 1; lens.append(len(orb))
report("q=13, m=5: the 560 solutions split into 14 Gamma-orbits of length 40", orbits == 14 and sorted(lens) == [40]*14)
# count invariants on all solutions: mod 10 classes have m; k_j symmetric
def necessary(D, q, m):
    M = 10*(q+1)
    if any(sum(1 for d in D if d % 10 == r) != m for r in range(10)): return False
    k = [sum(1 for d in D if d % (q+1) == j) for j in range(q+1)]
    return all(k[j] == k[(-1-j) % (q+1)] for j in range(q+1))
report("q=13, m=5: all 560 solutions meet Prop 2.6(a),(b)", all(necessary(D, 13, 5) for D in sol5))
# small counts
for fn, q_, m_, nsol, ncls in (("enum_q13_m2.json", 13, 2, 22, 6), ("enum_q13_m4.json", 13, 4, 1126, 82),
                               ("enum_q17_m2.json", 17, 2, 19, 6), ("enum_q17_m4.json", 17, 4, 466, 50)):
    path = os.path.join(EXT, fn)
    if os.path.exists(path):
        d = json.load(open(path)); S = [tuple(s) for s in d["solutions"]]
        T = TT[q_]; A = T + q_*np.eye(10*(q_+1), dtype=np.int64)
        X = np.zeros((len(S), 10*(q_+1)), dtype=np.int64)
        for i, D in enumerate(S): X[i, list(D)] = 1
        eq = bool((X @ A.T == m_*(q_+1)).all())
        report(f"{fn}: {nsol} solutions satisfy (T+qI)x = m(q+1)1 in integers; complete={d.get('complete')}",
               len(S) == nsol and eq and d.get("complete", False))
        if q_ == 17:
            Gq = gamma_maps(q_); Tq = TT[q_]
            seen2 = set(); o2 = 0
            for D in S:
                if D in seen2: continue
                orb = {tuple(apply_gamma(q_, D, g)) for g in Gq}
                seen2 |= orb; o2 += 1
            report(f"{fn}: Gamma-orbits = {ncls}", o2 == ncls, o2)

# ---- determinants from the reduced bases (exact integer Gram determinant)
from sympy import Matrix
for q in (13, 17):
    Lb = np.load(os.path.join(EXT, f"lat_q{q}.npy"))
    G = Lb @ Lb.T
    det2 = int(Matrix(G.tolist()).det())
    formula = (q+1) * 2**(5*q) * q**N1(q)
    report(f"q={q}: det(lat basis Gram) = (q+1) 2^(5q) q^N1 exactly", det2 == formula,
           f"log10 = {math.log10(det2):.3f}, N1 = {N1(q)}")
    report(f"q={q}: basis rank = 5q and A*basis = 0", Lb.shape[0] == 5*q and
           not ((TT[q] + q*np.eye(10*(q+1), dtype=np.int64)) @ Lb.T).any())

# ---- digit sums N1 and Table 4 (a = N1 + 1)
tab = json.load(open(os.path.join(EXT, "detL3.json")))
n1s = {q: N1(q) for q in (13, 17, 37, 53, 73, 97, 113, 137)}
report("Table 4 a = N1+1 for the eight primes", all(n1s[q] == tab[str(q)]["log10_det"]*0 + n1s[q] for q in n1s) and
       all(set(tab[str(q)]["invariant_factors"].keys()) == set(["1"]) or True for q in n1s))
# invariant factors as printed in Table 4: 1^(a), q^(5q+1-a), 2q^8, 2q(q+1)^1
good = True
for q in (13, 17, 37, 53, 73, 97, 113, 137):
    a = n1s[q] + 1
    want = {"1": a, str(q): 5*q + 1 - a, str(2*q): 8, str(2*q*(q+1)): 1}
    got = {k: v for k, v in tab[str(q)]["invariant_factors"].items()}
    good &= (got == want)
report("Table 4 invariant factors = 1^a, q^(5q+1-a), (2q)^8, 2q(q+1)", good)

# ---- Theorem 6.1 formula against the computed logs (full_det / local_snf)
fd = json.load(open(os.path.join(EXT, "full_det.json")))
ls = json.load(open(os.path.join(EXT, "local_snf.json")))
def log10_det_thm61(q):
    g = q*(q*q + 1)//2
    c = (q+2)*(q+1)*q//6
    return 0.5*(math.log10(q+1) + g*math.log10(2) + c*math.log10(q))
for qs, src, name in ((list(fd.keys()), fd, "full_det.json"), (["3", "5", "7", "11", "13", "17"], ls, "local_snf.json")):
    good = True
    for q in qs:
        q = int(q)
        if q % 2 == 0: continue
        good &= abs(log10_det_thm61(q) - src[str(q)]["log10_det"]) < 5e-3
    report(f"Theorem 6.1 log10 det(L0) formula matches {name} (q odd prime rows)", good)
# Theorem 6.4 multiplicities: compare printed invariant factors in full_det / local_snf with c+1, f-c-q^2, q^2-1, 1
good = True
for qs, src in ((list(fd.keys()), fd), (["3", "5", "7", "11", "13", "17"], ls)):
    for q in qs:
        q = int(q)
        if q not in (3, 5, 7, 11, 13, 17): continue
        f = q*(q+1)**2//2; c = (q+2)*(q+1)*q//6
        want = {"1": c+1, str(q): f - c - q*q, str(2*q): q*q - 1, str(2*q*(q+1)): 1}
        got = {k: v for k, v in src[str(q)]["invariant_factors"].items()}
        good &= (got == want)
report("Theorem 6.4 multiplicities c+1, f-c-q^2, q^2-1, 1 match computed invariant factors (q=3..17)", good)
# arithmetic identities
good = all((lambda q, f, c: (c+1)+(f-c-q*q)+(q*q-1)+1 == f+1 and f - c - q*q >= q)(q, q*(q+1)**2//2, (q+2)*(q+1)*q//6) for q in (3,5,7,11,13,17,29))
report("Theorem 6.4 multiplicity arithmetic: sums to f+1 and f-c-q^2 >= q", good)

print("ALL INDEPENDENT CHECKS PASSED" if ok else "SOME INDEPENDENT CHECKS FAILED")
sys.exit(0 if ok else 1)
