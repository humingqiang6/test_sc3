// Groovy DSL definition for a build task
class BuildTask {
    String name
    String description = ""
    List<String> dependencies = []
    Closure action
    
    void name(String name) {
        this.name = name
    }
    
    void description(String description) {
        this.description = description
    }
    
    void dependsOn(String... tasks) {
        dependencies.addAll(tasks)
    }
    
    void doLast(Closure action) {
        this.action = action
    }
}

class BuildTaskDsl {
    List<BuildTask> tasks = []
    
    BuildTask task(String name, @DelegatesTo(BuildTask) Closure closure) {
        def buildTask = new BuildTask()
        buildTask.name(name)
        closure.delegate = buildTask
        closure()
        tasks << buildTask
        return buildTask
    }
    
    void executeTask(String taskName) {
        def task = tasks.find { it.name == taskName }
        if (task) {
            println "Executing task: ${task.name}"
            println "Description: ${task.description}"
            if (task.dependencies) {
                println "Dependencies: ${task.dependencies.join(', ')}"
            }
            
            // Execute dependencies first
            task.dependencies.each { depName ->
                executeTask(depName)
            }
            
            // Execute the task action
            if (task.action) {
                task.action()
            }
            println "Task ${task.name} completed."
        } else {
            println "Task ${taskName} not found!"
        }
    }
    
    void listTasks() {
        println "Available tasks:"
        tasks.each { task ->
            println " - ${task.name}: ${task.description}"
        }
    }
}

// Example usage of the DSL
def buildSystem = new BuildTaskDsl()

// Define some build tasks
buildSystem.task('compile') {
    description 'Compiles the source code'
    doLast {
        println 'Compiling source files...'
        // Simulate compilation process
        println 'Compilation completed successfully.'
    }
}

buildSystem.task('test') {
    description 'Runs unit tests'
    dependsOn 'compile'
    doLast {
        println 'Running unit tests...'
        // Simulate test execution
        println 'All tests passed.'
    }
}

buildSystem.task('package') {
    description 'Packages the application'
    dependsOn 'test'
    doLast {
        println 'Packaging application...'
        // Simulate packaging process
        println 'Application packaged successfully.'
    }
}

buildSystem.task('deploy') {
    description 'Deploys the application'
    dependsOn 'package'
    doLast {
        println 'Deploying application...'
        // Simulate deployment process
        println 'Application deployed successfully.'
    }
}

// List all available tasks
buildSystem.listTasks()

// Execute a specific task (this will also execute its dependencies)
// Uncomment the line below to execute the deploy task and its dependencies
// buildSystem.executeTask('deploy')