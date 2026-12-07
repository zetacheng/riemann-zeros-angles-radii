# Round 143 · Absolute finite-matrix costs

Let \(T\) be any finite matrix of actual local observation columns for the selected family. For a finite matrix over a valuation domain, diagonalize by selecting a nonzero entry of least valuation, permuting it to a pivot, and clearing its row and column using divisibility of all entries by that pivot. Subsequent entries still lie in the pivot ideal, so repeat with nondecreasing pivot slopes. This proves the finite diagonalization used here. It requires no discreteness, Noetherianity or finite generation of the full observation module. Zero diagonal slots have slope \(+\infty\). The finite slopes can be read intrinsically from the filtered slice dimensions of the column image, because integral invertible row and column operations preserve that image up to an integral coordinate change. Equivalently the minimum valuations of the ideals of \(j\)-minors are the sums of the first \(j\) slopes with the usual infinite convention.

Let \(s_i(T)\) be the sorted absolute slopes, \(r_T(t)=\#\{i:s_i(T)<t\}\), and
\[
C_T(h)=\sum_i(h-s_i(T))_+=\int_0^h r_T(t)\,dt,\qquad h\ge0 .
\]
The equality follows by integrating each indicator of \(s_i(T)<t\). Endpoints do not change the integral. This is an absolute finite-matrix valuation cost. The full image was only assigned sliced ranks, and is not assumed to have elementary divisors.

The [outer box and inner finite witness](round143-filtered-rank.md) give \(s_i(T)\ge s_i^-\) for every finite collection of actual columns. For matrices whose image contains the specific finite witness span, \(s_i(T)\le s_i^+\). These inequalities follow by comparing slice dimensions at each threshold in the respective integral charts. The witness matrix itself has exactly \(s^+\). In particular these give upper and lower bounds on the strict rank function, by counting the appropriate endpoints with \(<t\). A finite set of columns can be rank deficient unless it contains or spans enough witnesses.

## Cost over the attained projection box

There is a natural local comparison \(T_0\), the diagonal matrix of the actual row minima, whose image is the product of the projection ideals. This is a scalar projection benchmark, not a model of the original Hecke or Count cost. Put \(H=h-u\) and use \(x_+=\max(x,0)\). Then
\[
\begin{aligned}
C_{T_0}(h)&=(1+N+M)H_++N(H-1)_+,\\
C_-(h)&=H_++N(H-\epsilon)_++M(H-2\epsilon)_++N(H-2-2\epsilon)_+,\\
C_+(h)&=H_++N(H-1)_++M(H-2)_++N(H-4)_+ .
\end{aligned}
\]
Here \(C_-(h)\) uses the lower slopes and so bounds \(C_T(h)\) from above; \(C_+(h)\) uses the upper slopes and bounds \(C_T(h)\) from below when the witness is included. The latter is the exact witness curve. Each formula supplies a piecewise linear cost with all absolute breakpoints.

Equivalently let \(\operatorname{ramp}(x,d)=\min(x_+,d)\) for \(d\ge0\). For \(T\) containing the witness,
\[
\begin{aligned}
N\,\operatorname{ramp}(H,\epsilon)
 + M\,\operatorname{ramp}(H,2\epsilon)
 + N\,\operatorname{ramp}(H-1,1+2\epsilon)
&\le C_{T_0}(h)-C_T(h)\\
&\le N\,\operatorname{ramp}(H,1)
 + M\,\operatorname{ramp}(H,2)
 + N\,\operatorname{ramp}(H-1,3).
\end{aligned}
\]
The left inequality applies to any finite actual column matrix. In \(0<H\le\epsilon\) both sides reduce to \((N+M)H\) when the witness is included. This is exactly the low-baseline comparison where the first-Frobenius row contributes zero. For large \(H\) the interval limits are \(N(1+3\epsilon)+2M\epsilon\) and \(4N+2M\). Put \(M=0\) for the unmixed full family. For the constant and first rows only, keep just the constant and first terms in the curves. These statements use the absolute source-normalized raw minima, not an all-unit baseline. They supply no effective saving for the actual source lattices of compositeLift without a justified comparison. [Interface and normalizations](round143-colength-interface.md)
