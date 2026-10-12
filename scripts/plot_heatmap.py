import csv
import matplotlib.pyplot as plt

rows = list(csv.DictReader(open("results/day3.csv")))
versions = ["naive-ijk", "reorder-ikj", "tiled_16", "tiled_32", "tiled_64", "tiled_128", "tiled_256"]
sizes = sorted({int(r["N"]) for r in rows})

grid = [[0.0] * len(sizes) for _ in versions]
for r in rows:
    grid[versions.index(r["version"])][sizes.index(int(r["N"]))] = float(r["gflops"])

fig, ax = plt.subplots(figsize=(6, 4))
im = ax.imshow(grid, cmap="viridis", aspect="auto")
ax.set_xticks(range(len(sizes)), [str(s) for s in sizes])
ax.set_yticks(range(len(versions)), versions)
ax.set_xlabel("Matrix size N")
ax.set_title("GFLOPS on M2 Air: ikj vs tiled block sizes")
for i in range(len(versions)):
    for j in range(len(sizes)):
        ax.text(j, i, f"{grid[i][j]:.1f}", ha="center", va="center", color="white")
fig.colorbar(im, label="GFLOPS")
fig.tight_layout()
fig.savefig("results/day3_heatmap.png", dpi=150)
print("saved results/day3_heatmap.png")