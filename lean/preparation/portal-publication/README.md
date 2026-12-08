# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kaygorodov–Martín González–Viruel Conjecture 3 on the maximum automorphism group order of perfect evolution algebras

## Original statement

    For each positive integer $n$, consider the perfect $n$-dimensional evolution algebras over $\mathbb C$. An evolution algebra has a complex bilinear multiplication and a natural basis $(e_i)$ satisfying $e_i e_j=0$ for $i\ne j$. This condition implies commutativity. The multiplication may be nonassociative and may lack a unit. The algebra is perfect if $A^2=\operatorname{span}_{\mathbb C}\{xy:x,y\in A\}=A$. Its full automorphism group consists of the invertible complex linear maps $f$ with $f(xy)=f(x)f(y)$ for all $x,y$.
    
    For a partition of $n$, let $m_\ell$ be the multiplicity of the part $\ell\ge1$. Define
    $$
    F(n)=\max_{\substack{m_\ell\in\mathbb Z_{\ge0}\\\sum_{\ell\ge1}\ell m_\ell=n}}
    \prod_{\ell\ge1}\left(\ell(2^\ell-1)\right)^{m_\ell}m_\ell!.
    $$
    Every absent part contributes $1$, and the factor for $\ell=1$ is $m_1!$.
    
    Show that the full automorphism group of every such algebra is finite and has order at most $F(n)$, and that some such algebra in each dimension has full automorphism group of order exactly $F(n)$. The conjecture also gives
    $$
    (F(1),F(2),F(3),F(4),F(5),F(6))=(1,6,21,72,155,1296),
    \qquad F(n)=n!\quad(n\ge7).
    $$

## Source or original work

    Ivan Kaygorodov, Cándido Martín González, Antonio Viruel, Evolution algebras: a survey of results and a list of open problems, arXiv:2610.22248v1 (2026). §2.3, Conjecture 3 (Largest automorphism groups of perfect algebras), pp. 27–28.

## Definitions and assumptions

    The base field is $\mathbb C$, and $n\ge1$. The natural basis is a basis of the entire vector space, and perfection uses the span of all pair products.
