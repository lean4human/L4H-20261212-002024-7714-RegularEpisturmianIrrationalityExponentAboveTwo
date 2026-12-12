# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does every regular episturmian digit word give an irrationality exponent greater than two?

## Original statement

    For an integer base $b\ge 2$ and a one-sided infinite digit word $t=t_1t_2\cdots$ with $t_k\in\{0,1,\ldots,b-1\}$, define
    $$\xi_{t,b}=\sum_{k\ge 1}\frac{t_k}{b^k}.$$
    
    For a finite word $w$, let $w^{(+)}$ be the shortest palindrome with prefix $w$. Given an infinite directive word $\Delta=y_1y_2\cdots$ on the digit alphabet, set $u_1=\varepsilon$ and $u_{k+1}=(u_k y_k)^{(+)}$. The limit of the words $u_k$ is the standard episturmian word $c_\Delta$. The word $t$ is episturmian with directive word $\Delta$ if $t$ and $c_\Delta$ have the same set of finite contiguous factors.
    
    Write $\Delta=x_1^{a_1}x_2^{a_2}\cdots$ in maximal constant runs, with $a_k\ge 1$. The word $t$ is regular if its directive word has such a decomposition and
    $$x_1x_2\cdots=(x_1\cdots x_d)^\omega$$
    for some $d\ge 2$ with $x_1,\ldots,x_d$ pairwise distinct. Here the superscript $\omega$ denotes infinite repetition.
    
    The irrationality exponent $\mu(\xi)$ is the supremum, allowing $+\infty$, of the real $\rho$ for which
    $$\left|\xi-\frac pq\right|<\frac{1}{q^\rho}$$
    has infinitely many distinct rational solutions $p/q$, taken in lowest terms with $q>0$.
    
    Is it true that for every integer base $b\ge 2$ and every regular episturmian word $t$ over its digit alphabet,
    $$\mu(\xi_{t,b})>2\,?$$

## Source or original work

    Jarkko Peltomäki, “Initial nonrepetitive complexity of regular episturmian words and their Diophantine exponents,” European Journal of Combinatorics 118 (2024), article 103942. DOI 10.1016/j.ejc.2024.103942. Third arXiv version, dated 28 February 2024. Section Eight, Question Eight dot Seven, first question, printed page forty-six.

## Definitions and assumptions

    The base is an integer $b\ge 2$. The directive run letters repeat a cycle of $d\ge 2$ distinct digits. The run lengths are arbitrary positive integers. The word may be any word with the indicated factor language.
