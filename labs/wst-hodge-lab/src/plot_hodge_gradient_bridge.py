#!/usr/bin/env python3
"""Real-patch visualization; not certified geometry or a proof."""
import argparse,json
from pathlib import Path
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

def plot(source,out):
    j=json.loads(source.read_text())
    T=np.array(next(r for r in j["rows"] if r["degree_index"]==114)["slices"][1]["table"],dtype=float)
    xx,yy=np.meshgrid(np.linspace(0,.22,65),np.linspace(0,.22,65))
    norm=np.sqrt(T[0,0])
    G=sum(T[i,j]*xx**i*yy**j for i in range(5) for j in range(5));zz=np.sqrt(G)/norm
    fig=plt.figure(figsize=(13,6.1),facecolor="white")
    fig.subplots_adjust(left=.025,right=.94,bottom=.12,top=.86,wspace=.18)
    a=fig.add_subplot(121,projection="3d");b=fig.add_subplot(122,projection="3d")
    a.plot_surface(xx,yy,zz,cmap="viridis",alpha=.86,linewidth=0)
    for x in [.03,.10,.17]:
        for y in [.03,.10,.17]:
            g=sum(T[i,j]*x**i*y**j for i in range(5) for j in range(5))
            gx=sum(i*T[i,j]*x**(i-1)*y**j for i in range(1,5) for j in range(5))
            gy=sum(j*T[i,j]*x**i*y**(j-1) for i in range(5) for j in range(1,5))
            z=np.sqrt(g)/norm
            dx=gx/(2*np.sqrt(g)*norm);dy=gy/(2*np.sqrt(g)*norm)
            sx=min(.025,1.5/max(abs(dx),1e-12));sy=min(.025,1.5/max(abs(dy),1e-12))
            a.quiver(x,y,z,sx,0,sx*dx,color="#f7b733",arrow_length_ratio=.25)
            a.quiver(x,y,z,0,sy,sy*dy,color="#b72f4e",arrow_length_ratio=.25)
    a.set(xlabel="x",ylabel="y",zlabel="w / √G(0,0)",title="Kalmár degree 114: algebraic leaf")
    x,z=np.meshgrid(np.linspace(-1,1,65),np.linspace(-1,1,65));y=np.exp(x)
    b.plot_surface(x,y,z,cmap="magma",alpha=.78,linewidth=0)
    for X in [-.7,0,.7]:
        for Z in [-.7,0,.7]:
            b.quiver(X,np.exp(X),Z,.23,.23*np.exp(X),0,color="#31618d",arrow_length_ratio=.25)
            b.quiver(X,np.exp(X),Z,0,0,.3,color="#489b84",arrow_length_ratio=.25)
    b.set(xlabel="X",ylabel="Y",zlabel="Z",title="Poisson counterexample: transcendental leaf")
    a.view_init(26,-55);b.view_init(25,-60)
    fig.suptitle("Tensor × gradient: identical local rank, different global algebraicity",fontsize=15,fontweight="bold")
    fig.text(.5,.035,"Real patches only. Left: w² = G(x,y). Right: Y = exp(X), Z free. Arrows show tangent directions.",ha="center",fontsize=9)
    fig.savefig(out,dpi=150,bbox_inches="tight");plt.close(fig)

if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__);p.add_argument("--input",type=Path,required=True);p.add_argument("--out",type=Path,required=True);a=p.parse_args();plot(a.input,a.out)
