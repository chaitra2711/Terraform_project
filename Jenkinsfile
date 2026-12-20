
pipeline {
    agent any

    options {
        timestamps()
        disableConcurrentBuilds()
    }

    stages {

        stage('Checkout') {
            steps {
                checkout scm
                echo 'Terraform source code checked out successfully.'
            }
        }

        stage('Terraform Format Check') {
            steps {
                sh 'terraform fmt -check -recursive'
            }
        }

        stage('Terraform Init') {
            steps {
                dir('DEV') {
                    sh 'terraform init -backend=false -input=false'
                }
            }
        }

        stage('Terraform Validate') {
            steps {
                dir('DEV') {
                    sh 'terraform validate'
                }
            }
        }

        stage('Terraform Plan') {
            steps {
                dir('DEV') {
                    sh 'terraform plan -refresh=false -input=false -lock=false'
                }
            }
        }
    }

    post {
        success {
            echo 'SUCCESS: Terraform CI pipeline completed successfully.'
        }

        failure {
            echo 'FAILED: Please check the Jenkins console output.'
        }

        always {
            echo 'Terraform CI pipeline execution completed.'
        }
    }
}
