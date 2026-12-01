import csv
import matplotlib.pyplot as plt

rows = list(csv.DictReader(open("results/day8_scaling.csv")))
sizes = sorted({int(r["N"]) for r in rows})

fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(11, 4))
for n in sizes:
    pts = [(int(r["threads"]), float(r["gflops"])) for r in rows if int(r["N"]) == n]
    ax1.plot(*zip(*pts), "o-", label=f"N={n}")
one = {int(r["N"]): float(r["gflops"]) for r in rows if int(r["threads"]) == 1}
best = max(one.values())
ax1.plot([1, 4], [best, 4 * best], "k--", alpha=0.4, label="ideal (4 cores)")
ax1.set_xlabel("Threads"); ax1.set_ylabel("GFLOPS"); ax1.set_title("Scaling")
ax1.grid(True, alpha=0.3); ax1.legend(fontsize=8)

for n in sizes:
    pts = [(int(r["threads"]), float(r["speedup"])) for r in rows if int(r["N"]) == n]
    ax2.plot(*zip(*pts), "o-", label=f"N={n}")
ax2.plot([1, 8], [1, 8], "k--", alpha=0.4, label="linear")
ax2.set_xlabel("Threads"); ax2.set_ylabel("Speedup over 1 thread"); ax2.set_title("Speedup")
ax2.grid(True, alpha=0.3); ax2.legend(fontsize=8)

fig.tight_layout()
fig.savefig("results/day8_scaling.png", dpi=150)
print("saved results/day8_scaling.png")