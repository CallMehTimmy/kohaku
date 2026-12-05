import sys

import numpy as np
from PIL import Image
from skimage.metrics import structural_similarity

shot, ref, prefix = sys.argv[1:4]
sx, sy, rx, ry, w, h = (int(v) for v in sys.argv[4:10]) if len(sys.argv) > 4 else (980, 400, 680, 232, 600, 640)
region = tuple(int(v) for v in sys.argv[10:14]) if len(sys.argv) > 10 else (0, 0, w, h)

ours = Image.open(shot).convert("RGB").crop((sx, sy, sx + w, sy + h))
theirs = Image.open(ref).convert("RGB").crop((rx, ry, rx + w, ry + h))
ours.save(prefix + "_ours.png")

a = np.asarray(theirs).astype(float)
b = np.asarray(ours).astype(float)
print("mean abs error  %.2f / 255" % np.abs(a - b).mean())
print("ssim            %.4f" % structural_similarity(a.mean(2), b.mean(2), data_range=255))

x0, y0, x1, y1 = region
pair = Image.new("RGB", ((x1 - x0) * 4 + 8, (y1 - y0) * 2), (255, 0, 255))
pair.paste(theirs.crop(region).resize(((x1 - x0) * 2, (y1 - y0) * 2), Image.LANCZOS), (0, 0))
pair.paste(ours.crop(region).resize(((x1 - x0) * 2, (y1 - y0) * 2), Image.LANCZOS), ((x1 - x0) * 2 + 8, 0))
pair.save(prefix + "_side.png")
