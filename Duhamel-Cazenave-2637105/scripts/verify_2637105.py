"""Exact check for Duhamel–Cazenave corpus entry 2637105. Requires SymPy.

Run: python verify_2637105.py
Source: https://arxiv.org/abs/2611.03879, archive in section 8.
The proposed inequality is lambda_2(A) <= log(diameter) * mu_2(D-A).
Both eigenvalues are the second largest, counted with multiplicity.
"""

from itertools import combinations
from math import factorial

from sympy import Matrix, Poly, Rational, diag, factor, symbols


def main():
    # The cliques meet at vertex 0. Every other vertex is in just one clique.
    order = 13
    edges = set(combinations(range(7), 2)) | set(combinations((0, *range(7, 13)), 2))
    adjacency = Matrix.zeros(order)
    for u, v in edges:
        adjacency[u, v] = adjacency[v, u] = 1

    # A nonedge needs two steps. Every nonadjacent pair has a two-step walk.
    pairs = list(combinations(range(order), 2))
    nonedges = [(i, j) for i, j in pairs if adjacency[i, j] == 0]
    two_step_walks = adjacency**2
    assert len(edges) == 42 and nonedges
    assert all(two_step_walks[i, j] > 0 for i, j in nonedges)

    laplacian = diag(*(sum(adjacency.row(i)) for i in range(order))) - adjacency
    t = symbols("t")
    adj_poly = adjacency.charpoly(t).as_expr()
    lap_poly = laplacian.charpoly(t).as_expr()
    assert Poly(adj_poly, t) == Poly((t - 5) * (t + 1)**10 * (t**2 - 5*t - 12), t)
    assert Poly(lap_poly, t) == Poly(t * (t - 13) * (t - 7)**10 * (t - 1), t)

    # Sturm root counts also check the ordering without using decimal eigenvalues.
    # The adjacency quadratic has one root on each side of 5.
    q = Poly(t**2 - 5*t - 12, t)
    assert q.count_roots(-3, -1) == 1 and q.count_roots(6, 8) == 1
    lambda_2, mu_2 = 5, 7

    # All omitted terms of exp(7/10) are positive.
    upper_log2 = Rational(7, 10)
    partial_exp = sum(upper_log2**j / factorial(j) for j in range(4))
    assert partial_exp == Rational(12013, 6000) and partial_exp > 2
    assert mu_2 * upper_log2 < lambda_2

    print(f"vertices={order}, edges={len(edges)}, diameter=2")
    print("Adjacency characteristic polynomial:", factor(adj_poly))
    print("Laplacian characteristic polynomial:", factor(lap_poly))
    print("Second-largest eigenvalues: adjacency 5, Laplacian 7")
    print("Strict contradiction: 7*log(2) < 49/10 < 5.")


if __name__ == "__main__":
    main()
