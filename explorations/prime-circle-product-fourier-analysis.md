# Fourier structure and full-period weight statistics

Put \(a_p(r)=1-\cos(2\pi r/p)\), \(A=\prod_{p\in S}a_p\), and \(Q=\prod_{p\in S}p\). The normalization \(2^{-|S|}\) makes each local constant Fourier coefficient 1. For odd \(p\), the local coefficients are 1 at 0 and \(-1/2\) at each of \(1,-1\). At 2 the two modes coincide and have combined coefficient \(-1\). For chosen local indices the global frequency is \(\alpha=\sum_p\epsilon_p/p\bmod1\). Equality of two frequencies, multiplied by \(Q\) and reduced mod \(p\), forces equality of the local indices mod \(p\). Hence these are all collisions, and the global support has \(3^{|S|}\) modes if 2 is absent and \(2\cdot3^{|S|-1}\) otherwise. The coefficient is the product of the local coefficients, and the sum of absolute coefficients is \(2^{|S|}\).

CRT identifies the uniform law mod \(Q\) with independent uniform residues mod \(p\). Conditioning on positive support instead gives independent uniform **nonzero** residues. Neither law is the distribution in an arbitrary shorter integer interval. In particular, full-period mean \(E[A]=1\), and
\[
 E[A^2]=2^{\mathbf1_{2\in S}}(3/2)^{|S|-\mathbf1_{2\in S}},\qquad
 \operatorname{Var}(A)=E[A^2]-1 .
\]
For any integer \(r\ge1\),
\[
 E[A^r]=\prod_{p\in S}2^{-r}
        \sum_{\substack{0\le j\le2r\\j\equiv r\bmod p}}
               (-1)^{j-r}\binom{2r}{j}.
\]
Indeed \((1-\cos\theta)^r=2^{-r}(1-z)^r(1-z^{-1})^r\) for \(z=e^{i\theta}\); the binomial expansion retains precisely the multiples of \(p\) in the local average. The exact distribution is the product of these independent local variables. Among nonzero residues reflection pairs \(r\) and \(p-r\), with 2 contributing a deterministic factor 2 on support.

The probability of positive support is \(\delta_N=\prod_{p\le N}(1-1/p)=\varphi(Q)/Q\), precisely the wheel density. Thus \(E[A\mid A>0]=1/\delta_N\). Mertens' product theorem gives \(\delta_N\sim e^{-\gamma}/\log N\) as \(N\to\infty\). The full-period average of the indicator and the average of the positive weight have distinct normalizations. Neither is a prime density in short intervals.

## Concentration bound on the support

Let \(k=|S|\) and take \(S\) to be the initial segment through \(N\). A quantitative property of the weights can be proved with the half moment. For a uniform nonzero local residue,
\[
 E[\sqrt{a_p}\mid a_p>0]=\frac{\sqrt2}{p-1}\sum_{r=1}^{p-1}\sin(\pi r/p)
 =\frac{\sqrt2}{p-1}\cot(\pi/(2p))\ \longrightarrow\ \frac{2\sqrt2}{\pi}<1 .
\]
The trigonometric sum is the imaginary part of a finite geometric series. Choose \(2\sqrt2/\pi<\rho<1\). For all sufficiently large primes each expectation is at most \(\rho\). The finite initial factors are absorbed in a constant \(D_\rho\). Independence and Markov's inequality yield, for \(0<c<-2\log\rho\),
\[
 \Pr(A_N\ge e^{-ck}\mid A_N>0)\ \le\ D_\rho(\rho e^{c/2})^k .
\]
This is an exponential **full-period weight** estimate, including after conditioning on the wheel survivors. It is compatible with the increasing conditional arithmetic mean because large weights on a small part of the support dominate the mean. The conditional geometric mean is also exact:
\[
 \exp E[\log A_N\mid A_N>0]=2^{-k}\prod_{p\le N}p^{2/(p-1)}.
\]
This follows by evaluating \(\prod_{r=1}^{p-1}(1-e(r/p))=p\) and taking squared moduli. In particular mean, typical size and nonzero support differ substantially. These elementary estimates make no assertion about short-interval concentration or concentration at prime arguments. [Shifted second moment](prime-circle-twin-prime-correlation.md) · [Limits on interval use](prime-circle-product-sieve-barriers.md)
