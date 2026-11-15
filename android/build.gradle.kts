allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}
subprojects {
    afterEvaluate {
        if (project.hasProperty("android")) {
            project.extensions.configure<com.android.build.gradle.BaseExtension>("android") {
                // 1. Our previous fix for the namespace
                if (namespace == null) {
                    namespace = project.group.toString()
                }
                // Only the legacy Isar plugin needs this compatibility override.
                // The application and current plugins keep Flutter's compile SDK.
                if (project.name == "isar_flutter_libs") {
                    compileSdkVersion(34)
                    // Isar 3 ships an old package= manifest attribute. AGP 8+
                    // takes the namespace from Gradle; use an equivalent local
                    // manifest instead of modifying the global package cache.
                    sourceSets.getByName("main").manifest.srcFile(
                        rootProject.file("compat/isar/AndroidManifest.xml")
                    )
                }
            }
        }
    }
    
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}





