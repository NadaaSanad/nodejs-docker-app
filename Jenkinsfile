pipeline {
    agent any

    environment {
        DOCKER_IMAGE = "nodejs-docker-app"
        DOCKER_TAG = "latest"
    }

    stages {
        stage('Checkout') {
            steps {
                echo "Checking out source code from GitHub..."
                git branch: 'main', url: 'https://github.com/NadaaSanad/nodejs-docker-app.git'
            }
        }

        stage('Build Docker Image') {
            steps {
                echo "Building Docker image..."
                sh 'docker build -t $DOCKER_IMAGE:$DOCKER_TAG .'
            }
        }

        stage('Run Container') {
            steps {
                echo "Running Docker container..."
                sh '''
                docker ps -q --filter "name=nodejs-app" | grep -q . && docker stop nodejs-app && docker rm nodejs-app || true
                docker run -d -p 3000:3000 --name nodejs-app $DOCKER_IMAGE:$DOCKER_TAG
                '''
            }
        }

        stage('Clean Up') {
            steps {
                echo "Cleaning up old images..."
                sh 'docker image prune -f'
            }
        }
    }

    post {
        success {
            echo "Pipeline executed successfully!"
        }
        failure {
            echo "Pipeline failed"
        }
    }
}
