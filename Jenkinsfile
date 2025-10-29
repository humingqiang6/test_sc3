pipeline {
    agent any

    stages {
        stage('Build') {
            steps {
                echo 'Building...'
                // Add your build commands here
                sh 'echo "Performing build operations..."'
                // Example: sh 'mvn clean compile' for Maven projects
                // Example: sh 'npm install && npm run build' for Node.js projects
            }
        }
        
        stage('Test') {
            steps {
                echo 'Testing...'
                // Add your test commands here
                sh 'echo "Running tests..."'
                // Example: sh 'mvn test' for Maven projects
                // Example: sh 'npm test' for Node.js projects
            }
        }
    }
    
    post {
        always {
            echo 'Pipeline completed.'
        }
        success {
            echo 'Pipeline succeeded!'
        }
        failure {
            echo 'Pipeline failed!'
        }
    }
}