# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Ambrož–Kadlec–Masáková–Pelantová conjecture on the palindromic length of Fibonacci factors

## Original statement

    Let $f=abaababaabaab\cdots$ be the infinite Fibonacci word, the fixed point beginning with $a$ of the substitution $a\mapsto ab$, $b\mapsto a$. For a finite word $w$, let $|w|_{\mathrm{pal}}$ be the least number of nonempty palindromes whose concatenation is $w$. For each length $n$, set
    
    $$\mathrm{PL}_f(n)=\max\{|w|_{\mathrm{pal}}:w\text{ is a factor of length }n\text{ in }f\}.$$
    
    Prove or disprove the conjecture
    
    $$\limsup_{n\to\infty}\frac{\mathrm{PL}_f(n)}{\ln n}=\frac{2}{3\ln\tau},\qquad \tau=\frac{1+\sqrt5}{2}.$$

## Source or original work

    Petr Ambrož, Ondřej Kadlec, Zuzana Masáková, and Edita Pelantová. Palindromic length of words and morphisms in class P. arXiv:1812.00711v2 (4 December 2018). Theoretical Computer Science 780 (2019), 74–83. DOI 10.1016/j.tcs.2019.02.024. arXiv:1812.00711v2, §4, Fibonacci-word paragraph, printed p. 10, “This makes us conjecture that” and the ensuing displayed equality. See also §7(iii), p. 15. The exact-length maximum is defined in §1, p. 2.

## Definitions and assumptions

    Factors are contiguous blocks of exactly $n$ letters starting at any position of $f$. A palindrome reads the same in either direction. The empty word has palindromic length $0$. The limsup is along integers $n\ge 2$ and $\ln$ is the natural logarithm.
