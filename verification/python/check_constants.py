"""Finite arithmetic in parts I-III. Python 3. No analytic estimates are tested."""
from fractions import Fraction as F
from itertools import combinations, product
from math import factorial

def require(condition, label):
    if not condition:
        raise ArithmeticError(label)

def log_two_upper(n=35):
    # log 2 = 2 atanh(1/3), with a geometric majorant on the tail
    s = 2 * sum(F(1, (2*k+1)*3**(2*k+1)) for k in range(n))
    return s + F(2, (2*n+1)*3**(2*n+1)) * F(9, 8)

def polynomial_exp_lower(x):
    require(x>0, "Taylor argument")
    return sum(x**k/F(factorial(k)) for k in range(14))

def positive_part(x):
    return max(x, F())

log_two_hi = log_two_upper()
# Trapezoid rule for 1/x gives H_n - log n - 1/(2n) < EulerGamma.
gamma_lo = sum(F(1,j) for j in range(1,2049)) - 11*log_two_hi - F(1,4096)
eg_lo = polynomial_exp_lower(gamma_lo)
a_hi = F("0.56146")
require(eg_lo*a_hi>1, "exp(-gamma) upper")
mass = F(10,33)*F(21,11)*(F(1,50)-F(1,750))
require(mass==F(98,9075) and mass>F(".01079"), "I mass")
def margin(w):
    return F(".55") - a_hi*(1-2*w)
require(margin(F(".01079")) > F(".0006563"), "I branch")
require(margin(mass-F(".00058")) > F(".000015"), "I one-sided target")
print("I. mass", mass, "branch margin", margin(F(".01079")))
print("I. margin assuming E_plus/A <= .00058 before o(1)", margin(mass-F(".00058")))

require(F(".55")*eg_lo>F(".9795898"), "II sign threshold")
low = sum(map(F, [".539244", ".435779", ".002811"]))
require(low == F(".977834") and low < F(".9779"), "II layer sum")
require(F(1,65536)+(16*log_two_hi)**49/factorial(49) < F(".000016"), "II empty positions")
gap=F(".9795898")-F(".000016")-F(".9779")
require(gap==F(".0016738") and gap/2==F(".0008369"), "II overlap")
kappa=F(1,100*65536)
require(kappa*gap/4>F("0.000000000063"), "II row mass")
degree=2**38
require(27000000>4/kappa, "II row normalization")
fee=2*F(22,7)*27000000/degree
require(fee < F(".000618") and gap-fee-F(".00004")>F(".001"), "II smoothing")
require(4/F("3.14")*(1+19*log_two_hi)<19 and F(".001")/19>F(".000050"), "II polynomial")
print("II. rounded layer sum",low,"forced overlap",gap,"forced signed product",gap/2)
count=0
for x,b,y,z in product(range(-6,7), range(-6,7), range(-6,7), range(5)):
    u=abs(b)+z
    err=abs(x+b+y)
    den=abs(x)+u
    require((min(abs(x),abs(y)) if x*y<0 else 0)>=abs(x)-u-err, "II row 1")
    if den:
        require(F(-x*y,den)>=F(abs(x)-u,2)+F((abs(x)-u)**2,2*den)-err,"II row 2")
    require(min(u,abs(x))==u-positive_part(u-abs(x)), "I positive part")
    count+=1
print("I-II. finite row tests",count)
beta=F(".514")
require(F(1,2)<beta<F(17,33) and (15*beta-8)/8<0,"III exponent")
centers=[F(j,100) for j in (18,19,20,21,22)]
axes={F(1,3),F(2,3),*centers}
for x,y in combinations(centers,2):
    r=(1-x-y)/2
    axes.update([r,1-r,1-x-y,1-x-r])
for x in centers:
    r=(1-x)/3
    axes.update([1-x,r,1-r,1-x-r])
distance=min(abs(p-beta) for p in axes)
require(distance==F(".001") and distance>F(".0003"),"III support distance")
print("III. tested centers, min exponent gap",distance)
print("PASS. Finite checks only.")
