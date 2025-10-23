#!/bin/bash

# 检查是否已安装Java
if ! command -v java &> /dev/null; then
    echo "Java is required but not installed. Please install Java first."
    exit 1
fi

# 检查是否已安装Gradle
if command -v gradle &> /dev/null; then
    echo "Using Gradle to run the Kotlin application..."
    gradle run
else
    echo "Gradle not found. Attempting to compile and run directly with Kotlin..."
    
    # 检查是否已安装Kotlin编译器
    if ! command -v kotlinc &> /dev/null; then
        echo "Kotlin compiler not found. Attempting to run with Java compilation..."
        
        # 编译Kotlin文件
        echo "Compiling Kotlin file..."
        java -cp "/usr/share/java/kotlin-compiler.jar:." kotlin.jvm.internal.UnsafeLazyImpl.kt 2>/dev/null || \
        java -cp ".:/usr/local/lib/kotlin-compiler.jar" kotlin.jvm.internal.UnsafeLazyImpl.kt 2>/dev/null || \
        echo "Could not find Kotlin compiler. Please install Kotlin."
    else
        echo "Compiling with kotlinc..."
        kotlinc NetworkRequestExample.kt -include-runtime -d NetworkRequestExample.jar
        
        if [ -f "NetworkRequestExample.jar" ]; then
            echo "Running Kotlin application..."
            java -jar NetworkRequestExample.jar
        else
            echo "Compilation failed."
        fi
    fi
fi