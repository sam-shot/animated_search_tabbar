# Animated Search TabBar 🔍✨

> *A journey into making UI feel alive.*

## The Story

I started with a simple goal: **stop the tab bar from being boring.** 

Most apps have a static row of icons. I wanted something that felt organic, responsive, and playful. I wanted a tab bar that didn't just switch pages, but *reacted* to you. And crucially, I wanted a search experience that didn't feel like a separate screen, but an expansion of the user's current intent.

Thus, the **Animated Search TabBar** was born.

![Animated Tab Bar](animated_tab_bar.png)


## Features ✨

- **Elastic Animations:** Tabs bounce and scale with a satisfying `easeOutBack` curve.
- **Dynamic Search Expansion:** The search bar smoothly expands while the tabs shrink away.
- **Glassmorphism:** A dynamic blur effect that intensifies as the search opens.
- **Interactive Feedback:** Custom bouncing tab widgets that respond to touch.

## Tools Used 🛠️

- **Flutter:** The UI toolkit for building the interface.
- **Dart:** The programming language.
- **AnimationController:** For orchestrating the complex, multi-property animations.
- **OverflowBox:** The secret weapon for handling layout constraints during animation.
- **BackdropFilter:** For the dynamic glass/blur effects.

## The Challenges (and how I beat them)

### 1. The "Squeeze" Problem 💥
**The Problem:** I needed the tab bar to shrink away when the search bar expanded. But Flutter's `Row` hates it when you try to squash a `TabBar` into a tiny space. It screams with overflow errors because the tabs refuse to be smaller than their content.

**The Solution:** `OverflowBox`.
This was my MVP. By wrapping the `TabBar` in an `OverflowBox` and a `ClipRRect`, I essentially told Flutter: *"It's okay, let the content be big, just cut off the parts that don't fit."* This allowed the container to shrink smoothly while the tabs inside stayed their natural size, just sliding out of view.

### 2. Making it "Pop" 🎈
**The Problem:** Linear animations are boring. Things in the real world don't just slide; they accelerate, decelerate, and bounce.

**The Solution:** `Curves.easeOutBack`.
I applied this curve to the main expansion animation. When you click search, the bar doesn't just grow; it *overshoots* slightly and settles back, giving it a satisfying weight. 

I also built a custom `_BouncingTab` widget. When you tap a tab, it doesn't just change color; it scales up (`scale: 1.3`) and bounces back down. It makes every interaction feel tactile.

### 3. The Glass Effect 🌫️
**The Problem:** I wanted depth. The search bar shouldn't feel like a flat white box; it should feel like a layer floating above the content.

**The Solution:** Dynamic `BackdropFilter`.
I didn't just slap a blur on it. I animated the `sigmaX` and `sigmaY` of the blur based on the expansion progress (`t`). As the search bar opens, the blur intensifies, focusing the user's attention.

## Implementation Details ⚙️

The core is a single `AnimationController` that drives two values inversely:
- **Search Width:** Grows from `55` to `280`.
- **Tab Width:** Shrinks from `280` to `55`.

```dart
double t = _widthAnimation.value;
double searchWidth = 55 + (225 * t);
double tabWidth = 280 - (225 * t);
```

I use a `Stack` inside the search container to swap between the "Search Icon" (when closed) and the "Text Field" (when open), using opacity and visibility thresholds to ensure a smooth cross-fade.

## Usage 📦

It's a drop-in widget. Just give it a duration!

```dart
AnimatedTabSearch(
  duration: Duration(milliseconds: 270),
)
```

## Future Ideas 🚀
- Add support for more than 2 tabs.
- Make the "elasticity" configurable.
- Add a "shimmer" effect when loading search results.

---
*Built with ❤️ and a lot of `setState`.*
