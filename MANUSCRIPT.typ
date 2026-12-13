#set document(title:"Sharp Maxwell disk backflow at full aperture", author:"Ronak Patel")
#let blue = rgb("#183553")
#let accent = rgb("#006f70")
#let small(content) = text(font:"Liberation Sans", size:8.2pt, fill:blue, content)
#set page(paper:"a4",margin:(x:21mm,top:22mm,bottom:21mm),
  header: [
    #small[*AVON LABS*   /   WAVE OPTICS #h(1fr) OPEN PREPRINT   ·   v1.0.0   ·   December 13, 2026]
    #v(-4pt)
    #line(length:100%,stroke:0.65pt+accent)
  ],
  footer: [
    #line(length:100%,stroke:0.45pt+blue.lighten(53%))
    #v(-3pt)
    #small[Ronak Patel    /    Maxwell disk backflow at full aperture #h(1fr) #context counter(page).display("1 / 1",both:true)]
  ])
#set text(font:"Libertinus Serif",size:12.2pt,fill:rgb("#122536"),lang:"en")
#set par(justify:true,leading:0.64em,spacing:0.96em)
#show heading: set text(font:"Liberation Sans",fill:blue)
#show heading.where(level:1): set text(size:21.5pt,weight:"bold",tracking:-0.035em)
#show heading.where(level:2): set text(size:15pt,tracking:-0.025em)
#show heading.where(level:3): set text(size:11.2pt,fill:accent)
#show strong: set text(fill:accent)
#show math.equation.where(block:true):set block(above:0.83em,below:0.83em)
#show raw.where(block:true):set block(fill:rgb("#edf5f5"),inset:8pt,width:100%)
= Sharp Maxwell disk backflow at full aperture
#strong[Ronak Patel] · Avon Labs

#strong[Abstract.] How much power can flow backward through a disk of radius half a wavelength when every plane wave travels forward? Over the full hemisphere the sharp fraction is about 6.099%. The maximizing pupil reaches grazing incidence with nonzero amplitude. Its axial flux is absolutely integrable on the plane, yet the plane integral of electric intensity diverges. We determine the leading loss under two ways of removing this divergence. At the same large intensity budget an optimized hard aperture loses asymptotically $e$ times as much as a smooth taper. A spectral gap also forces the taper profile for every asymptotically optimal family.

== 1. The sharp endpoint and its cost
Fix the observation radius $a = lambda \/ 2$. Write $t = cos theta$ and $d = sqrt(1 - upright("NA")^2)$. For a unit power-normalized angular spectrum $F$, let $B \( F \)$ denote the negative of the signed axial disk power divided by total axial power. Section 2 specifies the fields and the dimensionless intensity cost $W$. Let $b$ be the full supremum, $b_d$ the supremum with $t gt.eq d$, and $b \( R \)$ the full-aperture supremum with $W lt.eq R$.

#strong[Theorem 1.] Over both helicities and every angular order, 

#block(fill:rgb("#ebf5f4"),inset:10pt,width:100%)[#text(fill:accent,size:12pt)[$ 0.06098969681581735929600549 < b < 0.06098969681581735929600550 . $]]

 The sole winning index is $m = - 2$. Each helicity supplies one copy of a real unit radial eigenfunction $f$. All normalized complex combinations maximize. With $ c = abs(f \( 0 \))^2 \, #h(2em) H = integral_0^1 frac(abs(f \( t \))^2 - c, t) thin d t \, $ one has $4.12973302090 < c < 4.12973302092$ and $- 7.789670387 < H < - 7.789670386$. The unrestricted value is approached but never attained at finite cost. As $d arrow.b 0$ and $R arrow.r oo$, respectively, $ b - b_d tilde.op b c thin d \, #h(2em) b - b \( R \) tilde.op b c thin exp \( H \/ c - 1 \) exp \( - R \/ c \) . $ The cutoff prefactor lies in $\( 0.25187116487 \, 0.25187116488 \)$. For the budget law the prefactor lies in $\( 0.01405076769 \, 0.01405076770 \)$. Every hard-aperture maximizer has cost $R_d = c log \( 1 \/ d \) + H + o \( 1 \)$. Consequently $ lim_(d arrow.b 0) frac(b - b_d, b - b \( R_d \)) = e . $

#strong[The shape near grazing.] At equal large cost, the hard cutoff has $d \/ r arrow.r e$ where $r = exp \( \( H - R \) \/ c - 1 \)$. In the variable $s = t \/ r$ the two limiting amplitudes relative to the grazing value are the step at $e$ and the taper $s \/ \( 1 + s \)$. Section 4 proves the taper is forced at leading order.

The parent calculation \[1\] gives $m = - 3$ at $upright("NA") = 0.8$ for this radius. Thus changing aperture alone forces a change of angular sector. This paper certifies the full-aperture endpoint independently of that calculation.

#pagebreak()
== 2. Power, intensity and the sector operator
Use vacuum phasors with time dependence $exp \( - i omega tau \)$, impedance $Z$ and $k = 2 pi \/ lambda$. Put $q = sqrt(1 - t^2)$, $xi = \( q cos phi.alt \, q sin phi.alt \, t \)$ and $e_h = \( e_theta + i h e_phi.alt \) \/ sqrt(2)$ in the usual spherical frame. For helicity $h = plus.minus 1$ take $ E_h \( y \) = frac(1, 2 pi) integral_0^1 integral_0^(2 pi) F_h \( t \, phi.alt \) e_h thin e^(i k xi dot.op y) thin d phi.alt thin d t \, #h(2em) cal(H)_h = - i h E_h \/ Z . $ Sum over helicities to obtain $E \, cal(H)$. These source-free fields have $xi times e_h = - i h e_h$ on each ray. Normalize $sum_h integral abs(F_h)^2 thin d t thin d phi.alt = 1$. For $S = upright("Re") \( E times overline(cal(H)) \) \/ 2$, set $ P = frac(1, 2 Z k^2) \, quad B \( F \) = - 1 / P integral_(rho lt.eq a) S_z thin d A \, quad W \( F \) = sum_h integral abs(F_h)^2 frac(d t thin d phi.alt, t) . $ All spatial integrals are in the plane $z = 0$. The transverse wavevector Jacobian is $k^2 t$. Planar Plancherel gives $W = k^2 integral abs(E)^2 thin d A$ in the extended sense, since the polarizations are orthonormal and the Fourier density is integrable. For finite $W$, the extra factor $t$ in axial flux gives $integral S_z thin d A = P$. For general pupils define power by the continuous extension of this quadratic form from positive cutoffs, before unit normalization. Section 3 verifies the ordinary integral for the maximizers.

More explicitly, the planar Fourier amplitude in the unitary convention is $sum_h F_h e_h \/ \( k^2 t \)$ on the transverse disk. Its squared norm uses the weight $1 \/ t$ after the Jacobian. At finite cost the quantity $upright("Re") \( E times overline(cal(H)) \)_z$ integrated in space has spectral density equal to the squared electric amplitude times $t \/ Z$, by transversality and the vector triple product. This cancels the singular weight.

=== Diagonalizing the signed disk integral
Helicity cross terms cancel in the real Poynting vector. In the laboratory circular axis $\( hat(x) + i s hat(y) \) \/ sqrt(2)$, $s = plus.minus 1$, the electric coefficient of $e_h$ is $\( t + h s \) e^(- i s phi.alt) \/ 2$. Its squared field component contributes with sign $h s$ to $2 Z S_z$. Expand each pupil in $exp \( i h m phi.alt \) \/ sqrt(2 pi)$, $m in bb(Z)$. The plane-wave Fourier integral gives Bessel order $abs(h m - s)$ and a unit phase. Integration around the disk removes cross terms between different indices, cancelling the angular normalization.

Write $sigma = - h s$, $w_sigma = \( 1 - sigma t \) \/ 2$ and $n_sigma = abs(m + sigma)$. With $u = rho \/ a$ the radial form on $L^2 \( 0 \, 1 \; d t \)$ becomes $ chevron.l g \, K_m g chevron.r = pi^2 sum_(sigma = plus.minus 1) sigma integral_0^1 abs(integral_0^1 w_sigma g \( t \) J_(n_sigma) \( pi u q \) thin d t)^2 u thin d u . $ Here $k^2 a^2 = pi^2$. The sum of these forms on the radial coefficients is $B \( F \)$, first for finite sums and then by bounded restriction to the disk. Each kernel is continuous. The full operator $K$ is compact as the field map to a bounded disk has a square-integrable kernel.

#pagebreak()
== 3. Why the grazing field has ordinary power
Sections 5 and 6 prove the spectral assertions used below. In each helicity the top eigenvalue $b$ is simple and all remaining spectrum is below $0.051$. Fix the sign by $f \( 0 \) > 0$. Since the winning Bessel orders are 1 and 3, the equation $b f = K_(- 2) f$ gives $f = q p$ with $p$ smooth up to both endpoints. Indeed the series after division by $q$ consists of polynomials with factorial decay, also after any fixed number of differentiations.

The nonzero trace makes $W$ infinite on the entire maximizing sphere. Truncating at $t = d$ and normalizing gives finite-cost approximants by norm continuity. Moreover, restricting $K$ on both sides by the cutoff projection varies continuously in operator norm with $d$ by compactness. The isolated winning sector therefore persists for small $d$. Combined with \[1\], continuity forces at least one sector tie for $0.8 < upright("NA") < 1$. On this interval the maximum stays positive by nesting, and a unique winning sector would be locally constant by compactness.

=== Cancellation in the far field
For the truncated eigenfunction, without renormalizing, put $y = k rho$ in this calculation. Up to fixed factors the signed flux is the difference of squared moduli of $ I_1 = integral_d^1 w_(+) q p J_1 \( y q \) thin d t \, #h(2em) I_3 = integral_d^1 w_(-) q p J_3 \( y q \) thin d t . $ We claim $I_1 = O \( y^(- 1) \)$ and $I_1 + I_3 = O \( y^(- 3 \/ 2) \)$ uniformly for $0 lt.eq d < 1$, $y gt.eq 4$. Use the fixed-order bounds $abs(J_j \( v \)) lt.eq C v^(- 1 \/ 2)$ for $v > 0$ and the recurrences in \[6\]. The portion of $I_1$ with $t < y^(- 1 \/ 2)$ is $O \( y^(- 1) \)$. On the rest use $ J_1 \( y q \) = frac(q, y t) frac(d, d t) J_0 \( y q \) . $ Integration by parts costs $O \( y^(- 3 \/ 2) \)$ times the endpoint weights $q^(3 \/ 2) \/ t$ and the integral of $O \( q^(- 1 \/ 2) \/ t^2 \)$ from $max \( d \, y^(- 1 \/ 2) \)$ to 1. These weights and the integral are $O \( sqrt(y) \)$ by splitting at $1 \/ 2$.

Next $J_1 \( v \) + J_3 \( v \) = 4 J_2 \( v \) \/ v$ gives $ I_1 + I_3 = - integral_d^1 t q p J_1 \( y q \) thin d t + 4 / y integral_d^1 w_(-) p J_2 \( y q \) thin d t . $ Including the outer minus sign, integration by parts in the first term gives the endpoint term $- \[ q^2 p J_0 \( y q \) \]_d^1 \/ y$ and the integral of $\( q^2 p \)' J_0 \( y q \) \/ y$. The differentiated coefficient is bounded. Both integrals use $integral_0^1 q^(- 1 \/ 2) d t < oo$. This proves the claim. The difference of squared moduli is therefore $O \( y^(- 5 \/ 2) \)$, integrable against $y thin d y$. On bounded disks the fields converge uniformly. Dominated convergence transfers the cutoff power identity to the hemisphere, including all helicity mixtures.

#pagebreak()
#set text(size:12.05pt)
#set par(leading:0.62em,spacing:0.95em)
== 4. A sharp tradeoff at the grazing edge
Let $M$ multiply each radial component by either $upright(bold(1))_(\[ d \, 1 \])$ or $t \/ \( t + r \)$, $r > 0$. Put $T = sqrt(M) K sqrt(M)$, $D = 1 - M$, $eta = integral_0^1 D thin d t$, $alpha = integral_0^1 D abs(f)^2 d t$. Then $eta = d$ or $r log \( 1 + 1 \/ r \)$. As the parameter decreases to zero, $T arrow.r K$ in norm by compactness. In each helicity the same sector wins with a uniform gap. Write $ell$ for its leading eigenvalue.

#strong[Edge estimate.] In one winning copy, test $v = sqrt(M) f \/ sqrt(1 - alpha)$. The kernel is bounded, so $norm(K D f)_oo = O \( eta \)$ and $chevron.l D f \, K D f chevron.r = O \( eta^2 \)$. Hence $ chevron.l v \, T v chevron.r = frac(b - 2 b alpha + O \( eta^2 \), 1 - alpha) = b \( 1 - alpha \) + O \( eta^2 \) \, #h(2em) norm(\( T - b \) v) = O \( eta \) . $ Projecting off the leading eigenvector gives norm $O \( eta \)$ by the gap. Its square bounds the Rayleigh error up to a constant by boundedness of $T$. Thus $ell = b \( 1 - alpha \) + O \( eta^2 \)$.

#strong[Hard cutoff.] Here $ell = b_d$ and $alpha = c d + O \( d^2 \)$. A normalized maximizing radial vector $g$ differs after phasing from $M f$ by $O \( d \)$ in norm. On $\[ d \, 1 \]$, $g = K g \/ b_d$. The bounded kernel and $norm(g - f)_1 = O \( d \)$ improve the error there to $O \( d \)$ uniformly. Its cost is therefore $integral_d^1 abs(f)^2 d t \/ t + O \( d log \( 1 \/ d \) \) = c log \( 1 \/ d \) + H + o \( 1 \)$.

#strong[Intensity budget.] For the taper let $G_r = M f \/ norm(M f)$ and $R_r = W \( G_r \)$. Direct integration yields $ alpha = r \( c log \( 1 \/ r \) + H + o \( 1 \) \) \, #h(2em) R_r = c log \( 1 \/ r \) + H - c + o \( 1 \) . $ Indeed, subtract $c$ from $abs(f)^2$ and use dominated convergence. The constant term uses $integral_0^1 t \/ \( t + r \)^2 thin d t = log \( 1 + 1 \/ r \) - 1 \/ \( 1 + r \)$. Normalization changes the cost by $O \( eta log \( 1 \/ r \) \)$. Continuity and divergence let $R_r$ realize every sufficiently large $R$ with $r arrow.r 0$.

For unit $F$ with $W \( F \) lt.eq R_r$, one has $norm(M^(- 1 \/ 2) F)^2 lt.eq 1 + r R_r$, giving $B \( F \) lt.eq ell \( 1 + r R_r \)$. Indeed $B \( F \) = chevron.l M^(- 1 \/ 2) F \, T M^(- 1 \/ 2) F chevron.r$ since $M$ is positive almost everywhere. The normalized transformed trial for $G_r$ is precisely $v$, so this bound is attained within $O \( eta^2 \) = o \( r \)$. Substitution gives $b - b \( R_r \) = b c r + o \( r \)$. Solving for $r$ gives $r = exp \( \( H - R_r \) \/ c - 1 \) \( 1 + o \( 1 \) \)$. At $R_r = R_d$ this says $r \/ d arrow.r 1 \/ e$, proving both the exponential law and the factor $e$.

#strong[Rigidity.] For deficit $b c r + o \( r \)$ under this budget, the normalized transformed field loses only $o \( r \)$ in Rayleigh value. The gap puts it within $o \( sqrt(r) \)$ of the top sphere and hence of the two copies of $v$. Multiplication by $sqrt(M)$ and normalization preserve this estimate since the norms tend to one. Thus the original field is within $o \( sqrt(r) \)$ of a unit helicity mixture of $G_r$. After $t = r s$, its winning amplitudes follow $f \( 0 \) s \/ \( 1 + s \)$ in local $L^2 \( d s \)$ up to that mixture.

#v(6pt)
#block(width:100%, height:144pt, fill:rgb("#f1f6f7"), inset:10pt)[
  #let hard = rgb("#a44b22")
  #let gridline = rgb("#b8c9d0")
  #let label(x,y,t) = place(top+left, dx:x*1pt, dy:y*1pt, text(size:9pt,fill:blue,t))
  #let segment(x,y,u,v,color,thick) = place(top+left, line(start:(x*1pt,y*1pt),end:(u*1pt,v*1pt),stroke:(paint:color,thickness:thick,cap:"round")))
  #let cut = 25+36*calc.e
  #label(2,0,[Relative amplitude])
  #for (y,t) in ((20,"1"),(57,"½"),(94,"0")) {
    segment(25,y,313,y,gridline,0.5pt)
    label(11,y - 5,t)
  }
  #segment(25,20,25,94,blue,0.6pt)
  #for i in (0,1,2,4,6,8) {
    let x = 25+36*i
    segment(x,94,x,98,blue,0.5pt)
    label(x - 2,100,str(i))
  }
  #label(255,111,[$s = t\/r$])
  #label(cut - 2,100, text(fill:hard)[$e$])
  #segment(25,94,cut,94,hard,1.65pt)
  #segment(cut,20,313,20,hard,1.65pt)
  #for y in range(22,93,step:7) { segment(cut,y,cut,y+3,hard,1pt) }
  #for i in range(160) {
    let s = i/20
    segment(25+36*s,20+74/(1+s),25+36*(s+0.05),20+74/(1.05+s),accent,1.7pt)
  }
  #label(326,14,text(fill:hard)[*Hard aperture*])
  #label(326,29,text(fill:accent)[*Optimal taper*])
  #label(326,44,[$s \/ (1+s)$])
]
#small[*Figure 1.* Limiting profiles at equal large cost. The hard aperture rises at $s=e$. The taper reaches half amplitude at $s=1$. The dashed line marks the jump.]

#pagebreak()
#set text(size:12.2pt)
#set par(leading:0.64em,spacing:0.96em)
== 5. Certifying the continuum of pupils
#strong[Angular tail.] The Poisson integral \[6\] bounds $abs(J_n \( z \)) lt.eq \( abs(z) \/ 2 \)^n \/ n !$ on the real axis. Drop the negative term and use Cauchy--Schwarz with $integral_0^1 w_(+)^2 d t = 1 \/ 12$. With $X = 5 \/ 2$, for $n = abs(m + 1) gt.eq 3$, $ sup_(norm(g) = 1) chevron.l g \, K_m g chevron.r lt.eq frac(10 X^n, 24 \( n + 1 \) \( n ! \)^2) < 1 \/ 20 . $ The bound decreases there. Only $m = - 3 \, - 2 \, - 1 \, 0 \, 1$ remain.

#strong[Radial truncation.] Put $x = pi^2 \/ 4$. For each sign let $n = n_sigma$, $psi_i = w_sigma q^(n + 2 i)$ and $l = n + i + j$. The Bessel series integrated in $u$ gives the coefficient of $psi_i ⊗ psi_j$ as $ C_(i j) = frac(2 sigma \( - 1 \)^(i + j) x^(l + 1), \( l + 1 \) i ! j ! \( n + i \) ! \( n + j \) !) . $ There are no terms joining opposite signs. Retain $0 lt.eq i \, j < N$. The first program uses $N = 22$, floors coefficients on mesh $10^(- 45)$, and bounds $pi$ by Machin's formula $16 arctan \( 1 \/ 5 \) - 4 arctan \( 1 \/ 239 \)$. The second takes $N = 23$, rounds to nearest on mesh $10^(- 48)$ and uses $4 \( arctan \( 1 \/ 2 \) + arctan \( 1 \/ 3 \) \)$. Both identities follow by tangent addition and the quadrant. Alternating sums give rational arguments within $10^(- 42)$ of $x$.

For $a_i = X^i \/ \( i ! \)^2$ each absolute coefficient on $\[ 0 \, X \]$ is at most $7 a_i a_j$, since $2 X^(n + 1) \/ \( \( n + 1 \) \( n ! \)^2 \) lt.eq 25 \/ 4$ for $0 lt.eq n lt.eq 4$. Its derivative is bounded by this majorant times $\( l + 1 \) \/ X$. The programs check $sum a_i < 6$, $sum i a_i < 10$ by geometric tails. Thus the derivative sum over both signs is below $10^5$. Counting both omitted indices, both signs and rounding, the operator error is below $ 4 dot.op 7 dot.op 6 sum_(i gt.eq N) a_i + 10^(- 37) + 2 N^2 thin 10^(- 45) < 10^(- 28) $ since each feature has norm at most one. The step ratio in the tail is bounded by $X \/ \( N + 1 \)^2$. Call either finite operator $K_m^0$.

=== Two routes to spectral separation
In the first program the combined feature Gram matrix $G$ comes from integrating $\( 1 - sigma t \) \( 1 - tau t \) \( 1 - t^2 \)^j \/ 4$ with the integer exponent given by half the total power of $q$. For clarity, if $V$ synthesizes features, then $K_m^0 = V C V^(*)$ and $G = V^(*) V$. In feature coordinates $V^(*) \( I \/ 20 - K_m^0 \) V = G \/ 20 - G C G$.

The two sets are independent. After removing the common power of $q$, an identity has form $\( 1 - t \) U \( t^2 \) + \( 1 + t \) Y \( t^2 \) = 0$. Its even and odd parts force both polynomials to vanish, and the powers within each sign are independent. Fraction-free elimination counts negative pivots of $G \/ 20 - G C G$ by signs of successive leading minors. In increasing sector order the counts are $0 \, 1 \, 0 \, 0 \, 0$. All pivots are nonzero. The orthogonal complement contributes only zero eigenvalues to $K_m^0$.

#pagebreak()
#set text(size:11.8pt)
== 6. Independent test and boundary constants
The second program expands in $q^p t^j$, $p in { 0 \, 1 }$ the parity of $m + 1$. It integrates monomials directly with weight $\( 1 - t^2 \)^p$. On every rival it proves $I \/ 20 - K_m^0$ positive definite. For $m = - 2$ it adds the orthogonal projector onto the trial vector below. This bounds the second eigenvalue by restriction to its orthogonal complement.

The positivity test scales the quadratic form by $10^140$, floors its entries and subtracts twice the dimension from each diagonal to cover rounding the form and projector. For pivot $a > 0$ with column $u$, subtract $floor.l u_i u_j \/ a floor.r$ from the remaining entries and subtract the remaining dimension from each diagonal. Each step gives a lower bound on the true Schur complement by the absolute row-sum norm. Positive pivots certify the original inequality by induction.

=== From a polynomial to the grazing trace
The file pupil.json supplies integers $p_j$ in ascending order, $0 lt.eq j lt.eq 45$. Write $v = q sum_j p_j t^j$ normalized to unit norm and let $A = 0.06098969681581735929600549684$. Both programs check $ norm(\( K_(- 2)^0 - A \) v) < 10^(- 27) \, #h(2em) sum_j abs(p_j) < 20 norm(q sum_j p_j t^j) . $ One uses feature overlaps and the other squares the residual polynomial directly. For example, before normalization let $u = q sum_j p_j t^j$, $z = V^(*) u$ and $y = C z$. The first test compares $y^(*) G y - 2 A z^(*) y + A^2 norm(u)^2$ with $10^(- 54) norm(u)^2$.

The spectral theorem places a true eigenvalue within $2 dot.op 10^(- 27)$ of $A$. By the previous gap estimates and norm perturbation it is the simple top value per helicity. All other values there are below $0.051$. Projection onto the remaining spectrum and sign choice give $norm(f - v) < 10^(- 24)$.

Here are the details needed because point evaluation is unbounded on $L^2$. On the whole interval $abs(f) \, abs(v) lt.eq 1000$. On $\[ 0 \, 1 \/ 2 \]$ their first derivatives are bounded by 1000 as well. For $v$ use the coefficient sum and degree. For $f$ use the integral equation, $abs(J_n) \, abs(J'_n) lt.eq 1$ by the Fourier integral, $abs(q') lt.eq 1 \/ sqrt(3)$ there, and $pi^2 \( 1 \/ 2 + pi \) \/ b < 1000$.

Averaging on $\[ 0 \, 10^(- 18) \]$ bounds $abs(f \( 0 \) - v \( 0 \))$ by $10^(- 15) + 2000 dot.op 10^(- 18)$. Since $2 < v \( 0 \) < 3$ by direct integration, replacing $f$ by $v$ changes $c$ by less than $10^(- 12)$. For $H$ split at $delta = 10^(- 17)$. The initial part of the error is at most $4 dot.op 10^6 delta$ by differentiation. The rest costs at most $ 2000 dot.op 10^(- 24) \/ sqrt(delta) + 10^(- 12) log \( 1 \/ delta \) $ by Cauchy--Schwarz. The total is below $10^(- 10)$. Integrating the squared trial polynomial after removing its constant term gives the finite part exactly. For the first program, the odd and even Taylor sums through orders 39 and 40 bracket $exp \( H \/ c - 1 \)$ at the appropriate endpoints. The second bounds the reciprocal with a positive series and geometric tail. Rational exponential bounds then give the prefactors in Theorem 1, completing the proof.

#pagebreak()
#set text(size:11.15pt)
#set par(leading:0.57em,spacing:0.83em)
== 7. Context and reproducibility
=== What changes at full aperture
Patel \[1\] solves the same signed-disk problem at a fixed cone bounded away from grazing. Its half-wave optimum is between 0.00134385988898 and 0.00134385988899. We use its angular convention and its Bessel expansion. Letting the cone reach the equator changes the winning sector and separates finite axial power from finite plane intensity. The loss under the latter constraint depends on the edge value and on the entire radial pupil through $H$.

Teuwen and Urbach \[2\] use a compact operator to optimize electric energy in a bounded region at given power. Their disk geometry and weighted power norm are especially relevant. Guo and coauthors \[3\] study local flow in structured vortex beams. Saari and Besieris \[4\] consider unidirectional fields and sign-separated flow measures. Sumaya-Martínez and Olmos-López \[5\] treat power through slits in a conducting array. Berry \[7\] studies local phase gradients. Kotlyar, Nalimov and Stafeev \[8\] study backflow at a vortex focus, and Stafeev and Kotlyar \[9\] examine ring apertures. The observable here is the signed integral over a fixed disk in free space, optimized over all forward angular spectra of both polarizations.

Screening of arXiv, Crossref and OpenAlex found no matching sharp constant or equal-cost law. Search coverage is incomplete and priority remains provisional. We make no claim about material detectors, evanescent illumination, other disk radii, or the number and location of intermediate aperture transitions.

=== Reproduction
Run both commands beside pupil.json using Python 3.10 or later.

```
python3 -O -B verify.py
python3 -O -B crosscheck.py
```

Both programs use only integer and rational arithmetic in the standard library. They share the trial coefficients, with separate kernel constructions, spectral tests and residual evaluations. Each must reject eight negative controls. The programs certify the numerical inequalities. The Maxwell reduction, limiting arguments and spectral implications are analytic proofs in this manuscript. No formal proof assistant is assumed.

AI tools assisted with research, programming and writing. A separate AI system independently reviewed the work. This preprint has not undergone journal peer review.

#set text(size:10pt)
#set par(leading:0.51em, spacing:0.78em)
=== References
\[1\] R. Patel. #emph[Sharp Maxwell Disk Backflow Bounds at NA 0.8]. Avon Labs (2026). DOI 10.5281/zenodo.25143776.

\[2\] J. Teuwen and H. P. Urbach. #emph[On Maximum Focused Electric Energy in Bounded Regions] (2018). arXiv 1801.02450, especially Eqs. 47--50.

\[3\] Guo et al.~#emph[Mechanisms and topological properties of the optical backflow in tightly focused cylindrical vector vortex beams]. Frontiers in Physics (2026). DOI 10.3389/fphy.2026.2015542.

\[4\] P. Saari and I. M. Besieris. #emph[Energy Backflow in Unidirectional Monochromatic and Space--Time Waves]. Photonics 11, 1129 (2024). DOI 10.3390/photonics11121129.

\[5\] J. Sumaya-Martínez and O. Olmos-López. #emph[Collective radiative eigenchannels in finite PEC slit arrays --- slit-integrated power backflow]. Journal of Optics 28, 105601 (2026). DOI 10.1088/2040-8986/aeacf7.

\[6\] NIST Digital Library of Mathematical Functions. Bessel series, recurrences, integral representations and large-argument expansions, §§10.2, 10.6, 10.9 and 10.17.

\[7\] M. V. Berry. #emph[Quantum backflow, negative kinetic energy, and optical retro-propagation]. J. Phys. A 43, 415302 (2010). DOI 10.1088/1751-8113/43/41/415302.

\[8\] V. V. Kotlyar, A. G. Nalimov and S. S. Stafeev. #emph[Energy backflow in the focus of an optical vortex]. Laser Physics 28 (2018). DOI 10.1088/1555-6611/aae02f.

\[9\] S. S. Stafeev and V. V. Kotlyar. #emph[Elongation of the area of energy backflow through the use of ring apertures]. Optics Communications 450, 67–71 (2019). DOI 10.1016/j.optcom.2019.05.057.
