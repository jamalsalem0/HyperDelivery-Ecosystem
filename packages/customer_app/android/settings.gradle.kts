pluginManagement {
    val flutterSdkPath =
        run {
            val properties = java.util.Properties()
            file("local.properties").inputStream().use { properties.load(it) }
            val flutterSdkPath = properties.getProperty("flutter.sdk")
            require(flutterSdkPath != null) { "flutter.sdk not set in local.properties" }
            flutterSdkPath
        }

    includeBuild("$flutterSdkPath/packages/flutter_tools/gradle")

    repositories {
        google()
        mavenCentral() // 💡 تم التصحيح هنا لإرجاعها الأصلية
        gradlePluginPortal()
    }
}

plugins {
    id("dev.flutter.flutter-plugin-loader") version "1.0.0"
    id("com.android.application") version "9.0.1" apply false
    // START: FlutterFire Configuration
    id("com.google.gms.google-services") version("4.3.15") apply false
    // END: FlutterFire Configuration
    id("org.jetbrains.kotlin.android") version "2.3.20" apply false
}

include(":app")

gradle.afterProject {
    if (plugins.hasPlugin("com.android.application") || plugins.hasPlugin("com.android.library")) {
        val androidExtension = extensions.findByName("android")
        if (androidExtension != null) {
            try {
                // تعديل الـ Compile SDK
                val compileSdkMethod = androidExtension.javaClass.getMethod("setCompileSdk", Int::class.javaPrimitiveType)
                compileSdkMethod.invoke(androidExtension, 36)
                
                // الوصول إلى الـ DefaultConfig وتعديل الـ Target SDK
                val defaultConfigMethod = androidExtension.javaClass.getMethod("getDefaultConfig")
                val defaultConfig = defaultConfigMethod.invoke(androidExtension)
                val targetSdkMethod = defaultConfig.javaClass.getMethod("setTargetSdk", java.lang.Integer::class.java)
                targetSdkMethod.invoke(defaultConfig, 36)
            } catch (e: Exception) {
                try {
                    val oldCompileMethod = androidExtension.javaClass.getMethod("compileSdkVersion", Int::class.javaPrimitiveType)
                    oldCompileMethod.invoke(androidExtension, 36)
                    val defaultConfigMethod = androidExtension.javaClass.getMethod("getDefaultConfig")
                    val defaultConfig = defaultConfigMethod.invoke(androidExtension)
                    val oldTargetMethod = defaultConfig.javaClass.getMethod("setTargetSdkVersion", Int::class.javaPrimitiveType)
                    oldTargetMethod.invoke(defaultConfig, 36)
                } catch (ex: Exception) {
                    // تجاهل
                }
            }
        }
    }
}