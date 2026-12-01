"""Generates the Japan-themed illustration assets used by the app."""
import math
import random
import sys
from pathlib import Path

from PIL import Image, ImageDraw, ImageFilter

OUT = Path(sys.argv[1] if len(sys.argv) > 1 else "assets/images")
OUT.mkdir(parents=True, exist_ok=True)
W, H = 900, 560
S = 2  # supersampling


def canvas(w=W, h=H):
    return Image.new("RGB", (w * S, h * S))


def gradient(img, top, bottom, y0=0, y1=None):
    d = ImageDraw.Draw(img)
    y1 = y1 or img.height
    for y in range(y0, y1):
        t = (y - y0) / max(1, (y1 - y0 - 1))
        c = tuple(int(top[i] + (bottom[i] - top[i]) * t) for i in range(3))
        d.line([(0, y), (img.width, y)], fill=c)


def sakura(d, cx, cy, r, color=(255, 183, 197), center=(214, 74, 107)):
    for k in range(5):
        a = math.radians(k * 72 - 90)
        px, py = cx + math.cos(a) * r * 0.55, cy + math.sin(a) * r * 0.55
        d.ellipse([px - r * 0.5, py - r * 0.5, px + r * 0.5, py + r * 0.5], fill=color)
    d.ellipse([cx - r * 0.18, cy - r * 0.18, cx + r * 0.18, cy + r * 0.18], fill=center)


def branch(d, rnd, x, y, length, angle, depth):
    if depth == 0 or length < 8 * S:
        sakura(d, x, y, rnd.randint(9, 15) * S)
        return
    x2 = x + math.cos(angle) * length
    y2 = y + math.sin(angle) * length
    d.line([(x, y), (x2, y2)], fill=(74, 44, 42), width=max(2, int(depth * 2.2 * S)))
    for _ in range(2):
        branch(d, rnd, x2, y2, length * rnd.uniform(0.6, 0.78),
               angle + rnd.uniform(-0.7, 0.7), depth - 1)
    if depth < 3:
        for _ in range(2):
            t = rnd.uniform(0.3, 1)
            sakura(d, x + (x2 - x) * t, y + (y2 - y) * t, rnd.randint(8, 13) * S)


def save(img, name, w=W, h=H):
    img = img.resize((w, h), Image.LANCZOS)
    img.save(OUT / name, optimize=True)
    print("wrote", OUT / name)


def fuji_banner():
    img = canvas()
    gradient(img, (255, 214, 196), (253, 245, 236), 0, int(H * 0.72 * S))
    d = ImageDraw.Draw(img)
    # sun
    d.ellipse([560 * S, 70 * S, 720 * S, 230 * S], fill=(208, 50, 56))
    # distant hills
    d.polygon([(0, 400 * S), (200 * S, 330 * S), (420 * S, 390 * S), (650 * S, 320 * S),
               (W * S, 380 * S), (W * S, H * S), (0, H * S)], fill=(176, 186, 204))
    # fuji
    peak = (330 * S, 120 * S)
    d.polygon([(40 * S, 440 * S), peak, (640 * S, 440 * S)], fill=(70, 92, 128))
    d.polygon([(258 * S, 190 * S), peak, (402 * S, 190 * S), (380 * S, 212 * S),
               (350 * S, 196 * S), (322 * S, 220 * S), (296 * S, 198 * S), (272 * S, 214 * S)],
              fill=(250, 250, 252))
    # lake
    gradient(img, (120, 150, 190), (60, 80, 120), 440 * S, H * S)
    d = ImageDraw.Draw(img)
    for i in range(14):
        y = (455 + i * 8) * S
        x = (60 + (i * 53) % 500) * S
        d.line([(x, y), (x + 120 * S, y)], fill=(170, 195, 225), width=2 * S)
    # pagoda silhouette
    bx = 760 * S
    for i in range(5):
        w_ = (110 - i * 16) * S
        y = (440 - i * 44) * S
        d.rectangle([bx - w_ * 0.32, y - 30 * S, bx + w_ * 0.32, y], fill=(52, 30, 36))
        d.polygon([(bx - w_ / 2, y - 26 * S), (bx + w_ / 2, y - 26 * S),
                   (bx + w_ * 0.3, y - 42 * S), (bx - w_ * 0.3, y - 42 * S)], fill=(52, 30, 36))
    d.line([(bx, 220 * S), (bx, 170 * S)], fill=(52, 30, 36), width=4 * S)
    # sakura branch
    rnd = random.Random(7)
    branch(d, rnd, 0, 20 * S, 150 * S, 0.35, 5)
    save(img, "banner_fuji.png")


def torii_banner():
    img = canvas()
    gradient(img, (44, 34, 74), (232, 120, 98))
    d = ImageDraw.Draw(img)
    d.ellipse([360 * S, 230 * S, 540 * S, 410 * S], fill=(255, 214, 140))
    gradient(img, (36, 52, 78), (20, 28, 46), 400 * S, H * S)
    d = ImageDraw.Draw(img)
    red = (196, 40, 46)
    # torii
    d.rectangle([300 * S, 200 * S, 325 * S, 470 * S], fill=red)
    d.rectangle([575 * S, 200 * S, 600 * S, 470 * S], fill=red)
    d.polygon([(250 * S, 170 * S), (650 * S, 170 * S), (670 * S, 150 * S), (230 * S, 150 * S)], fill=red)
    d.rectangle([245 * S, 170 * S, 655 * S, 184 * S], fill=(30, 20, 24))
    d.rectangle([280 * S, 222 * S, 620 * S, 238 * S], fill=red)
    d.rectangle([438 * S, 184 * S, 462 * S, 222 * S], fill=red)
    # reflection
    refl = img.crop((0, 140 * S, W * S, 400 * S)).transpose(Image.FLIP_TOP_BOTTOM)
    refl = refl.filter(ImageFilter.GaussianBlur(6))
    mask = Image.new("L", refl.size, 90)
    img.paste(refl, (0, 470 * S), mask)
    rnd = random.Random(3)
    d = ImageDraw.Draw(img)
    for _ in range(40):
        sakura(d, rnd.randint(0, W * S), rnd.randint(0, 420 * S), rnd.randint(5, 9) * S,
               color=(255, 200, 214))
    save(img, "banner_torii.png")


def room(name, wall, floor, accent, extra):
    img = canvas()
    d = ImageDraw.Draw(img)
    d.rectangle([0, 0, W * S, H * S], fill=wall)
    horizon = 340 * S
    # shoji screens on back wall
    for i in range(4):
        x0 = (60 + i * 200) * S
        d.rectangle([x0, 50 * S, x0 + 180 * S, horizon], fill=(250, 244, 226), outline=accent, width=6 * S)
        for gx in range(1, 4):
            d.line([(x0 + gx * 45 * S, 50 * S), (x0 + gx * 45 * S, horizon)], fill=accent, width=3 * S)
        for gy in range(1, 6):
            y = 50 * S + gy * (horizon - 50 * S) // 6
            d.line([(x0, y), (x0 + 180 * S, y)], fill=accent, width=3 * S)
    # tatami floor
    d.polygon([(0, horizon), (W * S, horizon), (W * S, H * S), (0, H * S)], fill=floor)
    for i in range(-4, 9):
        x_top = (i * 120) * S
        x_bot = (W / 2 + (i * 120 - W / 2) * 1.8) * S
        d.line([(x_top, horizon), (x_bot, H * S)], fill=tuple(max(0, c - 40) for c in floor), width=4 * S)
    for k in range(1, 4):
        y = horizon + (H * S - horizon) * (k / 4) ** 1.4
        d.line([(0, y), (W * S, y)], fill=tuple(max(0, c - 40) for c in floor), width=4 * S)
    extra(d)
    save(img, name)


def low_table(d):
    d.rectangle([300 * S, 380 * S, 600 * S, 410 * S], fill=(92, 52, 34))
    d.rectangle([320 * S, 410 * S, 340 * S, 470 * S], fill=(70, 40, 26))
    d.rectangle([560 * S, 410 * S, 580 * S, 470 * S], fill=(70, 40, 26))
    d.ellipse([420 * S, 360 * S, 470 * S, 385 * S], fill=(240, 240, 240))  # teacup
    for x in (220, 620):
        d.rounded_rectangle([x * S, 440 * S, (x + 90) * S, 480 * S], 10 * S, fill=(176, 40, 52))  # zabuton


def futon(d):
    d.rounded_rectangle([180 * S, 400 * S, 720 * S, 500 * S], 18 * S, fill=(245, 245, 250))
    d.rounded_rectangle([300 * S, 405 * S, 720 * S, 495 * S], 18 * S, fill=(60, 80, 140))
    for x in range(320, 700, 40):
        sakura(d, x * S, 450 * S, 10 * S, color=(255, 210, 220), center=(200, 80, 110))
    d.rounded_rectangle([190 * S, 415 * S, 280 * S, 470 * S], 14 * S, fill=(230, 220, 200))
    lantern(d, 800, 260)


def lantern(d, x, y):
    d.line([(x * S, (y - 60) * S), (x * S, y * S)], fill=(40, 30, 30), width=3 * S)
    d.rounded_rectangle([(x - 30) * S, y * S, (x + 30) * S, (y + 80) * S], 24 * S, fill=(230, 70, 50))
    d.rectangle([(x - 22) * S, (y - 4) * S, (x + 22) * S, (y + 6) * S], fill=(40, 30, 30))
    d.rectangle([(x - 22) * S, (y + 76) * S, (x + 22) * S, (y + 86) * S], fill=(40, 30, 30))


def onsen(d):
    d.ellipse([140 * S, 380 * S, 760 * S, 540 * S], fill=(110, 110, 120))
    d.ellipse([170 * S, 395 * S, 730 * S, 525 * S], fill=(110, 190, 210))
    for i in range(6):
        x = (230 + i * 90) * S
        d.arc([x, 280 * S, x + 40 * S, 380 * S], 200, 340, fill=(255, 255, 255), width=4 * S)
    lantern(d, 90, 260)


def garden(d):
    d.rectangle([60 * S, 50 * S, 840 * S, 340 * S], fill=(120, 170, 110))
    d.polygon([(60 * S, 340 * S), (300 * S, 200 * S), (520 * S, 340 * S)], fill=(80, 130, 90))
    d.ellipse([560 * S, 120 * S, 760 * S, 300 * S], fill=(255, 190, 205))
    d.rectangle([650 * S, 280 * S, 668 * S, 340 * S], fill=(74, 44, 42))
    low_table(d)


def capsule(d):
    d.rectangle([0, 0, W * S, H * S], fill=(30, 34, 46))
    for r_ in range(2):
        for c in range(3):
            x, y = (60 + c * 280) * S, (60 + r_ * 230) * S
            d.rounded_rectangle([x, y, x + 240 * S, y + 190 * S], 40 * S, fill=(232, 230, 224))
            d.rounded_rectangle([x + 20 * S, y + 20 * S, x + 220 * S, y + 170 * S], 30 * S, fill=(60, 66, 84))
            d.ellipse([x + 180 * S, y + 40 * S, x + 200 * S, y + 60 * S], fill=(255, 190, 90))
            d.rounded_rectangle([x + 30 * S, y + 120 * S, x + 210 * S, y + 160 * S], 14 * S, fill=(196, 40, 46))


def suite(d):
    low_table(d)
    lantern(d, 90, 230)
    lantern(d, 810, 230)
    # tokonoma scroll
    d.rectangle([430 * S, 70 * S, 470 * S, 250 * S], fill=(248, 240, 220), outline=(90, 60, 40), width=4 * S)
    d.ellipse([437 * S, 110 * S, 463 * S, 136 * S], fill=(196, 40, 46))


def main():
    fuji_banner()
    torii_banner()
    room("room_washitsu.png", (196, 170, 130), (214, 200, 140), (110, 80, 50), low_table)
    room("room_futon.png", (180, 160, 130), (210, 196, 140), (100, 74, 50), futon)
    room("room_onsen.png", (120, 104, 90), (150, 130, 110), (70, 56, 46), onsen)
    room("room_garden.png", (200, 180, 140), (214, 200, 140), (110, 80, 50), garden)
    room("room_capsule.png", (30, 34, 46), (30, 34, 46), (30, 34, 46), capsule)
    room("room_suite.png", (150, 50, 50), (214, 196, 136), (60, 30, 30), suite)


if __name__ == "__main__":
    main()
