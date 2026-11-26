# Native code (MicroFrontend.cpp) binds to these by JNI name and constructs ProcessOutput via
# GetMethodID("<init>", "([FI)V"). Nothing in Kotlin calls that constructor, so without this R8
# removes it (and may rename or merge the companion) in minified release builds.
-keep class com.example.microfeatures.** { *; }
