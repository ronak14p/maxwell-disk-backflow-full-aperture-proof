"""Monomial kernel, direct polynomial integration and rounded Schur bounds."""
from fractions import Fraction as Q
import json
from math import lcm
from pathlib import Path

def require(ok, reason):
    if not ok:
        raise ArithmeticError(reason)

def control(expected, function, *args):
    try:
        function(*args)
    except ArithmeticError as exc:
        if exc.args == (expected,):
            print("REJECT",expected)
            return
        raise
    raise RuntimeError("negative control failure")

def convolution(p,q):
    out = [0]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q):
            out[i+j] += a*b
    return out

def integral(p):
    return sum(Q(a,k) for k,a in enumerate(p,1))

def xvalue():
    lo = sum(Q((-1)**i, (2*i+1)*j**(2*i+1)) for i in range(90) for j in (2,3))
    hi = lo + Q(2,181*2**181)
    y = Q(round(4*lo**2*10**46),10**46)
    require(2 < y < Q(5,2) and max(abs(4*z*z-y) for z in (lo,hi)) < Q(1,10**42),"angle")
    return y

terms = 23
scale = 10**48
a0 = Q(6098969681581735929600549684,10**29)
def remainder(n):
    b,total,weighted = Q(1),0,0
    for i in range(n):
        total += b
        weighted += i*b
        b *= Q(5,2*(i+1)**2)
    require(5 < (n+1)**2 and total+2*b < 6 and weighted+2*b*(n+1) < 10, "majorant")
    top = Q(5)
    for k in range(5):
        require(top < 7, "scalar coefficient")
        top *= Q(5,2*(k+1)*(k+2))
    require(14*(5*36+120) < 10**5, "polynomial derivative")
    require(4*7*6*2*b+Q(10**5,10**42)+Q(2*n**2,scale) < Q(1,10**28),"truncation")

def far(first):
    u = Q(5,12)
    for j in range(1,first+1):
        u *= Q(5,2*j*(j+1))
    require(u < Q(1,20),"far modes")

def kernel(m,x):
    p = (m+1)%2
    dim = 2*terms + max(abs(m+1),abs(m-1))-p
    C = [[0]*dim for _ in range(dim)]
    for s in (-1,1):
        n = abs(m+s)
        u = [1,-s]
        for _ in range(n//2):
            u = convolution(u,[1,0,-1])
        z = Q(1)
        for j in range(1,n+1):
            z /= j
        table = []
        for j in range(terms):
            table.append((z,u))
            u = convolution(u,[1,0,-1])
            z *= -x/((j+1)*(j+n+1))
        for i,(a,r) in enumerate(table):
            for j,(b,t) in enumerate(table):
                # Multiply the two (1-s*t) factors after rounding the w coefficient.
                k = round(2*s*scale*x**(n+1)*a*b/(n+i+j+1))
                for h,d in enumerate(r):
                    row = C[h]
                    for l,e in enumerate(t):
                        row[l] += k*d*e
    D = lcm(*range(1,2*dim+3))
    M = [[D//(i+j+1)-p*(D//(i+j+3)) for i in range(dim)] for j in range(dim)]
    return C,M,4*scale,D

def mv(H,w):
    return [sum(a*b for a,b in zip(row,w,strict=True)) for row in H]

def positive(H):
    # Each step replaces a Schur complement by a smaller matrix.
    while H:
        lead = H.pop()
        pivot = lead.pop()
        if pivot <= 0:
            return False
        for i,row in enumerate(H):
            row.pop()
            for j,z in enumerate(lead):
                row[j] -= lead[i]*z//pivot
            row[i] -= len(H)
    return True

def below(K,w=None):
    C,M,U,D = K
    Z = 10**140
    # Z times the quadratic form of I/20-K, optionally plus the trial projector.
    B = [mv(M,mv(C,col)) for col in M]
    denom = 20*U*D*D
    R = [[Z*(D*U*t-20*u)//denom for t,u in zip(row,b)] for row,b in zip(M,B)]
    if w is not None:
        v = mv(M,w)
        d = D*sum(x*y for x,y in zip(w,v))
        for i,r in enumerate(R):
            for j,q in enumerate(v):
                r[j] += Z*v[i]*q//d
    for i,row in enumerate(R):
        row[i] -= 2*len(R)
    require(R==list(map(list,zip(*R))),"symmetric form")
    return positive(R)

def trial(K,w):
    C,M,U,D = K
    require(len(w)==len(C) and all(type(t) is int for t in w),"input")
    squared = convolution(convolution(w,w),[1,0,-1])
    norm = integral(squared)
    require(sum(abs(a) for a in w)**2 < 400*norm, "coefficients")
    y = mv(C,mv(M,w))
    err = [Q(z,U*D)-a0*b for z,b in zip(y,w)]
    e2 = integral(convolution(convolution(err,err),[1,0,-1]))
    require(0 <= e2 < norm/10**54, "vector")
    require(w[0]>0 and 4*norm<squared[0]<9*norm,"orientation")
    return Q(squared[0],norm),integral(squared[1:])/norm

def invexp(x):
    require(0 < x < 3,"exponential")
    t = Q(1)
    total = t
    for j in range(1,43):
        t *= x/j
        total += t
    return 1/(total+t),1/total

def certify(c,h,lo=Q("0.06098969681581735929600549"),hi=Q("0.06098969681581735929600550")):
    require(min(a0-lo,hi-a0) > Q(2,10**27),"value")
    require(lo>Q(6,100) and Q(4,10**27)/(lo-Q(51,1000))<Q(1,10**24), "gap")
    require(45/lo<1000 and 46*20<1000,"derivatives")
    require(7*(Q(1,10**15)+Q(2,10**15)) < Q(1,10**12),"trace error")
    # log(10)<3 since exp(3)>1+3+9/2+27/6. Use sqrt(delta)>10^-9.
    require(Q(4,10**11)+Q(2,10**12)+Q(51,10**12)<Q(1,10**10),"moment error")
    require(abs(c-Q("4.12973302091"))+Q(1,10**12) < Q(1,10**11),"boundary")
    require(abs(h+Q("7.7896703865"))+Q(1,10**10) < Q(5,10**10),"renormalization")
    for s,x in [(-1,lo),(1,hi)]:
        u,v = c+Q(s,10**12),h+Q(s,10**10)
        require(Q(".25187116487") < u*x < Q(".25187116488"),"cutoff")
        for k in invexp(1-v/u):
            require(Q(".01405076769") < k*u*x < Q(".01405076770"),"budget")

def main():
    x = xvalue()
    remainder(terms)
    far(3)
    data = json.loads(Path(__file__).with_name("pupil.json").read_text())
    require(len(data)==46,"length")
    v = data+[0,0]
    K = kernel(-2,x)
    c,h = trial(K,v)
    certify(c,h)
    def dominance(m):
        require(below(K,v if m==-2 else None),"projector")
    dominance(-2)
    print("m -2 trial residual and penalized bound PASS")
    for m in (0,1,-1,-3):
        require(below(kernel(m,x)),"rival")
        print("m",m,"below 1/20 PASS")
    control("far modes",far,2)
    control("truncation",remainder,15)
    control("projector",dominance,-3)
    control("vector",trial,K,[1]+[0]*(len(v)-1))
    control("value",certify,c,h,Q(".061"))
    control("value",certify,c,h,0,Q(".0609"))
    control("boundary",certify,c+1,h)
    control("renormalization",certify,c,-h)
    print("0.25187116487 < cutoff coefficient < 0.25187116488")
    print("0.01405076769 < budget prefactor < 0.01405076770")
    print("PASS monomial Schur bounds, pupil residual, sharp constants, 8 controls")
if __name__=="__main__":
    main()
