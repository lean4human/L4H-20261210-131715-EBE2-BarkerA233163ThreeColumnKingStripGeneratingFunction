# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Barker’s generating-function conjecture for Hardin’s three-column king strip (OEIS A233163)

## Original statement

    For each integer $n\ge 1$, let $a(n)$ count the $n\times 3$ arrays with entries in $\{0,1,\ldots,7\}$ satisfying the adjacency and order conditions below. Prove or disprove the following identity in the formal power series ring $\mathbb{Q}[[x]]$.
    
    $$\sum_{n\ge 1}a(n)x^n=\frac{x(3-64x+288x^2)}{(1-8x)(1-16x)}.$$

## Source or original work

    R. H. Hardin, The On-Line Encyclopedia of Integer Sequences, A233163 (5 December 2013), with generating-function conjecture by Colin Barker (9 October 2018). A233163, rev. 8, FORMULA, first line (“G.f.”) of Colin Barker’s 9 October 2018 conjecture block. The entry description and OFFSET specify the array count and positive starting index.

## Definitions and assumptions

    The top-left entry is $0$. Two cells sharing an edge or a corner must have different entries whose sum is different from $7$. Read the array left to right across each row, starting at the top row. Each occurrence of $2,3,4,5,6$ must have an earlier $1$, each occurrence of $3,4,5$ an earlier $2$, and each occurrence of $4$ an earlier $3$. Colors may be absent. Count arrays satisfying these rules individually. The series has zero coefficient in degree $0$.
