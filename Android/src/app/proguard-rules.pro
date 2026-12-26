# Keep native entry points and their declaring classes for JNI name lookup.
-keepclasseswithmembernames,includedescriptorclasses class * {
    native <methods>;
}

# SmolLM JNI bridge uses native methods and runtime library loading.
-keep class com.jegly.offlineLLM.smollm.** { *; }

# Model allowlist and model metadata are parsed reflectively by Gson.
-keep class com.google.ai.edge.gallery.data.** { *; }

# Preserve generic signatures and runtime annotations used by serializers and DI.
-keepattributes Signature,*Annotation*,InnerClasses,EnclosingMethod
