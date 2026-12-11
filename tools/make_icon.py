from PIL import Image

# 1. Open the symbol and cut off any empty margin around it.
symbol = Image.open('assets/images/as3ifni_symbol_only.png').convert('RGBA')
symbol = symbol.crop(symbol.split()[3].getbbox())  # alpha channel box = visible pixels

def place(size, width_ratio, background):
    # 2. Make a square canvas.
    canvas = Image.new('RGBA', (size, size), background)
    # 3. Scale the symbol to a share of the canvas width, keeping its proportions.
    w = int(size * width_ratio)
    h = int(w * symbol.size[1] / symbol.size[0])
    scaled = symbol.resize((w, h), Image.LANCZOS)
    # 4. Paste it in the centre.
    canvas.alpha_composite(scaled, ((size - w) // 2, (size - h) // 2))
    return canvas

# Modern Android (adaptive icon): transparent canvas.
# Android shrinks it by 16% on each side, so 92% becomes about 62%.
place(1024, 0.92, (0, 0, 0, 0)).save('assets/icons/app_icon_foreground.png')

# Older Android: white background, symbol at 78% of the width.
place(1024, 0.78, (255, 255, 255, 255)).convert('RGB').save('assets/icons/app_icon.png')

print('Icons created')