import matplotlib; matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.patches import FancyBboxPatch, Circle
plt.rcParams['font.family']='Inter'
import os
OUT=os.path.join(os.path.dirname(os.path.abspath(__file__)),'figures')+'/'
INK='#1f2933'; ACC='#0f766e'; FILL='#f0fdfa'
def box(ax,x,y,w,h,t,fs=7.6,bold=False):
    ax.add_patch(FancyBboxPatch((x,y),w,h,boxstyle='round,pad=0,rounding_size=0.12',fc=FILL,ec=ACC,lw=1.1))
    ax.text(x+w/2,y+h/2,t,ha='center',va='center',fontsize=fs,fontweight='bold' if bold else 'normal',color=INK)
def arr(ax,x1,y1,x2,y2,t=None,tx=0,ty=0.12,fs=7.5,ha='center'):
    ax.annotate('',xy=(x2,y2),xytext=(x1,y1),arrowprops=dict(arrowstyle='-|>',lw=0.9,color=INK,mutation_scale=9))
    if t: ax.text((x1+x2)/2+tx,(y1+y2)/2+ty,t,ha=ha,va='bottom',fontsize=fs,style='italic')
fig,ax=plt.subplots(figsize=(8.8,4.77)); ax.set_xlim(-1.2,14.4); ax.set_ylim(0,7.8); ax.axis('off')
# outer core
ax.add_patch(plt.Rectangle((2.2,0.3),10.3,7.2,fill=False,lw=0.9,ls=(0,(4,3)),ec='#9aa5b1'))
ax.text(2.35,7.2,'ntt_core',fontsize=8.5,fontweight='bold',va='center',color=ACC)
box(ax,3.0,5.3,3.0,1.3,'Host port mux\n(load / read vs\ncontroller)')
box(ax,7.0,5.0,2.6,1.9,'ntt_memory\n256 × 12-bit\ntrue dual-port\n(1 × RAMB18E1)')
box(ax,10.3,5.2,1.9,1.5,'butterfly\nCT (NTT) /\nGS (INTT)')
box(ax,3.0,1.0,3.0,2.0,'ntt_controller\n5-state FSM\nIDLE, READ, CALC,\nWRITE, DONE\n+ address generator')
box(ax,7.75,1.4,2.2,1.3,'twiddle_rom\n128 × 12-bit\nζ = 17^BitRev7(k)',fs=7.5)
box(ax,10.4,1.3,1.8,1.5,'ζ select\n(1652 on last\nINTT stage)',fs=7.5)
# host io
for i,(t,y) in enumerate([('load_valid, load_addr,\nload_data',6.3),('read_addr',5.5)]):
    arr(ax,-1.1,y,3.0,y); ax.text(-1.1,y+0.08,t,fontsize=6.8,va='bottom')
arr(ax,3.0,4.9,-1.1,4.9); ax.text(-1.1,4.98,'read_data, load_ready',fontsize=6.8,va='bottom')
for t,y in [('start, inverse',2.6),('rst, clk',2.0)]:
    arr(ax,-1.1,y,3.0,y); ax.text(-1.1,y+0.08,t,fontsize=6.8,va='bottom')
arr(ax,3.0,1.3,-1.1,1.3); ax.text(-1.1,1.38,'busy, done',fontsize=6.8,va='bottom')
arr(ax,6.0,5.95,7.0,5.95)
# mem -> butterfly
arr(ax,9.6,6.35,10.3,6.35,'a, b',ty=0.05)
arr(ax,10.3,5.55,9.6,5.55,"a', b'",ty=-0.35)
# controller -> mem addresses
arr(ax,4.5,3.0,4.5,5.3,'addr_a, addr_b, we',tx=-0.08,ha='right',ty=0,fs=7)
arr(ax,6.0,2.05,7.75,2.05,'twiddle_addr',ty=0.05,fs=7)
arr(ax,9.95,2.05,10.4,2.05,'ζ',ty=0.05)
arr(ax,11.7,2.8,11.7,5.2,'zeta_in',tx=0.08,ha='left',ty=0.15,fs=7)
# controller -> butterfly valid
ax.plot([5.2,5.2,10.8],[3.0,4.1,4.1],color=INK,lw=0.9)
arr(ax,10.8,4.1,10.8,5.2)
ax.text(6.4,4.15,'bfly_valid_in, mode, scale_en',fontsize=6.8,style='italic',va='bottom')
ax.plot([12.2,12.8,12.8],[5.6,5.6,3.6],color=INK,lw=0.9)
ax.plot([12.8,5.6],[3.6,3.6],color=INK,lw=0.9)
arr(ax,5.6,3.6,5.6,3.0)
ax.text(12.85,4.5,'valid_out',fontsize=6.8,style='italic',rotation=90,va='center')
fig.savefig(OUT+'block.png',dpi=250,bbox_inches='tight'); plt.close(fig)

# FSM diagram
fig,ax=plt.subplots(figsize=(7.6,3.0)); ax.set_xlim(0,13); ax.set_ylim(-0.5,5); ax.axis('off'); ax.set_aspect('equal')
pos={'IDLE':(1.3,2.5),'READ':(4.4,2.5),'CALC':(7.4,2.5),'WRITE':(10.6,2.5),'DONE':(10.6,0.6)}
for k,(x,y) in pos.items():
    ax.add_patch(Circle((x,y),0.75,fc=FILL,ec=ACC,lw=1.2)); ax.text(x,y,k,ha='center',va='center',fontsize=8.5,fontweight='bold',color=INK)
def a2(p,q,t,rad=0.0,ty=0.1,tx=0):
    ax.annotate('',xy=q,xytext=p,arrowprops=dict(arrowstyle='-|>',lw=0.9,color=INK,connectionstyle=f'arc3,rad={rad}',mutation_scale=9))
    if t: ax.text((p[0]+q[0])/2+tx,(p[1]+q[1])/2+ty,t,ha='center',va='bottom',fontsize=6.8,style='italic')
a2((2.05,2.5),(3.65,2.5),'start = 1')
a2((5.15,2.5),(6.65,2.5),'')
a2((8.15,2.5),(9.85,2.5),'valid_out = 1')
a2((10.1,3.1),(4.9,3.1),'more butterflies or stages',rad=0.35,ty=1.05)
a2((10.6,1.75),(10.6,1.35),'')
ax.text(10.75,1.48,'bfly = 127 and stage = 6',fontsize=6.8,style='italic',va='center')
a2((9.85,0.6),(1.6,1.78),'1-cycle done pulse',rad=-0.15,ty=-1.25)
ax.annotate('',xy=(0.75,3.0),xytext=(0.35,3.6),arrowprops=dict(arrowstyle='-|>',lw=0.9,color=INK,connectionstyle='arc3,rad=-0.9',mutation_scale=8))
ax.text(0.2,3.75,'start = 0',fontsize=6.8,style='italic')
fig.savefig(OUT+'fsm.png',dpi=250,bbox_inches='tight'); plt.close(fig)
