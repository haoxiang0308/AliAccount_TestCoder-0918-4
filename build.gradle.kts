plugins {
    kotlin("jvm") version "1.8.0"
    application
}

repositories {
    mavenCentral()
}

dependencies {
    implementation("org.jetbrains.kotlinx:kotlinx-coroutines-core:1.6.4")
    // 如果需要真实的网络请求，可以添加
    // implementation("io.ktor:ktor-client-core:2.0.0")
    // implementation("io.ktor:ktor-client-cio:2.0.0")
}

application {
    mainClass.set("NetworkRequestExampleKt")
}