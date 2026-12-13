"""Exact Bessel-feature certificate. Run from any directory with Python >= 3.10."""
from fractions import Fraction as F
from math import factorial as fac, comb, lcm
from pathlib import Path
import json

def check(ok, name):
    if not ok:
        raise ValueError(name)

def reject(name, test):
    try:
        test()
    except ValueError as e:
        if str(e) == name:
            print("REJECT", name)
            return
        raise
    raise RuntimeError("accepted negative control " + name)

N, S, X = 22, 10**45, F(5, 2)
A = F("0.06098969681581735929600549684")
E = F(1, 10**28)
L = 4*lcm(*range(1, 110))
def atan(q):
    z = sum(F((-1)**i, (2*i+1)*q**(2*i+1)) for i in range(40))
    return z, z + F(1, 81*q**81)

def point():
    a,b = atan(5)
    c,d = atan(239)
    lo,hi = (16*a-4*d)**2/4, (16*b-4*c)**2/4
    x = F(lo*S//1, S)
    check(2 < x <= lo < hi < X and hi-x < F(1,10**42), "pi")
    return x

def accuracy(n):
    b = [X**i/fac(i)**2 for i in range(n+1)]
    r = X/(n+1)**2
    tail = b[n]/(1-r)
    check(sum(b[:-1])+tail < 6 and
          sum(i*z for i,z in enumerate(b[:-1]))+tail*(n+r/(1-r)) < 10, "series")
    # Terms, derivative in x, and entrywise flooring.
    check(all(2*X**(k+1)/((k+1)*fac(k)**2) < 7 for k in range(5)), "coefficient")
    check(2*7*(5*6**2+2*6*10)/X < 10**5, "derivative")
    check(4*7*6*6*tail + F(10**5,10**42) + F(2*n*n,S) < E, "tail")

def angular(n):
    check(F(10,12)*X**n/(2*(n+1)*fac(n)**2) < F(1,20), "angular")

def dot(a,b):
    return sum(i*j for i,j in zip(a,b,strict=True))

def exact_div(n,d):
    q,r = divmod(n,d)
    check(r==0,"inexact moment")
    return q

def inertia(H):
    # Bareiss on leading principal minors of a symmetric integer array.
    prev, negatives = 1, 0
    for k,row in enumerate(H):
        pivot = row[k]
        check(pivot != 0, "zero pivot")
        negatives += (prev*pivot < 0)
        for i in range(k+1,len(H)):
            r = H[i]
            for j in range(i,len(H)):
                t,rem = divmod(pivot*r[j]-row[i]*row[j], prev)
                check(rem == 0, "Bareiss")
                r[j] = t
        prev = pivot
    return negatives

def build(m,x):
    labels = [(s,abs(m+s),i) for s in (1,-1) for i in range(N)]
    def moment(s,n,i,t,k,j):
        a = (n+k)//2+i+j
        return exact_div(sum((-1)**z*comb(a,z)*(L//(2*z+1) - (s+t)*(L//(2*z+2))
                    + s*t*(L//(2*z+3))) for z in range(a+1)),4)
    def coeff(s,n,i,t,k,j):
        if s != t:
            return 0
        d = n+i+j
        return 2*s*(-1)**(i+j)*x**(d+1)*S//((d+1)*fac(i)*fac(j)*fac(i+n)*fac(j+n))
    G = [[moment(*u,*v) for v in labels] for u in labels]
    C = [[coeff(*u,*v) for v in labels] for u in labels]
    CG = [[dot(row,col) for col in G] for row in C]
    H = [[S*L*g-20*dot(row,col) for g,col in zip(row,zip(*CG))] for row in G]
    check(all(row==list(col) for row,col in zip(H,zip(*H))), "symmetry")
    return inertia(H),labels,G,C

def pupil(P,labels,G,C):
    check(len(P)==46 and all(type(x) is int for x in P), "pupil format")
    v2 = sum(a*b*(L//(i+j+1)-L//(i+j+3))
             for i,a in enumerate(P) for j,b in enumerate(P))
    check(v2>0 and sum(map(abs,P))**2*L < 20**2*v2, "size")
    def overlap(s,n,i):
        k = i+(n+1)//2
        return exact_div(sum(p*(-1)**r*comb(k,r)*(L//(j+2*r+1)-s*(L//(j+2*r+2)))
                   for j,p in enumerate(P) for r in range(k+1)),2)
    b = [overlap(*u) for u in labels]
    y = [dot(row,b) for row in C]
    res2 = F(dot(y,[dot(row,y) for row in G]), (S*L)**2*v2) - 2*A*F(dot(y,b),S*L*v2)+A*A
    check(0 <= res2 < F(1,10**54), "residual")
    c = F(P[0]**2*L,v2)
    check(P[0]>0 and 4<c<9, "orientation")
    h = F(sum(a*b*((L//(i+j) if i+j else 0)-L//(i+j+2))
              for i,a in enumerate(P) for j,b in enumerate(P)),v2)
    return c,h

def bounds(c,h,lower=F("0.06098969681581735929600549"), upper=F("0.06098969681581735929600550")):
    check(lower < A-2*10*E < A+2*10*E < upper, "optimum")
    check(2*10*E*2/(lower-F("0.051")) < F(1,10**24), "angle")
    check(F(10)*(F(1,2)+4)/lower < 1000 and 46*20 < 1000, "regularity")
    trace = F(1,10**15)+F(2000,10**18)
    check(trace*(6+trace) < F(1,10**12), "edge error")
    # log(10) < 5/2 by the positive exponential series. sqrt(10^-17)>3*10^-9.
    check(sum(F(5,2)**i/fac(i) for i in range(6))>10, "log")
    check(F(4*10**6,10**17)+F(2000,3*10**15)+F(17*5,2*10**12) < F(1,10**10), "integral error")
    a,b = c-F(1,10**12),c+F(1,10**12)
    j,k = h-F(1,10**10),h+F(1,10**10)
    check(F("4.12973302090") < a < b < F("4.12973302092"), "trace")
    check(F("-7.789670387") < j < k < F("-7.789670386"), "finite part")
    def ex(z,n):
        check(-3 < z < 0, "argument")
        return sum(z**i/fac(i) for i in range(n+1))
    check(F("0.25187116487") < lower*a < upper*b < F("0.25187116488"), "slope")
    check(F("0.01405076769") < lower*a*ex(j/a-1,39) <
          upper*b*ex(k/b-1,40) < F("0.01405076770"), "prefactor")

def main():
    accuracy(N)
    angular(3)
    x = point()
    counts = {}
    for m in range(-3,2):
        counts[m],labels,G,C = build(m,x)
        if m == -2:
            data = labels,G,C
        print("m",m,"above 1/20",counts[m])
    def winner(m):
        check(counts == {i:int(i==m) for i in range(-3,2)}, "winner")
    winner(-2)
    P = json.loads(Path(__file__).with_name("pupil.json").read_text())
    c,h = pupil(P,*data)
    bounds(c,h)
    reject("angular",lambda:angular(2))
    reject("tail",lambda:accuracy(15))
    reject("winner",lambda:winner(-3))
    reject("residual",lambda:pupil([P[0]]+[0]*45,*data))
    reject("optimum",lambda:bounds(c,h,lower=F("0.061")))
    reject("optimum",lambda:bounds(c,h,upper=F("0.0609")))
    reject("trace",lambda:bounds(c+1,h))
    reject("finite part",lambda:bounds(c,-h))
    print("0.06098969681581735929600549 < b < 0.06098969681581735929600550")
    print("4.12973302090 < c < 4.12973302092")
    print("-7.789670387 < H < -7.789670386")
    print("PASS feature inertia, pupil residual, trace, finite part, sharp constants, 8 controls")
if __name__=="__main__":
    main()
