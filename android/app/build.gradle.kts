android {
    namespace "com.example.flavor_app_fixed"
    compileSdkVersion flutter.compileSdkVersion
    ndkVersion flutter.ndkVersion

    compileOptions {
        sourceCompatibility JavaVersion.VERSION_1_8
        targetCompatibility JavaVersion.VERSION_1_8
    }

    kotlinOptions {
        jvmTarget = '1.8'
    }

    sourceSets {
        main.java.srcDirs += 'src/main/kotlin'
    }

    defaultConfig {
        applicationId "com.example.flavor_app_fixed"
        minSdkVersion flutter.minSdkVersion
        targetSdkVersion flutter.targetSdkVersion
        versionCode flutterVersionCode.toInteger()
        versionName flutterVersionName
    }

    // 👇 AQUÍ COMIENZA LA CONFIGURACIÓN DE FLAVORS
    flavorDimensions "environment"
    productFlavors {
        dev {
            dimension "environment"
            applicationId "com.example.flavorapp.dev"
            versionNameSuffix "-dev"
        }
        qa {
            dimension "environment"
            applicationId "com.example.flavorapp.qa"
            versionNameSuffix "-qa"
        }
        prod {
            dimension "environment"
            applicationId "com.example.flavorapp"
            versionNameSuffix "-prod"
        }
    }

    signingConfigs {
        release {
            keyAlias 'osmany'
            keyPassword '12345'
            storeFile file('keystore.jks')
            storePassword '12345'
        }
    }

    buildTypes {
        debug {
            signingConfig signingConfigs.debug
        }
        release {
            signingConfig signingConfigs.release
            minifyEnabled true
            shrinkResources true
            proguardFiles getDefaultProguardFile('proguard-android-optimize.txt'), 'proguard-rules.pro'
        }
    }
}