# Real roots of perturbations of type-D Eulerian polynomials

[Prior work and scope of the claims](PRIOR_WORK.md) · Literature update, 27 December 2026

[Read the paper](TypeD.pdf) · [LaTeX source](TypeD.tex) · [Lean certificate](Certificate.lean)

Research draft for independent review, 27 December 2026. The paper studies when a pair of real roots leaves the real axis as a coefficient varies.

Let $A_n$ and $B_n$ be the ordinary and type-B descent polynomials (constant term one), $m=\lfloor n/2\rfloor$, $S_n=(1-t)^{2m}(1+t)^{n-2m}$ and $C_n=n2^{n-1}tA_{n-1}$. Write $P=B_n/S_n$ and $Q=C_n/S_n$ in the variable $u=((1+t)/(1-t))^2$.

For $n\ge3$, $|b|\le1$, and real $\lambda$, the nonzero polynomial

$$F=B_n-\lambda C_n+bS_n$$

has only real roots exactly when $\lambda\le(P(0)+b)/Q(0)$ or $\lambda\ge2$. In the intervening open interval there is exactly one simple conjugate pair on the unit circle. The zero polynomial occurs at $(n,b,\lambda)=(3,-1,2)$.

Section 7 gives the maximal interval $[-1,c_n]$ of additive parameters for this criterion when $n\ge4$. Its right endpoint is asymptotic to $2(3/2)^n$. Outside the interval, some real $\lambda$ produces at least four distinct nonreal roots off the circle.

## Relation to prior work

The type-D case of [Dey and Sivasubramanian, Conjecture 48](https://arxiv.org/abs/1812.01927) occurs at $\lambda=1$, $b=\pm1$. [Bhattacharjee, Theorem F](https://www.preprints.org/manuscript/202611.3101) already reports a proof of this special case. See also [Ma](https://arxiv.org/abs/2608.02357) for half-interlacing in the unperturbed case. The focus here is the two-parameter criterion, its maximal interval and endpoint asymptotics. Priority has not been established.

## Reproduce the finite verification

Use Python 3.10 or later and Lean with the pinned toolchain. The project imports only Std.

```sh
python verify.py
```

The script builds the project, checks the axiom reports for the 16 declarations and runs [check.py](check.py). Python regenerates all 72 pairs of rational test points and compares them with the Lean lists and [certificates.txt](certificates.txt). The argument of each test is $-100/q$ for a listed denominator $q$.

Lean uses kernel reduction to verify integer sign inequalities, ordering and pair counts for $4\le n\le19$. The recurrence interpretation, analytic estimates, interlacing argument and conclusions for the full family are written proofs. The project does not formalize those steps.

OpenAI ChatGPT/Codex assisted in the mathematics, writing and code. This draft has not been peer reviewed.
