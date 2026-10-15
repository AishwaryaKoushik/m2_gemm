import csv
import matplotlib.pyplot as plt

rows = list(csv.DictReader(open("results/day4_peak.csv")))
n = [int(r["accumulators"]) for r in rows]
g = [float(r["gflops_best"]) for r in rows]

fig, ax = plt.subplots(figsize=(6, 4))
ax.plot(n, g, "o-")
for x, y in zip(n, g):
    ax.annotate(f"{y:.0f}", (x, y), textcoords="offset points", xytext=(0, 6), ha="center")
ax.set_xlabel("Independent accumulators (each = 4 floats)")
ax.set_ylabel("GFLOPS (single core)")
ax.set_title("M2 Air: FMA throughput vs. accumulators")
ax.grid(True, alpha=0.3)
fig.tight_layout()
fig.savefig("results/day4_fma_curve.png", dpi=150)
print("saved results/day4_fma_curve.png")