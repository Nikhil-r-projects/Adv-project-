import pickle, matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.patches import FancyBboxPatch, FancyArrowPatch, Polygon
plt.rcParams['font.family'] = 'Inter'
INK='#1f2933'; ACC='#0f766e'; GRID='#e4e7eb'
import sys, os
from vcdparse import parse
HERE=os.path.dirname(os.path.abspath(__file__))
VCD=sys.argv[1] if len(sys.argv)>1 else os.path.join(HERE,'..','..','ntt_core.vcd')
IDS=list('*1$#')+['@','G','C','B','?',';','=','<','I','A','K','J','0','+']
tr=parse(VCD,IDS)
OUT=os.path.join(HERE,'figures')+'/'
def val_at(i, t):
    v='x'
    for tt,vv in tr[i]:
        if tt<=t: v=vv
        else: break
    return v
def segs(i, t0, t1):
    pts=[(t0,val_at(i,t0))]+[(t,v) for t,v in tr[i] if t0<t<t1]
    out=[]
    for k,(t,v) in enumerate(pts):
        te = pts[k+1][0] if k+1<len(pts) else t1
        out.append((t,te,v))
    return out
def fmt(v):
    try: return str(int(v,2))
    except: return v
def wave(sigs, t0, t1, fname, tunit=1000, title=None, figw=7.2, rowh=0.36, xlabel='Time (ns)', minlab=0):
    fig, ax = plt.subplots(figsize=(figw, rowh*len(sigs)+0.7))
    n=len(sigs)
    for r,(name,i,kind) in enumerate(sigs):
        y=n-1-r; lo=y+0.15; hi=y+0.75
        ax.text(t0/tunit - (t1-t0)/tunit*0.01, y+0.45, name, ha='right', va='center', fontsize=8,color=INK)
        prev=None
        for (a,b,v) in segs(i,t0,t1):
            A=a/tunit; B=b/tunit
            if kind=='bit' and v==prev: 
                yy = hi if v=='1' else lo; ax.plot([A,B],[yy,yy],color=ACC,lw=1.1); continue
            if kind!='bit' and v==prev and prev is not None:
                pass
            prev=v
            if kind=='bit':
                yy = hi if v=='1' else lo
                ax.plot([A,B],[yy,yy],color=ACC,lw=1.1)
                ax.plot([A,A],[lo,hi],color=ACC,lw=1.1) if a>t0 else None
            else:
                d=(t1-t0)/tunit*0.004
                poly=[(A,(lo+hi)/2),(A+d,hi),(B-d,hi),(B,(lo+hi)/2),(B-d,lo),(A+d,lo)]
                ax.add_patch(Polygon(poly,closed=True,fill=True,ec=INK,lw=0.7,fc='#f0fdfa'))
                if (B-A) > minlab:
                    ax.text((A+B)/2,(lo+hi)/2,fmt(v),ha='center',va='center',fontsize=6.5,color=INK)
    ax.set_xlim(t0/tunit, t1/tunit); ax.set_ylim(-0.1,n)
    ax.set_yticks([]); 
    for s in ['left','right','top']: ax.spines[s].set_visible(False)
    ax.spines['bottom'].set_color('#9aa5b1')
    ax.tick_params(axis='x',labelsize=8); ax.set_xlabel(xlabel,fontsize=9)
    ax.grid(axis='x',color=GRID,lw=0.5)
    plt.subplots_adjust(left=0.17,right=0.98,top=0.97,bottom=0.55/(rowh*n+0.7))
    fig.savefig(OUT+fname,dpi=250,transparent=False,facecolor='white'); plt.close(fig)

# Zoom: first 4 butterflies of vector 3 (linear ramp), start at 133355 ns
S=133355000
z0=S-15000; z1=S+15000+4*30000
wave([('clk','*','bit'),('start','1','bit'),('busy','$','bit'),('stage','@','bus'),('bfly_cnt','G','bus'),
      ('mem_addr_a','C','bus'),('mem_addr_b','B','bus'),('twiddle_addr','?','bus'),('zeta','; ','bus') if False else ('zeta',';','bus'),
      ('rdata_a','=','bus'),('rdata_b','<','bus'),('valid_out','I','bit'),('mem_we','A','bit'),('a_out','K','bus'),('b_out','J','bus')],
     z0,z1,'wave_zoom.png', minlab=6)
# Overview: whole transform
o0=S-60000; o1=S+3585*10000+80000
wave([('start','1','bit'),('busy','$','bit'),('stage','@','bus'),('done','#','bit')], o0,o1,'wave_full.png',
     tunit=1e6, xlabel='Time (µs)', rowh=0.42, minlab=1.5)
# End of transform zoom
e0=S+3585*10000-70000; e1=S+3585*10000+40000
wave([('clk','*','bit'),('busy','$','bit'),('stage','@','bus'),('bfly_cnt','G','bus'),('mem_we','A','bit'),('done','#','bit')],e0,e1,'wave_end.png',rowh=0.38,minlab=4)
