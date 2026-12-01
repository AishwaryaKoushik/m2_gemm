import csv
import matplotlib.pyplot as plt

rows = list(csv.DictReader(open("results/day8_sustain.csv")))
t = [float(r["elapsed_s"]) for r in rows]
g = [float(r["gflops"]) for r in rows]
fig, ax = plt.subplots(figsize=(6, 4))
ax.plot(t, g, "o-", ms=3)
ax.set_xlabel("Elapsed time (s)"); ax.set_ylabel("GFLOPS")
ax.set_title("Sustained load, N=4096"); ax.grid(True, alpha=0.3)
fig.tight_layout()
fig.savefig("results/day8_sustain.png", dpi=150)
print("saved results/day8_sustain.png")