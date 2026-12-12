# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bui’s Question Two on exact growth rate comparison for rational bilinear systems

## Original statement

    Bui asks whether it is decidable that the growth rate $\lambda$ differs from a given threshold $\lambda_0$, which may equal $\lambda$. For the exact rational input interpretation studied here, does a single total algorithm, given the system and a rational threshold $\lambda_0$, decide whether $\lambda\ne\lambda_0$?

## Source or original work

    Vuong Bui, Growth of bilinear maps II: Bounds and orders, arXiv preprint 2110.15060, version four, May 2024. Question Two appears on page four. Section Two defines the system on pages four and five. Corollary Two on page ten establishes the ordinary limit.

## Definitions and assumptions

    Let $d\ge 1$. The coefficient tensor $c^{(k)}_{ij}$ has nonnegative rational entries and the seed $s\in\mathbb{Q}^d$ has every coordinate strictly positive. Evaluate the product $(x\ast y)_k=\sum_{i,j=1}^{d}c^{(k)}_{ij}x_i y_j$ over the reals. Place $s$ at every leaf of a full ordered binary tree and apply the product at each internal node with the left child as the first argument. Let $g(n)$ be the largest coordinate among the root values of all such trees with $n$ leaves. The growth rate is the real limit $\lambda=\lim_{n\to\infty}g(n)^{1/n}$.
    
    The paper leaves the effective representation open. Here the dimension, the list of coefficients, the list of seed coordinates and the threshold are finite input data. Coefficients and seed coordinates are given by pairs of natural numbers encoding $a/(b+1)$ and $(a+1)/(b+1)$, respectively. A triple of natural numbers encodes the threshold as $(p-m)/(b+1)$.
