pipeline {
    agent any

    stages {
        stage('Checkout'){
            steps{
                git branch:'main',url:'https://github.com/rohanshinde2004/Sparktech-demo-project.git'
            }
        }
        stage('Build Docker Image'){
            steps{
                sh '''
                    docker build -t sparktech-demo:v1.0 .
                    '''
            }
        }
        stage('Run Docker Container'){
            steps{
                sh '''
                    docker run -d -p 8086:8080 --name sparktech-demo-container sparktech-demo:v1.0
                    '''
            }
        }
    }
}
