Day 48 - I built a real phone app today. One codebase. Ships to iPhone AND Android.

🚀 TechFromZero Series - FlutterFromZero

🌐 Try it live: https://dev48v.infy.uk/tech/day48-flutter.html

Native mobile usually means two teams, two languages, two codebases — Swift for iOS, Kotlin for Android. Flutter throws that out: you write the UI once in Dart and it compiles to both.

I built Country Explorer — search 250 countries, tap one for details — pulling real data from a free public API.

This isn't a Hello World. It's the skeleton of nearly every mobile app:
📐 search box → FutureBuilder (API) → ListView → tap → Navigator → detail screen

🔗 The full code (with step-by-step commits you can follow):
https://github.com/dev48v/flutter-from-zero

🧱 What I built (step by step):
1️⃣ flutter create + flutter run — live on a device with sub-second hot reload
2️⃣ Everything is a widget — the UI is a tree you nest, no XML, no storyboards
3️⃣ Stateless vs Stateful + setState() — the entire reactivity model
4️⃣ FutureBuilder loads the REST Countries API (spinner → list → error, no manual flags)
5️⃣ ListView.builder — lazy, recycling scroll that stays smooth with 250 rows
6️⃣ Navigator.push — tap a country, a detail screen slides in, back gesture pops it

💡 The big realization: list + detail + navigation + async data IS most apps. Learn those four widgets and you can build the majority of what's on the app stores — from one Dart file, for both platforms.

👉 If you're learning mobile, clone it and read the commits one by one. Each commit = one concept. Built from scratch, nothing hidden.

🔥 This is Day 48 of a 50-day series. A new technology every day. Follow along!

🌐 See all days: https://dev48v.infy.uk/techfromzero.php

#TechFromZero #Day48 #Flutter #LearnByDoing #OpenSource #BeginnerGuide #100DaysOfCode #CodingFromScratch
