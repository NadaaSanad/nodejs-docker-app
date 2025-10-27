pipeline {
    agent any

    stages {
        stage('Checkout') {
            steps {
                git 'https://github.com/NadaaSanad/nodejs-docker-app.git'
            }
        }

        stage('Build Docker Image') {
            steps {
                sh 'docker build -t nodejs-docker-app .'
            }
        }

        stage('Run Container') {
            steps {
                sh '''
                docker rm -f nodejs-container || true
                docker run -d -p 3000:3000 --name nodejs-container nodejs-docker-app
                '''
            }
        }
    }
}
