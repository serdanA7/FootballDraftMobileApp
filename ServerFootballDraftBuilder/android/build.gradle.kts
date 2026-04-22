/*allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

// Use a unique build folder for this project based on the root project name
val newBuildDir: Directory = rootProject.layout.buildDirectory
    // Instead of forcing "../../build", make it project-specific
    .dir("../../build-${rootProject.name}")
    .get()

rootProject.layout.buildDirectory.value(newBuildDir)

// Configure subprojects safely with unique build folders too
subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}

// Make sure subprojects depend on the main app project if needed
subprojects {
    project.evaluationDependsOn(":app")
}

// Safe clean task
tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
*/
allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

// 🧹 Use Flutter’s default build directory instead of a custom one.
// This ensures the .apk is generated in build/app/outputs/flutter-apk/
rootProject.layout.buildDirectory.set(file("../build"))

// Configure subprojects to use their default build folders
subprojects {
    project.layout.buildDirectory.set(file("${rootProject.buildDir}/${project.name}"))
    project.evaluationDependsOn(":app")
}

// Clean task (standard Flutter behavior)
tasks.register<Delete>("clean") {
    delete(rootProject.buildDir)
}
