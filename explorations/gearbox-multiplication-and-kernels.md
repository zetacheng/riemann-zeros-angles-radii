# Multiplication and inverse branches

On $\mathbb Z/p^k\$, put $h=\min(r,k)$. The kernel of $M_{p^r}$ consists of multiples of $p^{k-h}$ and has $p^h$ elements. Its image consists of multiples of $p^h$ and has $p^{k-h}$ elements. For $r<k$, multiplication discards the top $r$ digits, shifts the remaining digits up by $r$, and sets the lowest $r$ digits to zero. Division of an admissible output determines the bottom $k-r$ digits of each inverse image, and the top $r$ digits are free. If $r\ge k$ the map is zero. Multiplication by a unit preserves both information and depth.

For general $a\bmod N$, let $g=\gcd(a,N)$ with $\gcd(0,N)=N$. The congruence $N\mid ax$ is equivalent to $N/g\mid x$, so the kernel size is $g$, the image is $gR$, and every nonempty fibre is a kernel coset. These are classical congruence calculations (P0), with their gear interpretation P1.
