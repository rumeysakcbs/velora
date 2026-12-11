
from pathlib import Path
import json

from PIL import Image, ImageDraw, ImageFont


ROOT = Path(__file__).resolve().parent.parent

ICON_SIZE = 1024
BACKGROUND = "#F5F2EB"
FOREGROUND = "#242424"

FONT_PATH = (
    ROOT / "assets/fonts/CormorantGaramond-SemiBold.ttf"
)

SOURCE_PATH = ROOT / "assets/icons/app_icon_master.png"


# Create the master icon
image = Image.new(
    "RGB",
    (ICON_SIZE, ICON_SIZE),
    BACKGROUND,
)

draw = ImageDraw.Draw(image)
font = ImageFont.truetype(str(FONT_PATH), 780)

text = "V"
bbox = draw.textbbox((0, 0), text, font=font)

text_width = bbox[2] - bbox[0]
text_height = bbox[3] - bbox[1]

x = (ICON_SIZE - text_width) / 2 - bbox[0]
y = (ICON_SIZE - text_height) / 2 - bbox[1]

draw.text(
    (x, y),
    text,
    font=font,
    fill=FOREGROUND,
)

image.save(SOURCE_PATH)

print("Master icon created.")


# Generate Android icons
android_path = ROOT / "android/app/src/main/res"

android_sizes = {
    "mdpi": 48,
    "hdpi": 72,
    "xhdpi": 96,
    "xxhdpi": 144,
    "xxxhdpi": 192,
}

for density, size in android_sizes.items():
    output = (
        android_path
        / f"mipmap-{density}"
        / "ic_launcher.png"
    )

    image.resize(
        (size, size),
        Image.Resampling.LANCZOS,
    ).save(output)

    print(f"Android: {density} — {size}x{size}")


# Generate iOS icons
ios_path = (
    ROOT
    / "ios/Runner/Assets.xcassets/AppIcon.appiconset"
)

with open(
    ios_path / "Contents.json",
    encoding="utf-8",
) as file:
    contents = json.load(file)

generated = set()

for item in contents["images"]:
    filename = item.get("filename")

    if not filename or filename in generated:
        continue

    size = float(item["size"].split("x")[0])
    scale = int(item["scale"].replace("x", ""))

    pixels = round(size * scale)

    image.resize(
        (pixels, pixels),
        Image.Resampling.LANCZOS,
    ).save(ios_path / filename)

    generated.add(filename)

    print(f"iOS: {filename} — {pixels}x{pixels}")

print("\nVELORA icons generated successfully.")
