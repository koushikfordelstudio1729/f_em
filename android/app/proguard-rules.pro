-keep class com.google.gson.** { *; }
-keepattributes *Annotation*

# Example for Firebase
-keep class com.google.firebase.** { *; }
-keep class com.google.android.gms.** { *; }

-keep class * extends androidx.fragment.app.Fragment{}
-keepattributes *Annotation*
-dontwarn com.google.android.material.**
-keep class com.google.android.material.** { *; }

-keep class io.flutter.plugins.firebase.** { *; }
-keep class io.flutter.plugins.firebase.messaging.** { *; }