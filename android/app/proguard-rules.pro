# Flutter & YOLO ProGuard Rules

# Fix R8: Missing java.beans classes (dari snakeyaml yang dibawa ultralytics_yolo)
-dontwarn java.beans.**
-dontwarn org.yaml.snakeyaml.**

# Fix R8: Missing Google Play Core classes (dari Flutter embedding)
-dontwarn com.google.android.play.core.**

# Keep Flutter classes
-keep class io.flutter.** { *; }
-keep class io.flutter.embedding.** { *; }

# Keep Ultralytics YOLO classes
-keep class com.ultralytics.** { *; }
-keepclassmembers class com.ultralytics.** { *; }

# Keep TFLite classes
-keep class org.tensorflow.** { *; }
-keepclassmembers class org.tensorflow.** { *; }
