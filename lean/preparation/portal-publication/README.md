# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The Erdős–Prachar question on positive lower density of increases in the prime-to-index ratio

## Original statement

    Let $A=\{n\ge 1:u_n<u_{n+1}\}$. Does $A$ have positive lower asymptotic density? Equivalently, do there exist a real constant $c>0$ and a positive integer $N_0$ such that every integer $N\ge N_0$ satisfies
    
    $$\#\bigl(A\cap\{1,\ldots,N\}\bigr)\ge cN\,?$$

## Source or original work

    Erdős and Prachar pose the positive lower density question on page 256 of their 1962 joint paper. Erdős restates it on page 204 of Some Recent Advances and Current Problems in Number Theory. It is indexed as Erdős Problem 968.

## Definitions and assumptions

    The indices in the paper start at $1$. For each integer $n\ge 1$, $p_n$ is the $n$th prime in increasing order, and $u_n=p_n/n$ is a real number.

## Source attribution

Authors: Paul Erdős, Karl Prachar

Location: ErPr61, p. 256, question on the lower density of strict increases. Er65b, p. 204, sentence following the assertion about strict decreases.

OpenAI proved the exact positive lower density claim in Corollary 1.2 of the September 25, 2026 preprint. The associated fixed Lean source proves it as positive_lower_density_prime_ratio_increases.

Previous manuscript commit: `36f66954db58dd90f46cc7dffba017a5faeb2c70`

## 中文题名

Erdős–Prachar 关于素数与序号之比上升的正下密度问题

## 中文题面

设 $A=\{n\ge 1:u_n<u_{n+1}\}$。集合 $A$ 的渐近下密度是否为正？等价地，是否存在实数 $c>0$ 和正整数 $N_0$，使每个整数 $N\ge N_0$ 都满足

$$\#\bigl(A\cap\{1,\ldots,N\}\bigr)\ge cN\,?$$

## 中文假设

原文从 $1$ 开始编号。对每个整数 $n\ge 1$，$p_n$ 是按从小到大排列的第 $n$ 个素数，$u_n=p_n/n$ 是实数。

## 中文来源说明

Erdős 与 Prachar 在 1962 年合著论文第 256 页提出正下密度问题。Erdős 在《数论的若干近期进展与当前问题》第 204 页重述。索引登记为 Erdős 第 968 题。

## Mathematical value

The explicit count captures a uniform positive proportion in every sufficiently long initial segment of the prime sequence and makes the published answer directly comparable to the formal target.

## 中文价值说明

逐段计数刻画从首个素数起的每个充分长初段都有统一的正比例，可直接把公开论文的解答与冻结目标逐项对照。
