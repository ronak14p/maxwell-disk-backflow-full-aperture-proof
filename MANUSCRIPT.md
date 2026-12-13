# Sharp Maxwell disk backflow at full aperture

**Ronak Patel** · Avon Labs

Open preprint · v1.0.0 · December 13, 2026

**Abstract.** How much power can flow backward through a disk of radius half a wavelength when every plane wave travels forward? Over the full hemisphere the sharp fraction is about 6.099%. The maximizing pupil reaches grazing incidence with nonzero amplitude. Its axial flux is absolutely integrable on the plane, yet the plane integral of electric intensity diverges. We determine the leading loss under two ways of removing this divergence. At the same large intensity budget an optimized hard aperture loses asymptotically $e$ times as much as a smooth taper. A spectral gap also forces the taper profile for every asymptotically optimal family.

## 1. The sharp endpoint and its cost

Fix the observation radius $a=\lambda/2$. Write $t=\cos\theta$ and $d=\sqrt{1-\mathrm{NA}^2}$. For a unit power-normalized angular spectrum $F$, let $B(F)$ denote the negative of the signed axial disk power divided by total axial power. Section 2 specifies the fields and the dimensionless intensity cost $W$. Let $b$ be the full supremum, $b_d$ the supremum with $t\ge d$, and $b(R)$ the full-aperture supremum with $W\le R$.

**Theorem 1.** Over both helicities and every angular order,
$$
0.06098969681581735929600549 < b < 0.06098969681581735929600550 .
$$
The sole winning index is $m=-2$. Each helicity supplies one copy of a real unit radial eigenfunction $f$. All normalized complex combinations maximize. With
$$
c=\left|f(0)\right|^2,\qquad H=\int_0^1 \frac{\left|f(t)\right|^2-c}{t}\,dt ,
$$
one has $4.12973302090<c<4.12973302092$ and $-7.789670387<H<-7.789670386$. The unrestricted value is approached but never attained at finite cost. As $d\downarrow0$ and $R\to\infty$, respectively,
$$
b-b_d\sim bc\,d,\qquad b-b(R)\sim bc\,\exp(H/c-1)\exp(-R/c).
$$
The cutoff prefactor lies in $(0.25187116487,0.25187116488)$. For the budget law the prefactor lies in $(0.01405076769,0.01405076770)$. Every hard-aperture maximizer has cost $R_d=c\log(1/d)+H+o(1)$. Consequently
$$
\lim_{d\downarrow0}\frac{b-b_d}{b-b(R_d)}=e .
$$

**The shape near grazing.** At equal large cost, the hard cutoff has $d/r\to e$ where $r=\exp((H-R)/c-1)$. In the variable $s=t/r$ the two limiting amplitudes relative to the grazing value are the step at $e$ and the taper $s/(1+s)$. Section 4 proves the taper is forced at leading order.

The parent calculation [1] gives $m=-3$ at $\mathrm{NA}=0.8$ for this radius. Thus changing aperture alone forces a change of angular sector. This paper certifies the full-aperture endpoint independently of that calculation.

## 2. Power, intensity and the sector operator

Use vacuum phasors with time dependence $\exp(-i\omega\tau)$, impedance $Z$ and $k=2\pi/\lambda$. Put $q=\sqrt{1-t^2}$, $\xi=(q\cos\phi,q\sin\phi,t)$ and $e_h=(e_\theta+ih e_\phi)/\sqrt2$ in the usual spherical frame. For helicity $h=\pm1$ take
$$
E_h(y)=\frac1{2\pi}\int_0^1\int_0^{2\pi} F_h(t,\phi)e_h\,e^{ik\xi\cdot y}\,d\phi\,dt,\qquad
\mathcal H_h=-ihE_h/Z .
$$
Sum over helicities to obtain $E,\mathcal H$. These source-free fields have $\xi\times e_h=-ih e_h$ on each ray. Normalize $\sum_h\int\left|F_h\right|^2\,dt\,d\phi=1$. For $S=\mathrm{Re}(E\times\overline{\mathcal H})/2$, set
$$
P=\frac{1}{2Zk^2},\quad B(F)=-\frac{1}{P}\int_{\rho\le a} S_z\,dA,\quad
W(F)=\sum_h\int\left|F_h\right|^2\frac{dt\,d\phi}{t} .
$$
All spatial integrals are in the plane $z=0$. The transverse wavevector Jacobian is $k^2 t$. Planar Plancherel gives $W=k^2\int\left|E\right|^2\,dA$ in the extended sense, since the polarizations are orthonormal and the Fourier density is integrable. For finite $W$, the extra factor $t$ in axial flux gives $\int S_z\,dA=P$. For general pupils define power by the continuous extension of this quadratic form from positive cutoffs, before unit normalization. Section 3 verifies the ordinary integral for the maximizers.

More explicitly, the planar Fourier amplitude in the unitary convention is $\sum_h F_h e_h/(k^2t)$ on the transverse disk. Its squared norm uses the weight $1/t$ after the Jacobian. At finite cost the quantity $\mathrm{Re}(E\times\overline{\mathcal H})_z$ integrated in space has spectral density equal to the squared electric amplitude times $t/Z$, by transversality and the vector triple product. This cancels the singular weight.

### Diagonalizing the signed disk integral

Helicity cross terms cancel in the real Poynting vector. In the laboratory circular axis $(\hat x+is\hat y)/\sqrt2$, $s=\pm1$, the electric coefficient of $e_h$ is $(t+hs)e^{-is\phi}/2$. Its squared field component contributes with sign $hs$ to $2ZS_z$. Expand each pupil in $\exp(ihm\phi)/\sqrt{2\pi}$, $m\in\mathbb Z$. The plane-wave Fourier integral gives Bessel order $\left|hm-s\right|$ and a unit phase. Integration around the disk removes cross terms between different indices, cancelling the angular normalization.

Write $\sigma=-hs$, $w_\sigma=(1-\sigma t)/2$ and $n_\sigma=\left|m+\sigma\right|$. With $u=\rho/a$ the radial form on $L^2(0,1;dt)$ becomes
$$
\langle g,K_m g\rangle=\pi^2\sum_{\sigma=\pm1}\sigma\int_0^1
 \left|\int_0^1 w_\sigma g(t) J_{n_\sigma}(\pi u q)\,dt\right|^2u\,du .
$$
Here $k^2a^2=\pi^2$. The sum of these forms on the radial coefficients is $B(F)$, first for finite sums and then by bounded restriction to the disk. Each kernel is continuous. The full operator $K$ is compact as the field map to a bounded disk has a square-integrable kernel.

## 3. Why the grazing field has ordinary power

Sections 5 and 6 prove the spectral assertions used below. In each helicity the top eigenvalue $b$ is simple and all remaining spectrum is below $0.051$. Fix the sign by $f(0)>0$. Since the winning Bessel orders are 1 and 3, the equation $bf=K_{-2}f$ gives $f=q p$ with $p$ smooth up to both endpoints. Indeed the series after division by $q$ consists of polynomials with factorial decay, also after any fixed number of differentiations.

The nonzero trace makes $W$ infinite on the entire maximizing sphere. Truncating at $t=d$ and normalizing gives finite-cost approximants by norm continuity. Moreover, restricting $K$ on both sides by the cutoff projection varies continuously in operator norm with $d$ by compactness. The isolated winning sector therefore persists for small $d$. Combined with [1], continuity forces at least one sector tie for $0.8<\mathrm{NA}<1$. On this interval the maximum stays positive by nesting, and a unique winning sector would be locally constant by compactness.

### Cancellation in the far field

For the truncated eigenfunction, without renormalizing, put $y=k\rho$ in this calculation. Up to fixed factors the signed flux is the difference of squared moduli of
$$
I_1=\int_d^1 w_+ q p J_1(yq)\,dt,\qquad I_3=\int_d^1 w_- q p J_3(yq)\,dt .
$$
We claim $I_1=O(y^{-1})$ and $I_1+I_3=O(y^{-3/2})$ uniformly for $0\le d<1$, $y\ge4$. Use the fixed-order bounds $\left|J_j(v)\right|\le C v^{-1/2}$ for $v>0$ and the recurrences in [6]. The portion of $I_1$ with $t<y^{-1/2}$ is $O(y^{-1})$. On the rest use
$$
J_1(yq)=\frac{q}{yt}\frac{d}{dt}J_0(yq).
$$
Integration by parts costs $O(y^{-3/2})$ times the endpoint weights $q^{3/2}/t$ and the integral of $O(q^{-1/2}/t^2)$ from $\max(d,y^{-1/2})$ to 1. These weights and the integral are $O(\sqrt y)$ by splitting at $1/2$.

Next $J_1(v)+J_3(v)=4J_2(v)/v$ gives
$$
I_1+I_3=-\int_d^1 t q p J_1(yq)\,dt+\frac4y\int_d^1 w_- p J_2(yq)\,dt .
$$
Including the outer minus sign, integration by parts in the first term gives the endpoint term $-[q^2pJ_0(yq)]_d^1/y$ and the integral of $(q^2p)'J_0(yq)/y$. The differentiated coefficient is bounded. Both integrals use $\int_0^1 q^{-1/2}dt<\infty$. This proves the claim. The difference of squared moduli is therefore $O(y^{-5/2})$, integrable against $y\,dy$. On bounded disks the fields converge uniformly. Dominated convergence transfers the cutoff power identity to the hemisphere, including all helicity mixtures.

## 4. A sharp tradeoff at the grazing edge

Let $M$ multiply each radial component by either $\mathbf1_{[d,1]}$ or $t/(t+r)$, $r>0$. Put $T=\sqrt M K\sqrt M$, $D=1-M$, $\eta=\int_0^1 D\,dt$, $\alpha=\int_0^1 D\left|f\right|^2dt$. Then $\eta=d$ or $r\log(1+1/r)$. As the parameter decreases to zero, $T\to K$ in norm by compactness. In each helicity the same sector wins with a uniform gap. Write $\ell$ for its leading eigenvalue.

**Edge estimate.** In one winning copy, test $v=\sqrt M f/\sqrt{1-\alpha}$. The kernel is bounded, so $\|K Df\|_\infty=O(\eta)$ and $\langle Df,K Df\rangle=O(\eta^2)$. Hence
$$
\langle v,Tv\rangle=\frac{b-2b\alpha+O(\eta^2)}{1-\alpha}
=b(1-\alpha)+O(\eta^2),\qquad \|(T-b)v\|=O(\eta).
$$
Projecting off the leading eigenvector gives norm $O(\eta)$ by the gap. Its square bounds the Rayleigh error up to a constant by boundedness of $T$. Thus $\ell=b(1-\alpha)+O(\eta^2)$.

**Hard cutoff.** Here $\ell=b_d$ and $\alpha=cd+O(d^2)$. A normalized maximizing radial vector $g$ differs after phasing from $Mf$ by $O(d)$ in norm. On $[d,1]$, $g=K g/b_d$. The bounded kernel and $\|g-f\|_1=O(d)$ improve the error there to $O(d)$ uniformly. Its cost is therefore $\int_d^1\left|f\right|^2dt/t+O(d\log(1/d))=c\log(1/d)+H+o(1)$.

**Intensity budget.** For the taper let $G_r=M f/\|M f\|$ and $R_r=W(G_r)$. Direct integration yields
$$
\alpha=r(c\log(1/r)+H+o(1)),\qquad R_r=c\log(1/r)+H-c+o(1).
$$
Indeed, subtract $c$ from $\left|f\right|^2$ and use dominated convergence. The constant term uses $\int_0^1 t/(t+r)^2\,dt=\log(1+1/r)-1/(1+r)$. Normalization changes the cost by $O(\eta\log(1/r))$. Continuity and divergence let $R_r$ realize every sufficiently large $R$ with $r\to0$.

For unit $F$ with $W(F)\le R_r$, one has $\|M^{-1/2}F\|^2\le1+rR_r$, giving $B(F)\le\ell(1+rR_r)$. Indeed $B(F)=\langle M^{-1/2}F,T M^{-1/2}F\rangle$ since $M$ is positive almost everywhere. The normalized transformed trial for $G_r$ is precisely $v$, so this bound is attained within $O(\eta^2)=o(r)$. Substitution gives $b-b(R_r)=bc r+o(r)$. Solving for $r$ gives $r=\exp((H-R_r)/c-1)(1+o(1))$. At $R_r=R_d$ this says $r/d\to1/e$, proving both the exponential law and the factor $e$.

**Rigidity.** For deficit $bc r+o(r)$ under this budget, the normalized transformed field loses only $o(r)$ in Rayleigh value. The gap puts it within $o(\sqrt r)$ of the top sphere and hence of the two copies of $v$. Multiplication by $\sqrt M$ and normalization preserve this estimate since the norms tend to one. Thus the original field is within $o(\sqrt r)$ of a unit helicity mixture of $G_r$. After $t=rs$, its winning amplitudes follow $f(0)s/(1+s)$ in local $L^2(ds)$ up to that mixture.

## 5. Certifying the continuum of pupils

**Angular tail.** The Poisson integral [6] bounds $\left|J_n(z)\right|\le(\left|z\right|/2)^n/n!$ on the real axis. Drop the negative term and use Cauchy–Schwarz with $\int_0^1 w_+^2dt=1/12$. With $X=5/2$, for $n=\left|m+1\right|\ge3$,
$$
\sup_{\|g\|=1}\langle g,K_m g\rangle\le\frac{10 X^n}{24(n+1)(n!)^2}<1/20 .
$$
The bound decreases there. Only $m=-3,-2,-1,0,1$ remain.

**Radial truncation.** Put $x=\pi^2/4$. For each sign let $n=n_\sigma$, $\psi_i=w_\sigma q^{n+2i}$ and $l=n+i+j$. The Bessel series integrated in $u$ gives the coefficient of $\psi_i\otimes\psi_j$ as
$$
C_{ij}=\frac{2\sigma(-1)^{i+j}x^{l+1}}{(l+1)i!j!(n+i)!(n+j)!}.
$$
There are no terms joining opposite signs. Retain $0\le i,j<N$. The first program uses $N=22$, floors coefficients on mesh $10^{-45}$, and bounds $\pi$ by Machin's formula $16\arctan(1/5)-4\arctan(1/239)$. The second takes $N=23$, rounds to nearest on mesh $10^{-48}$ and uses $4(\arctan(1/2)+\arctan(1/3))$. Both identities follow by tangent addition and the quadrant. Alternating sums give rational arguments within $10^{-42}$ of $x$.

For $a_i=X^i/(i!)^2$ each absolute coefficient on $[0,X]$ is at most $7a_i a_j$, since $2X^{n+1}/((n+1)(n!)^2)\le25/4$ for $0\le n\le4$. Its derivative is bounded by this majorant times $(l+1)/X$. The programs check $\sum a_i<6$, $\sum i a_i<10$ by geometric tails. Thus the derivative sum over both signs is below $10^5$. Counting both omitted indices, both signs and rounding, the operator error is below
$$
4\cdot7\cdot6\sum_{i\ge N}a_i+10^{-37}+2N^2\,10^{-45}<10^{-28}
$$
since each feature has norm at most one. The step ratio in the tail is bounded by $X/(N+1)^2$. Call either finite operator $K^0_m$.

### Two routes to spectral separation

In the first program the combined feature Gram matrix $G$ comes from integrating $(1-\sigma t)(1-\tau t)(1-t^2)^j/4$ with the integer exponent given by half the total power of $q$. For clarity, if $V$ synthesizes features, then $K_m^0=VCV^*$ and $G=V^*V$. In feature coordinates $V^*(I/20-K_m^0)V=G/20-GCG$.

The two sets are independent. After removing the common power of $q$, an identity has form $(1-t)U(t^2)+(1+t)Y(t^2)=0$. Its even and odd parts force both polynomials to vanish, and the powers within each sign are independent. Fraction-free elimination counts negative pivots of $G/20-GCG$ by signs of successive leading minors. In increasing sector order the counts are $0,1,0,0,0$. All pivots are nonzero. The orthogonal complement contributes only zero eigenvalues to $K^0_m$.

## 6. Independent test and boundary constants

The second program expands in $q^p t^j$, $p\in\{0,1\}$ the parity of $m+1$. It integrates monomials directly with weight $(1-t^2)^p$. On every rival it proves $I/20-K_m^0$ positive definite. For $m=-2$ it adds the orthogonal projector onto the trial vector below. This bounds the second eigenvalue by restriction to its orthogonal complement.

The positivity test scales the quadratic form by $10^{140}$, floors its entries and subtracts twice the dimension from each diagonal to cover rounding the form and projector. For pivot $a>0$ with column $u$, subtract $\lfloor u_i u_j/a\rfloor$ from the remaining entries and subtract the remaining dimension from each diagonal. Each step gives a lower bound on the true Schur complement by the absolute row-sum norm. Positive pivots certify the original inequality by induction.

### From a polynomial to the grazing trace

The file pupil.json supplies integers $p_j$ in ascending order, $0\le j\le45$. Write $v=q\sum_j p_j t^j$ normalized to unit norm and let $A=0.06098969681581735929600549684$. Both programs check
$$
\|(K^0_{-2}-A)v\|<10^{-27},\qquad
\sum_j\left|p_j\right|<20\left\|q\sum_j p_j t^j\right\|.
$$
One uses feature overlaps and the other squares the residual polynomial directly. For example, before normalization let $u=q\sum_j p_jt^j$, $z=V^*u$ and $y=Cz$. The first test compares $y^*Gy-2A z^*y+A^2\|u\|^2$ with $10^{-54}\|u\|^2$.

The spectral theorem places a true eigenvalue within $2\cdot10^{-27}$ of $A$. By the previous gap estimates and norm perturbation it is the simple top value per helicity. All other values there are below $0.051$. Projection onto the remaining spectrum and sign choice give $\|f-v\|<10^{-24}$.

Here are the details needed because point evaluation is unbounded on $L^2$. On the whole interval $\left|f\right|,\left|v\right|\le1000$. On $[0,1/2]$ their first derivatives are bounded by 1000 as well. For $v$ use the coefficient sum and degree. For $f$ use the integral equation, $\left|J_n\right|,\left|J'_n\right|\le1$ by the Fourier integral, $\left|q'\right|\le1/\sqrt3$ there, and $\pi^2(1/2+\pi)/b<1000$.

Averaging on $[0,10^{-18}]$ bounds $\left|f(0)-v(0)\right|$ by $10^{-15}+2000\cdot10^{-18}$. Since $2<v(0)<3$ by direct integration, replacing $f$ by $v$ changes $c$ by less than $10^{-12}$. For $H$ split at $\delta=10^{-17}$. The initial part of the error is at most $4\cdot10^6\delta$ by differentiation. The rest costs at most
$$
2000\cdot10^{-24}/\sqrt\delta + 10^{-12}\log(1/\delta)
$$
by Cauchy–Schwarz. The total is below $10^{-10}$. Integrating the squared trial polynomial after removing its constant term gives the finite part exactly. For the first program, the odd and even Taylor sums through orders 39 and 40 bracket $\exp(H/c-1)$ at the appropriate endpoints. The second bounds the reciprocal with a positive series and geometric tail. Rational exponential bounds then give the prefactors in Theorem 1, completing the proof.

## 7. Context and reproducibility

### What changes at full aperture

Patel [1] solves the same signed-disk problem at a fixed cone bounded away from grazing. Its half-wave optimum is between 0.00134385988898 and 0.00134385988899. We use its angular convention and its Bessel expansion. Letting the cone reach the equator changes the winning sector and separates finite axial power from finite plane intensity. The loss under the latter constraint depends on the edge value and on the entire radial pupil through $H$.

Teuwen and Urbach [2] use a compact operator to optimize electric energy in a bounded region at given power. Their disk geometry and weighted power norm are especially relevant. Guo and coauthors [3] study local flow in structured vortex beams. Saari and Besieris [4] consider unidirectional fields and sign-separated flow measures. Sumaya-Martínez and Olmos-López [5] treat power through slits in a conducting array. Berry [7] studies local phase gradients. Kotlyar, Nalimov and Stafeev [8] study backflow at a vortex focus, and Stafeev and Kotlyar [9] examine ring apertures. The observable here is the signed integral over a fixed disk in free space, optimized over all forward angular spectra of both polarizations.

Screening of arXiv, Crossref and OpenAlex found no matching sharp constant or equal-cost law. Search coverage is incomplete and priority remains provisional. We make no claim about material detectors, evanescent illumination, other disk radii, or the number and location of intermediate aperture transitions.

### Reproduction

Run both commands beside pupil.json using Python 3.10 or later.

    python3 -O -B verify.py
    python3 -O -B crosscheck.py

Both programs use only integer and rational arithmetic in the standard library. They share the trial coefficients, with separate kernel constructions, spectral tests and residual evaluations. Each must reject eight negative controls. The programs certify the numerical inequalities. The Maxwell reduction, limiting arguments and spectral implications are analytic proofs in this manuscript. No formal proof assistant is assumed.

AI tools assisted with research, programming and writing. A separate AI system independently reviewed the work. This preprint has not undergone journal peer review.

### References

[1] R. Patel. *Sharp Maxwell Disk Backflow Bounds at NA 0.8*. Avon Labs (2026). DOI 10.5281/zenodo.25143776.

[2] J. Teuwen and H. P. Urbach. *On Maximum Focused Electric Energy in Bounded Regions* (2018). arXiv 1801.02450, especially Eqs. 47–50.

[3] Guo et al. *Mechanisms and topological properties of the optical backflow in tightly focused cylindrical vector vortex beams*. Frontiers in Physics (2026). DOI 10.3389/fphy.2026.2015542.

[4] P. Saari and I. M. Besieris. *Energy Backflow in Unidirectional Monochromatic and Space–Time Waves*. Photonics 11, 1129 (2024). DOI 10.3390/photonics11121129.

[5] J. Sumaya-Martínez and O. Olmos-López. *Collective radiative eigenchannels in finite PEC slit arrays — slit-integrated power backflow*. Journal of Optics 28, 105601 (2026). DOI 10.1088/2040-8986/aeacf7.

[6] NIST Digital Library of Mathematical Functions. Bessel series, recurrences, integral representations and large-argument expansions, §§10.2, 10.6, 10.9 and 10.17.

[7] M. V. Berry. *Quantum backflow, negative kinetic energy, and optical retro-propagation*. J. Phys. A 43, 415302 (2010). DOI 10.1088/1751-8113/43/41/415302.

[8] V. V. Kotlyar, A. G. Nalimov and S. S. Stafeev. *Energy backflow in the focus of an optical vortex*. Laser Physics 28 (2018). DOI 10.1088/1555-6611/aae02f.

[9] S. S. Stafeev and V. V. Kotlyar. *Elongation of the area of energy backflow through the use of ring apertures*. Optics Communications 450, 67–71 (2019). DOI 10.1016/j.optcom.2019.05.057.
