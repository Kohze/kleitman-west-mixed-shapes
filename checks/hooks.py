"""Count actual exchanges for small diagrams and certify numerical gaps for single-axis fillings."""
from math import comb
from fractions import Fraction as F
from collections import Counter
from itertools import combinations
from pathlib import Path
import json
if not __debug__:
    raise SystemExit("Enable assertions")


def score(words):
    c=Counter(w-{i} for w in words for i in w)
    return sum(a*(a-1)//2 for a in c.values())


def actual(k,d,j,shape,partial):
    r=j+2
    inner=set(frozenset(v) for v in combinations(range(1,k+1),r))
    add=set()
    predicted=0
    for a,z in enumerate(shape,1):
        for i in range(1,z+1):
            X=[frozenset(s) for s in combinations(range(a+1,k+i),j)]
            if partial==(a,i):
                X=X[:len(X)//2]
            add.update(s|{a,k+i} for s in X)
            predicted+=score(X)+((j+1)*(a-1)+i-1)*len(X)
    assert score(inner|add)-score(inner)-(k-r+1)*len(add)==predicted
    assert score(add)-(k-r+1)*sum(sum(t>k for t in s)>1 for s in add)==predicted


def small():
    n=0
    for j in (2,3):
        for k in range(j+2,j+6):
            for d in (1,2,3):
                for cols in combinations(range(k-j+d),d):
                    heights=sorted([u-i for i,u in enumerate(cols)],reverse=True)
                    shape=[sum(h>=a for h in heights) for a in range(1,k-j+1)]+[0]
                    actual(k,d,j,shape,None)
                    n+=1
                    for a in range(1,len(shape)):
                        if shape[a-1]>shape[a]:
                            actual(k,d,j,shape,(a,shape[a-1]))
                            n+=1
    return n


def hook(k,p,j):
    assert p%2==1
    arm=(p+1)//2
    size=excess=0
    for i in range(arm):
        for sign in ([1,-1] if i else [1]):
            u=comb(k-1+sign*i,j)
            size+=u
            excess+=(j+2)*i*u
    return size,excess


def axis(k,p,j,sign,y):
    # The spectral gap of J(w,j) is w. On the final cell use the
    # resulting lower bound w*x*(1-x/N) for its edge boundary.
    bound=F(0)
    for i in range(p+2):
        w=k-1+sign*i
        v=comb(w,j)
        if y>=v:
            bound+=(j+2)*i*v
            y-=v
        else:
            bound+=(j+2)*i*y-F(w*y*(v-y),v)
            return bound
    raise AssertionError("not enough cells")


def gap(k,p,j):
    y,e=hook(k,p,j)
    a=axis(k,p,j,-1,y)
    b=axis(k,p,j,1,y)
    s=comb(k-1,j)
    def scaled(v):
        return v*10**6//(s*p*p)
    return [j+2,p,k,y,scaled(e),scaled(a),scaled(b),int((e-max(a,b))//2)]


if __name__=="__main__":
    gaps=[gap(p**3,p,j) for j in range(2,7) for p in (9,17,33,65,129)]
    assert all((row[7]>0)==(row[0]>=5) for row in gaps)
    ans=dict(tests=small(),comparisons=gaps)
    path=Path(__file__).resolve().parents[1]/"evidence"/"hooks.json"
    if path.exists():
        assert json.loads(path.read_bytes())==ans
    else:
        path.write_text(json.dumps(ans,indent=2)+"\n",encoding="ascii")
    print(ans["tests"])
    for r,p,k,y,x,a,b,g in gaps:
        print(r,p,x,a,b,g>0)
