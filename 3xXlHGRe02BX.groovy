// Sample Groovy DSL for a build task
def buildTask = {
    name = "MyBuildTask"
    sourceDirectories = ["src/main/groovy", "src/main/resources"]
    outputDirectory = "build/classes"
    
    dependencies {
        compile "org.codehaus.groovy:groovy:3.0.9"
        testCompile "org.spockframework:spock-core:2.0-groovy-3.0"
    }
    
    compileOptions {
        sourceCompatibility = "11"
        targetCompatibility = "11"
    }
    
    tasks {
        compile {
            description = "Compile the source code"
            action = {
                println "Compiling Groovy source files..."
                // Compilation logic would go here
            }
        }
        
        test {
            description = "Run unit tests"
            dependsOn = ["compile"]
            action = {
                println "Running tests..."
                // Test execution logic would go here
            }
        }
        
        packageTask {
            description = "Package the compiled code"
            dependsOn = ["test"]
            action = {
                println "Packaging application..."
                // Packaging logic would go here
            }
        }
    }
}

// Execute the build task
buildTask()