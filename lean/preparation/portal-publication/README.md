# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Decidability of conjugacy in quotients by coset-generator relators

## Original statement

    For every choice of the data below and every set of relators $R\subseteq F(X)$, does the conjugacy problem in $M_R$ admit a decision algorithm? For the fixed quotient, the algorithm must halt on every pair of words in a finite generating alphabet and answer whether their images in $M_R$ are conjugate.

## Source or original work

    Fırat Ateş, Relations among coset generators in Zappa–Szép products, 2026. Section Seven, the final question of Problem Seven dot Four, page thirty-three.

## Definitions and assumptions

    Let $G$ be a finitely generated free group, and let $\rho\colon H\to K$ be an isomorphism between subgroups of $G$ of the same finite index $[G:H]=[G:K]=m>1$. Choose a bijection $\kappa\colon G\to G$ with $\kappa(1)=1$ and $\kappa(hg)=\rho(h)\kappa(g)$ for all $h\in H$ and $g\in G$.
    
    Let $X=\{x_{Ha}\mid Ha\in H\backslash G\}$ have one generator per right coset, and let $F(X)$ be the free group on $X$. The admissible output maps are $\theta_{x_{Ha}}(g)=\kappa(a)^{-1}\kappa(ag)$. Define $M$ by adjoining $X$ to $G$ with the relations
    $$x_{Ha}g=\theta_{x_{Ha}}(g)x_{Hag}\qquad(a,g\in G).$$
    For $R\subseteq F(X)$, let $M_R=M/\langle\!\langle R\rangle\!\rangle_M$, where the normal closure is taken in $M$.
