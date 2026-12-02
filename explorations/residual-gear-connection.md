# Relative gear phases and valuation filtrations

Write \(\pi=\zeta_{p^k}-1\) and let \(d=a-b\) modulo \(p^k\). For \(d\ne0\), put \(r=v_p(d)<k\) and \(u=d/p^r\), using an integer lift. Cyclotomic valuation gives
\[
 v_p(\zeta^a-\zeta^b)=\frac{p^r}{p^{k-1}(p-1)}.
\]
The zero case has valuation \(+\infty\). More precisely,
\[
 (\zeta^a-\zeta^b)/\pi^{p^r}\equiv u\pmod{\mathfrak m_R}.
\]
For the proof, \(\zeta^{p^r}-1\) has leading term \(\pi^{p^r}\) with residue coefficient 1. Induct using \((1+Z)^p-1\); at a stage \(j<k-1\), all degrees \(1,\ldots,p-1\) have larger valuation than the degree-\(p\) term because \(1>(p-1)p^j v_p(\pi)\). The quotient of \((\zeta^{p^r})^u-1\) by \(\zeta^{p^r}-1\) reduces to \(u\) by the geometric sum, using a nonnegative representative if needed. Multiplying by \(\zeta^b\) does not change the initial residue. The result lives in \(\operatorname{gr}R\); in a ramified extension with uniformizer \(\varpi_R\), the grade is \(p^r v_{\varpi_R}(\pi)\) and the representative relative to that uniformizer includes the corresponding unit.

This identifies exactly the first signed digit difference modulo \(p\), since the lower digits of \(a,b\) agree. Equal valuations specify only \(r\). Equal initial forms at equal grades permit leading cancellation under subtraction but leave higher digits unspecified. To recover a phase label from successively known residuals, start with \(b=0\) and, at each nonzero step, add \(p^r[u\bmod p]\) to \(b\). Earlier digits stay fixed, and the next nonzero difference has strictly larger \(r\). Thus at most \(k\) steps recover the label, provided the full phase is accessible at precision strictly greater than \(1/(p-1)\) uniformly. A single initial form, or reduction of the original phase to the residue field, is insufficient. In \(\mathbb Z_p[\zeta]\) the universal integer precision is \(\pi^{p^{k-1}+1}\); at lower precision all phase labels congruent modulo any \(p^r\) with \(p^r\) at or above the cutoff collide. Over an extension use its value group and ideals instead. This is the cyclotomic filtration (P0) with a digit decoding reformulation (P1). It does not identify this phase data with the pinned height-two parameter or an adelic charged coefficient.
