# Keep webview classes to prevent R8 from generating long synthetic names
-keep class io.flutter.plugins.webviewflutter.** { *; }
-keepnames class io.flutter.plugins.webviewflutter.** { *; }
-dontobfuscate
