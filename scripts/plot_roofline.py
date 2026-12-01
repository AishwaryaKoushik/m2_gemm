import csv
import glob
import os
import matplotlib.pyplot as plt

PEAK_1CORE = 109.0    # best measured hot-cache microkernel (Day 5)
BW = 72.0             # STREAM triad, 1 thread (Day 4), GB/s
N_ROOF = 2048         # size used for the roofline points

# N=2048 results from earlier days (source: your day notes). Edit if needed.
EARLIER = {
    "naive ijk (Day 2)": 0.86,
    "ikj (Day 2)": 26.89,
    "tiled 256 (Day 3)": 21.10,
    "BLIS 8x12, 1T (Day 6)": 100.03,
}

def load(path):
    return list(csv.DictReader(open(path)))

def gf(rows, n, key="gflops"):
    for r in rows:
        if int(r["N"]) == n:
            return float(r[key])
    return None

scal = load("results/day8_scaling.csv")
def mt(T, n):
    for r in scal:
        if int(r["N"]) == n and int(r["threads"]) == T:
            return float(r["gflops"])
    return None

points = dict(EARLIER)
for T in (4, 8):
    v = mt(T, N_ROOF)
    if v: points[f"BLIS 8x12, {T}T (Day 8)"] = v

baselines = {}
for path in sorted(glob.glob("results/day9_*_*.csv")):
    name = os.path.basename(path)[len("day9_"):-len(".csv")].replace("_", " ")
    rows = load(path)
    v = gf(rows, N_ROOF)
    if v:
        points[name] = v
    baselines[name] = rows

# ---- Figure 1: roofline (ideal-traffic model) ----
ai = N_ROOF / 6.0     # FLOP/byte if A, B are read and C written exactly once
fig, ax = plt.subplots(figsize=(7.5, 5))
xs = [10 ** (i / 20) for i in range(-20, 61)]
ax.plot(xs, [min(BW * x, PEAK_1CORE) for x in xs], "k-", label=f"1 core NEON roof ({PEAK_1CORE:.0f} GFLOPS)")
ax.plot(xs, [min(BW * x, 4 * PEAK_1CORE) for x in xs], "k--", alpha=0.5,
        label=f"4 cores, ideal ({4 * PEAK_1CORE:.0f} GFLOPS)")
markers = ["o", "s", "^", "D", "v", "P", "X", "*", "<", ">", "h", "p"]
for i, (name, v) in enumerate(points.items()):
    ax.scatter([ai], [v], marker=markers[i % len(markers)], s=60, label=f"{name}: {v:.1f}")
ax.set_xscale("log"); ax.set_yscale("log")
ax.set_xlabel(f"Arithmetic intensity (FLOP/byte), ideal-traffic model N/6 at N={N_ROOF}")
ax.set_ylabel("GFLOPS")
ax.set_title("M2 Air roofline (model x-position; naive loops really sit further left)")
ax.grid(True, alpha=0.3, which="both")
ax.legend(fontsize=7, loc="lower right")
fig.tight_layout()
fig.savefig("results/day9_roofline.png", dpi=150)
print("saved results/day9_roofline.png")

# ---- Figure 2: GFLOPS vs N ----
fig, ax = plt.subplots(figsize=(7.5, 5))
for T in (1, 4, 8):
    pts = [(int(r["N"]), float(r["gflops"])) for r in scal if int(r["threads"]) == T]
    if pts:
        ax.plot(*zip(*sorted(pts)), "o-", label=f"BLIS 8x12, {T}T")
for name, rows in baselines.items():
    pts = sorted((int(r["N"]), float(r["gflops"])) for r in rows)
    ax.plot(*zip(*pts), "s--", label=name)
ax.axhline(PEAK_1CORE, color="k", ls=":", alpha=0.5, label="1-core NEON ceiling (measured)")
ax.set_xscale("log", base=2); ax.set_yscale("log")
ax.set_xlabel("Matrix size N"); ax.set_ylabel("GFLOPS")
ax.set_title("Single- and multi-thread GEMM vs Accelerate and OpenBLAS")
ax.grid(True, alpha=0.3, which="both"); ax.legend(fontsize=7)
fig.tight_layout()
fig.savefig("results/day9_comparison.png", dpi=150)
print("saved results/day9_comparison.png")