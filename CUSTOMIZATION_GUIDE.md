# 💕 Valentine Proposal Website - Customization Guide

## 🎨 Overview
This is a romantic, playful Flutter web application designed to ask someone to be your girlfriend in the most adorable way possible!

## ✏️ How to Customize

### 1. **Love Letter (Gift Box 1)** 💌
Open `lib/main.dart` and find the `GiftBox1` class (around line 520).

Edit these variables:
```dart
static const String loveLetterTitle = "My Dearest Love 💌";
static const String loveLetterContent = """
[Your personalized love letter here]
""";
```

### 2. **Valentine Date Surprise (Gift Box 2)** 🎟️
Find the `GiftBox2` class (around line 650).

Edit these variables:
```dart
static const String dateTitle = "Our Special Date 🎟️";
static const String dateDescription = "I got this for us 💖\nCan't wait to go with you!";
static const String dateImageUrl = "YOUR_IMAGE_URL_HERE";
```

**To add your date ticket image:**
- Upload your ticket/photo to a hosting service (Imgur, Google Drive with public link, etc.)
- Replace `dateImageUrl` with your image URL

### 3. **Music/Memory Box (Gift Box 3)** 🎶
Find the `GiftBox3` class (around line 800).

Edit these variables:
```dart
static const String musicTitle = "Our Song 🎶";
static const String musicDescription = "Every time I hear this,\nI think of you.";
static const String spotifyUrl = "YOUR_SPOTIFY_LINK_HERE";
```

**To add your Spotify song/playlist:**
- Copy your Spotify track/playlist link
- Replace `spotifyUrl` with your link
- The QR code will automatically update to match your URL

### 4. **Change Your Name**
In the love letter content, find and replace:
```dart
Forever yours,
[Your Name]  ← Replace with your actual name
```

## 🚀 Running the Website

### For Web (Chrome):
```bash
flutter run -d chrome
```

### For Web (Edge):
```bash
flutter run -d edge
```

### Build for Production:
```bash
flutter build web
```
The built files will be in `build/web/` folder - you can host these on any web server.

## 🎯 Features Included

### Landing Screen:
- ✨ Floating heart animations
- 💖 "Will you be my girlfriend?" text with beautiful handwritten font
- 🎯 YES button with glowing pink gradient
- 😄 NO button that playfully runs away when clicked
- 💬 Playful messages when hovering over NO button

### After Clicking YES:
- 🎊 Confetti celebration
- 💕 "YAYYYY!! 💕🥹" celebration text
- 🎁 Three romantic gift boxes

### Gift Boxes:
1. **Love Letter 💌** - Opens a beautiful modal with your personalized letter
2. **Date Surprise 🎟️** - Shows your date ticket/photo
3. **Music Box 🎶** - Shows QR code and Spotify link to your special song

## 🎨 Color Palette
- Pastel Pink: `#FFB6C1`
- Hot Pink: `#FF69B4`
- Deep Pink: `#FF1493`
- Light Pink: `#FFC9DE`
- Blush: `#FFF0F5`

## 📝 Tips for Best Results

1. **Love Letter**: Keep it heartfelt but not too long (200-300 words is perfect)
2. **Date Ticket**: Use a clear, high-resolution image
3. **Spotify Link**: Choose a song that's special to both of you
4. **Test First**: Run the app and test all features before sharing
5. **Mobile Friendly**: The site automatically adapts to mobile screens

## 🎭 NO Button Behavior
The NO button will:
- Move to random positions when hovered/clicked
- Show playful messages like:
  - "Heyyy 😅"
  - "Not so fast 👀"
  - "You can't escape love 💕"
  - And more!

## 🌐 Hosting Options

### Free Hosting:
- **Firebase Hosting**: `firebase deploy`
- **Netlify**: Drag and drop `build/web` folder
- **GitHub Pages**: Push to `gh-pages` branch
- **Vercel**: Import repository

### Quick Deploy to Firebase:
```bash
# Install Firebase CLI
npm install -g firebase-tools

# Login
firebase login

# Initialize
firebase init hosting

# Build and deploy
flutter build web
firebase deploy
```

## 💝 Making it More Personal

### Add your own photos:
Replace the placeholder images with:
- Photos of you two together
- Screenshots of special moments
- Cute couple photos

### Add background music:
Uncomment the audio player code if you want ambient music (requires audio file)

### Change fonts:
The app uses:
- **Dancing Script** for romantic headings
- **Poppins** for body text

You can change these in the `GoogleFonts` calls throughout `main.dart`.

## 🐛 Troubleshooting

**Images not showing?**
- Make sure URLs are publicly accessible
- Use direct image links (ending in .jpg, .png, etc.)
- Test URLs in browser first

**Spotify link not working?**
- Ensure link is public (not private playlist)
- Use full URL starting with `https://open.spotify.com/`

**App not building?**
- Run `flutter clean`
- Run `flutter pub get`
- Try `flutter run -d chrome` again

## 💌 Final Notes

This website is designed to be:
- 🥰 Extremely cute and romantic
- 😊 Playful and fun
- 💖 Emotionally warm
- ✨ Visually stunning
- 📱 Mobile responsive

**Good luck with your proposal! 💕🥹**

---

Made with ❤️ for that special someone
