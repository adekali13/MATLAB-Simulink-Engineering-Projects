"""Independent numerical reference and figures; does not execute MATLAB or SLX."""
from pathlib import Path
import numpy as np
from scipy.linalg import expm
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.ticker import MaxNLocator

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "docs"
OUT.mkdir(exist_ok=True)
BLUE, GREEN, PURPLE, INK = "#2263a5", "#13847b", "#9262ac", "#152536"
plt.rcParams.update({"font.size": 10, "axes.spines.top": False,
                     "axes.spines.right": False, "axes.labelcolor": INK,
                     "text.color": INK, "figure.facecolor": "white",
                     "axes.titleweight": "bold", "grid.alpha": .18})

def motor():
    # Exact zero-order-hold discretization of the coupled linear plant.
    # The MATLAB demo uses forward Euler instead.
    dt = 2e-5
    t = np.arange(30001)*dt
    resistance, inductance, inertia, friction, constant = 2, .0052, .00015, .001, .1
    A = np.array([[-resistance/inductance, -constant/inductance],
                  [constant/inertia, -friction/inertia]])
    B = np.array([[1/inductance, 0], [0, -1/inertia]])
    aug = np.block([[A,B],[np.zeros((2,4))]])
    D = expm(aug*dt)
    Ad, Bd = D[:2,:2], D[:2,2:]
    ref = np.where(t<.02,0,np.where(t<.35,100,-80))
    load = np.where((t>=.15)&(t<.30),1.6,0)
    state=np.zeros((len(t),2))
    iref=np.zeros(len(t)); voltage=np.zeros(len(t))
    integrator=0.; relay=0.
    for k in range(len(t)-1):
        err=ref[k]-state[k,1]
        raw=1.2*err+integrator
        iref[k]=np.clip(raw,-20,20)
        if abs(raw)<=20 or (raw>20 and err<0) or (raw< -20 and err>0):
            integrator+=300*dt*err
        err_i=iref[k]-state[k,0]
        if err_i>=.5: relay=60.
        elif err_i<=-.5: relay=-60.
        voltage[k]=relay
        state[k+1]=Ad@state[k]+Bd@np.array([relay,load[k]])
    iref[-1]=np.clip(1.2*(ref[-1]-state[-1,1])+integrator,-20,20)
    voltage[-1]=relay
    current,speed=state.T
    positive=np.mean(speed[(t>.25)&(t<.29)])
    negative=np.mean(speed[t>.55])
    assert np.all(np.isfinite(state)) and np.max(np.abs(voltage))<=60
    assert np.max(np.abs(iref))<=20 and abs(positive-100)<10 and abs(negative+80)<5
    print(f"DC motor reference: loaded speed={positive:.3f} rad/s; reverse speed={negative:.3f} rad/s; peak |i|={abs(current).max():.3f} A")

    fig,ax=plt.subplots(3,1,figsize=(10,7),sharex=True,layout="constrained")
    fig.suptitle("DC motor drive | independent numerical reference",fontsize=17,fontweight="bold")
    ax[0].plot(t,ref,"--",color="#79899a",label="Speed reference")
    ax[0].plot(t,speed,color=BLUE,lw=1.5,label="Motor speed")
    ax[0].set_ylabel("Speed (rad/s)")
    ax[0].legend(loc="center right",frameon=False,ncol=2)
    ax[1].plot(t,iref,color=GREEN,lw=1.1,label="Current reference")
    ax[1].plot(t,current,color=BLUE,lw=.55,alpha=.75,label="Armature current")
    ax[1].set_ylabel("Current (A)"); ax[1].legend(loc="lower left",frameon=False,ncol=2)
    ax[2].plot(t,load,color=PURPLE,lw=1.5)
    ax[2].set_ylabel("Load torque (N·m)"); ax[2].set_xlabel("Time (s)")
    for a in ax:
        a.axvspan(.15,.30,color=GREEN,alpha=.06)
        a.grid(True); a.set_xlim(0,.6)
    fig.savefig(OUT/"motor-reference.png",dpi=130); plt.close(fig)

def robot():
    a=np.array([.2,.4])
    def forward(q):
        # Independently multiply homogeneous transforms.
        def tf(theta,length):
            c,s=np.cos(theta),np.sin(theta)
            return np.array([[c,-s,length*c],[s,c,length*s],[0,0,1]])
        return (tf(q[0],a[0])@tf(q[1],a[1]))[:2,2]
    t=np.linspace(0,2,101)
    s=t/2; q=(10*s**3-15*s**4+6*s**5)[:,None]*np.array([np.pi/2,-np.pi/2])
    xy=np.array([forward(v) for v in q])
    assert np.allclose(xy[0],[.6,0]) and np.allclose(xy[-1],[.4,.2])
    q0=np.array([.3,-.6]); eps=1e-6
    fd=np.column_stack([(forward(q0+d)-forward(q0-d))/(2*eps) for d in np.eye(2)*eps])
    s1,c1=np.sin(q0[0]),np.cos(q0[0]); s12,c12=np.sin(q0.sum()),np.cos(q0.sum())
    J=np.array([[-a[0]*s1-a[1]*s12,-a[1]*s12],[a[0]*c1+a[1]*c12,a[1]*c12]])
    residual=np.max(abs(J-fd))
    assert residual<1e-8
    print(f"Robot reference: start=({xy[0,0]:.3f},{xy[0,1]:.3f}) m; end=({xy[-1,0]:.3f},{xy[-1,1]:.3f}) m; max Jacobian discrepancy={residual:.2e}")
    fig,ax=plt.subplots(1,2,figsize=(10,4.6),layout="constrained")
    fig.suptitle("Planar 2R robot | kinematics and trajectory",fontsize=17,fontweight="bold")
    for k in range(0,len(t),20):
        elbow=a[0]*np.array([np.cos(q[k,0]),np.sin(q[k,0])])
        points=np.vstack([[0,0],elbow,xy[k]])
        ax[0].plot(points[:,0],points[:,1],"-o",color="#9ab8c9",lw=1.7,ms=4)
    ax[0].plot(xy[:,0],xy[:,1],color=BLUE,lw=2,label="End-effector path")
    ax[0].scatter(*xy[0],c=GREEN,s=40,zorder=5,label="Start")
    ax[0].scatter(*xy[-1],c=PURPLE,s=40,zorder=5,label="End")
    ax[0].set(xlabel="x (m)",ylabel="y (m)",title="Arm configurations")
    ax[0].axis("equal"); ax[0].legend(frameon=False,loc="upper left")
    ax[1].plot(t,np.rad2deg(q[:,0]),color=BLUE,lw=2,label="Joint 1")
    ax[1].plot(t,np.rad2deg(q[:,1]),color=GREEN,lw=2,label="Joint 2")
    ax[1].set(xlabel="Time (s)",ylabel="Joint angle (deg)",title="Quintic joint trajectory")
    ax[1].legend(frameon=False)
    for a0 in ax: a0.grid(True)
    fig.savefig(OUT/"robot-reference.png",dpi=130); plt.close(fig)

def images():
    def ops(img):
        x=img.astype(np.int32)
        h=np.bincount(x.ravel(),minlength=256); cdf=h.cumsum()/x.size
        a,b=x.min(),x.max()
        stretch=np.floor(255*(x-a)/(b-a)+.5).astype('uint8') if b>a else img.copy()
        eq=np.floor(255*cdf[x]+.5).astype('uint8')
        return stretch,eq,255-img,h,cdf
    tiny=np.array([[10,20],[30,40]],dtype=np.uint8)
    stretch,eq,inv,h,cdf=ops(tiny)
    assert np.array_equal(stretch,[[0,85],[170,255]])
    assert np.array_equal(eq,[[64,128],[191,255]])
    assert np.array_equal(inv,[[245,235],[225,215]]) and h.sum()==4 and cdf[-1]==1
    assert np.array_equal(ops(np.full((2,2),10,dtype=np.uint8))[0],np.full((2,2),10))
    X,Y=np.meshgrid(np.linspace(-1,1,256),np.linspace(-1,1,192))
    img=np.floor(112+22*X+15*np.sin(6*Y)+13*(X**2+Y**2<.28)-10*((abs(X+.48)<.17)&(abs(Y-.48)<.20))+.5).astype(np.uint8)
    st,eq,inv,h,cdf=ops(img)
    print(f"Image reference: input range={img.min()}–{img.max()}; stretched range={st.min()}–{st.max()}; pixels={img.size}")
    fig,ax=plt.subplots(2,4,figsize=(11.5,4.5),layout="constrained",gridspec_kw={"height_ratios":[2,1]})
    fig.suptitle("Digital image processing | synthetic 8-bit test pattern",fontsize=16,fontweight="bold")
    for k,(pic,name) in enumerate(zip([img,st,eq,inv],["Original","Contrast stretch","CDF equalization","Inversion"])):
        ax[0,k].imshow(pic,cmap="gray",vmin=0,vmax=255,interpolation="nearest")
        ax[0,k].axis("off"); ax[0,k].set_title(name)
        ax[1,k].bar(np.arange(256),np.bincount(pic.ravel(),minlength=256),color=BLUE,width=1)
        ax[1,k].set(xlim=(0,255),xlabel="Intensity"); ax[1,k].grid(True,axis="y")
        ax[1,k].yaxis.set_major_locator(MaxNLocator(nbins=3,integer=True))
        if k==0: ax[1,k].set_ylabel("Pixel count")
    fig.savefig(OUT/"image-reference.png",dpi=130); plt.close(fig)

if __name__=="__main__":
    motor(); robot(); images()
    print("All independent reference checks passed.")
