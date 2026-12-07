import sys
from PIL import Image

def resize_image(input_path, output_path, max_size=150):
    try:
        img = Image.open(input_path)
        img = img.convert("RGBA")
        
        # Resize the image using thumbnail to keep aspect ratio
        img.thumbnail((max_size, max_size), Image.Resampling.LANCZOS)
        
        img.save(output_path, "PNG")
        print(f"Successfully resized image to max size {max_size} at {output_path}")
    except Exception as e:
        print(f"Error resizing image: {e}")
        sys.exit(1)

if __name__ == "__main__":
    resize_image("Assets/Images/app_logo.png", "Assets/Images/app_logo_splash.png", max_size=150)
