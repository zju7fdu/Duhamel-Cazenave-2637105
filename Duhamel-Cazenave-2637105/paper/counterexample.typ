#set document(title: "A diameter-two counterexample to Duhamel–Cazenave entry 2637105", keywords: ("spectral graph theory", "interlacing", "windmill graph"))
#set page(paper: "a4", margin: (x: 26mm, top: 24mm, bottom: 22mm), numbering: "1",
  header: context if counter(page).get().first() > 1 [
    #set text(size: 8pt)
    Duhamel–Cazenave entry 2637105 #h(1fr) Spectral graph theory
    #v(1pt)#line(length: 100%, stroke: 0.35pt)
  ])
#set text(font: "New Computer Modern", size: 11.3pt, lang: "en")
#set par(justify: true, leading: .6em)
#set heading(numbering: "1.")
#set math.equation(numbering: none)
#show heading.where(level: 1): set text(size: 14pt)
#let theorem(name, body) = block(above: 9pt, below: 7pt)[#strong(name) #emph(body)]

#align(center)[
  #text(19pt, weight: "bold")[A diameter-two counterexample to\ Duhamel–Cazenave entry 2637105]
  #v(4pt)
  Research note · 2 December 2026
]
#v(6pt)
#block(inset: (x: 7mm))[
  *Abstract.* We disprove the proposed upper bound on the second adjacency eigenvalue by the second Laplacian eigenvalue times the logarithm of the diameter. Two copies of the complete graph on seven vertices sharing one vertex give the respective eigenvalues 5 and 7 at diameter 2. We determine exactly which members of the two-clique family violate the bound, derive both characteristic polynomials and supply reproducible finite certificates.
]

= Statement and construction
Let $G$ be a finite, simple, connected, undirected graph of order at least two. Write $A$ for its adjacency matrix, $D$ for its diagonal degree matrix, and $L=D-A$ for its ordinary Laplacian. Order the eigenvalues of both real symmetric matrices from largest to smallest, counting multiplicities. The symbols $lambda_2$ and $mu_2$ refer to the second entries of the spectra of $A$ and $L$, respectively.

The Duhamel–Cazenave corpus [1, 2] records the proposal
$ lambda_2(G) <= mu_2(G) ln(op("diam")(G)). $
The logarithm is natural. The index accompanying [2, §8] records this formula under ID 2637105 with status _ouverte_.

#theorem[Theorem 1.][Let $G_m$ consist of two copies of $K_m$ with precisely one vertex identified. For $m >= 3$, its diameter is 2 and its two eigenvalues satisfy $lambda_2=m-2$ and $mu_2=m$. The proposed bound fails on $G_m$ exactly when $m >= 7$.]

#figure(image("../figures/counterexample.svg", width: 74%), caption: [
  The witness $G_7$. Each colour spans a $K_7$ including vertex 0. The only vertex common to the two cliques is 0.
])

#pagebreak()
= Proof of Theorem 1
The graph has $2m-1$ vertices and $m(m-1)$ edges. Every pair of vertices in a common clique is adjacent. Two vertices on opposite sides, distinct from the shared vertex, have distance exactly two. This proves the diameter claim.

Put $r=m-1$ and let $J_r$ denote the all-ones matrix of order $r$. Delete the row and column of the shared vertex. The resulting adjacency principal submatrix has two identical diagonal blocks $J_r-I_r$. Each block has largest eigenvalue $r-1$, with the all-ones eigenvector, and eigenvalue $-1$ on the zero-sum subspace. Hence the two largest eigenvalues of the principal submatrix both equal $r-1$.

For any real symmetric matrix $M$ and a principal submatrix $B$ obtained by deleting one row and its column, Cauchy interlacing [3, §4.3] gives
$ lambda_1(B) >= lambda_2(M) >= lambda_2(B). $
Applying this to $A$ yields $lambda_2(G_m)=r-1=m-2$.

For $L$, the degrees in the principal submatrix retain their original values. Every peripheral vertex has degree $r$, so each of the two blocks equals
$ r I_r -(J_r-I_r) = (r+1)I_r-J_r. $
The all-ones vector has eigenvalue 1, and every zero-sum vector has eigenvalue $r+1$. Each block contains such a vector since $r>=2$. The principal submatrix therefore has its two largest eigenvalues equal to $r+1$. Interlacing gives $mu_2(G_m)=r+1=m$.

*Threshold.* The conjecture on this family reduces to $1-2/m <= ln 2$. Its left side strictly increases with $m$. For an exact upper estimate, positivity of the exponential series gives
$ exp(7/10) > 1 + 7/10 + (7/10)^2/2 + (7/10)^3/6
  = 12013/6000 > 2. $
Thus $ln 2 < 7/10 < 5/7$. Conversely, strict convexity of $1/x$ puts its graph above its tangent at $x=3/2$, except at the point of contact. Integrating on $[1,2]$ yields $ln 2>2/3$. At $m=6$ the ratio is $2/3$, and at $m=7$ it is $5/7$. Monotonicity proves the threshold. #h(1fr)$square$

#theorem[Corollary 2.][For every real $c<1$ there is a graph of diameter two with $lambda_2>c mu_2$.]
Indeed, take any integer $m>max(2,2/(1-c))$. Its diameter is fixed while $(m-2)/m$ tends to one. In particular, at $m=7$ the strict contradiction is $7 ln 2 < 49/10 < 5$. The threshold above concerns this family of graphs only.

#pagebreak()
= Full spectra and independent verification
Separate the peripheral vertices into a left and a right set of size $r=m-1$. On vectors supported on either side and summing to zero, $A$ acts by $-1$ and $L$ acts by $r+1$. The two subspaces account for $2(r-1)$ dimensions. On the difference of the side indicators, $A$ acts by $r-1$ and $L$ by 1. On the remaining two dimensions take the ordered basis $(u,v)$, where $u$ indicates all peripheral vertices and $v$ indicates the shared vertex. Direct multiplication gives
$ A|_(u,v) = mat(r-1, 1; 2r, 0), quad L|_(u,v) = mat(1, -1; -2r, 2r). $
These subspaces span all $2r+1$ dimensions. Taking the determinants of the resulting blocks gives
$ chi_A(t) = (t+1)^(2r-2) (t-(r-1))(t^2-(r-1)t-2r), $
$ chi_L(t) = (t-(r+1))^(2r-2) (t-1)t(t-(2r+1)). $
For $r=6$ the extra adjacency roots are $(5 plus.minus sqrt(73))/2$, on opposite sides of 5. The Laplacian eigenvalues are $13,7,1,0$, with multiplicities $1,10,1,1$. Thus the full spectra independently give the ordered eigenvalues used in Theorem 1.

*Reproducibility.* The SymPy verifier builds both integer matrices from the labelled edges, checks the diameter, computes the characteristic polynomials and isolates the two quadratic roots using exact arithmetic. The Lean certificate checks all entries of $A S = S B_A$, $L S = S B_L$ and $T S = 12 I$ for $G_7$, where $B_A,B_L$ are the block forms above. The last identity makes $S$ invertible over the reals. Lean also checks the finite adjacency and degree assertions and the integer inequalities used in the exponential estimate. Interlacing, the real logarithm argument and the infinite-family result are established by the mathematical proof in this note.

#heading(numbering: none)[References]
#set text(size: 9.8pt)
#block[[1] É. Duhamel and T. Cazenave. _Spectral Graph Theory Conjecture Generation._ AAAI 2026 Workshop AI for Research. #link("https://www.lamsade.dauphine.fr/~cazenave/papers/SpectralGraphTheoryConjectureGeneration.pdf")[Author-hosted paper].]
#block[[2] T. Cazenave. _Lemmas and Conjectures in Spectral Graph Theory._ #link("https://arxiv.org/abs/2611.03879")[arXiv:2611.03879], 2026, §8. #link("https://www.lamsade.dauphine.fr/~cazenave/papers/preuves_spectrales.zip")[Companion archive], file `index_conjectures.csv`, ID 2637105.]
#block[[3] D. A. Spielman. _Spectral and Algebraic Graph Theory._ §4.3, Eigenvalue Interlacing. #link("https://cs-www.cs.yale.edu/homes/spielman/sagt/sagt.pdf")[Author's online text].]
