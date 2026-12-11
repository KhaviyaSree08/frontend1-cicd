pipeline {
    agent any

    environment {
        // Replace with your Docker Hub username and repository.
        IMAGE_NAME = 'DOCKERHUB_USERNAME/frontend-cicd'
        IMAGE_TAG = 'latest'

        // Set this to your EC2 public IPv4 address in Jenkins,
        // or replace the placeholder before running the pipeline.
        EC2_HOST = 'EC2_PUBLIC_IP'
        EC2_USER = 'ubuntu'
    }

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Build Docker Image') {
            steps {
                sh 'docker build -t $IMAGE_NAME:$IMAGE_TAG .'
            }
        }

        stage('Push to Docker Hub') {
            steps {
                withCredentials([usernamePassword(
                    credentialsId: 'dockerhub-creds',
                    usernameVariable: 'DOCKERHUB_USER',
                    passwordVariable: 'DOCKERHUB_TOKEN'
                )]) {
                    sh '''
                        echo "$DOCKERHUB_TOKEN" | docker login -u "$DOCKERHUB_USER" --password-stdin
                        docker push "$IMAGE_NAME:$IMAGE_TAG"
                        docker logout
                    '''
                }
            }
        }

        stage('Deploy to AWS EC2') {
            steps {
                // Add an SSH private-key credential in Jenkins with ID: ec2-ssh-key.
                // The EC2 security group must allow SSH from the Jenkins host.
                sshagent(credentials: ['ec2-ssh-key']) {
                    sh '''
                        ssh -o StrictHostKeyChecking=accept-new $EC2_USER@$EC2_HOST '
                            docker pull DOCKERHUB_USERNAME/frontend-cicd:latest &&
                            (docker stop frontend-app || true) &&
                            (docker rm frontend-app || true) &&
                            docker run -d --name frontend-app --restart unless-stopped -p 80:80 DOCKERHUB_USERNAME/frontend-cicd:latest
                        '
                    '''
                }
            }
        }
    }

    post {
        success {
            echo 'Frontend image pushed and deployment command completed.'
        }
        failure {
            echo 'Pipeline failed. Check the stage logs above.'
        }
    }
}
