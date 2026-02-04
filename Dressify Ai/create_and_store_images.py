from PIL import Image, ImageDraw, ImageFont
import os
from pymongo import MongoClient
import base64

# Create assets directory
os.makedirs('assets/clothing', exist_ok=True)

# MongoDB connection
try:
    client = MongoClient('mongodb://127.0.0.1:27017/', serverSelectionTimeoutMS=5000)
    db = client['dressify_db']
    images_collection = db['product_images']
    client.admin.command('ping')
    print("✅ Connected to MongoDB\n")
except Exception as e:
    print(f"❌ MongoDB Error: {e}")
    exit(1)

# Clear old images
images_collection.delete_many({})

# Product definitions
products = [
    ("cotton_t-shirt.jpg", "👕 BLUE SHIRT", "#4A90E2", "#357ABD", "Classic Cotton T-Shirt", 499),
    ("denim_jeans.jpg", "👖 DENIM JEANS", "#2C3E50", "#1A252F", "Blue Denim Jeans", 1499),
    ("formal_shirt.jpg", "🤍 FORMAL SHIRT", "#F5F5F5", "#E8E8E8", "Formal White Shirt", 1299),
    ("leather_jacket.jpg", "🧥 LEATHER JACKET", "#1A1A1A", "#000000", "Black Leather Jacket", 4999),
    ("floral_dress.jpg", "👗 FLORAL DRESS", "#FF69B4", "#FF1493", "Summer Floral Dress", 1799),
    ("running_shoes.jpg", "👟 RUNNING SHOES", "#FF6B35", "#FF4500", "Sports Running Shoes", 2999),
    ("black_blazer.jpg", "🧥 BLACK BLAZER", "#2C3E50", "#1C2833", "Chic Black Blazer", 3499),
    ("jogger_pants.jpg", "👖 JOGGER PANTS", "#808080", "#696969", "Comfortable Jogger Pants", 899),
    ("polo_shirt.jpg", "👕 POLO SHIRT", "#3498DB", "#2E86C1", "Striped Polo Shirt", 899),
    ("winter_sweater.jpg", "🧶 WINTER SWEATER", "#C39BD3", "#AF7AC5", "Cozy Winter Sweater", 1599),
    ("canvas_sneakers.jpg", "👟 CANVAS SNEAKERS", "#D3D3D3", "#A9A9A9", "Casual Canvas Sneakers", 1299),
    ("evening_gown.jpg", "✨ EVENING GOWN", "#9B59B6", "#7D3C98", "Elegant Evening Gown", 5999),
    ("casual_shorts.jpg", "🩳 CASUAL SHORTS", "#F39C12", "#D68910", "Casual Shorts", 649),
    ("handbag.jpg", "👜 HANDBAG", "#8B4513", "#654321", "Designer Handbag", 3999),
    ("socks_set.jpg", "🧦 SOCKS SET", "#FFD700", "#FFC700", "Cotton Socks Set", 399),
]

print("Creating and storing clothing images in MongoDB...")
print("=" * 60)

for filename, text, color1, color2, product_name, price in products:
    try:
        # Create image
        img = Image.new('RGB', (300, 300), color='white')
        draw = ImageDraw.Draw(img)
        
        # Draw gradient
        for i in range(300):
            ratio = i / 300
            r = int(int(color1[1:3], 16) * (1 - ratio) + int(color2[1:3], 16) * ratio)
            g = int(int(color1[3:5], 16) * (1 - ratio) + int(color2[3:5], 16) * ratio)
            b = int(int(color1[5:7], 16) * (1 - ratio) + int(color2[5:7], 16) * ratio)
            color = f'#{r:02x}{g:02x}{b:02x}'
            draw.line([(0, i), (300, i)], fill=color)
        
        # Add white box
        draw.rectangle([(20, 110), (280, 200)], fill=(255, 255, 255), outline=(200, 200, 200))
        
        # Draw text
        try:
            font = ImageFont.truetype("arial.ttf", 18)
        except:
            font = ImageFont.load_default()
        
        bbox = draw.textbbox((0, 0), text, font=font)
        text_x = (300 - (bbox[2] - bbox[0])) // 2
        draw.text((text_x, 130), text, fill=(0, 0, 0), font=font)
        
        # Save locally
        filepath = os.path.join('assets/clothing', filename)
        img.save(filepath)
        
        # Read and convert to base64
        with open(filepath, 'rb') as f:
            image_data = f.read()
        image_base64 = base64.b64encode(image_data).decode('utf-8')
        
        # Store in MongoDB
        doc = {
            "filename": filename,
            "product_name": product_name,
            "price": price,
            "image_base64": image_base64,
            "size": len(image_data),
            "content_type": "image/jpeg"
        }
        
        result = images_collection.insert_one(doc)
        print(f"✅ {product_name:<30} → MongoDB & Local")
        
    except Exception as e:
        print(f"❌ {filename}: {str(e)[:40]}")

print("=" * 60)

# Show results
count = images_collection.count_documents({})
print(f"\n✅ Successfully stored {count} clothing images in MongoDB!")
print(f"\n📊 Database: dressify_db")
print(f"📊 Collection: product_images")
print(f"📁 Local backup: assets/clothing/")

client.close()
