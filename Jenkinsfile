
pipeline {
    agent any

    options {
        timestamps()
        disableConcurrentBuilds()
    }

    stages {

        // Stage 1: Checkout source code from GitHub
        stage('Checkout') {
            steps {
                checkout scm
                echo 'Terraform source code checked out successfully.'
            }
        }

        // Stage 2: Check Terraform formatting
        stage('Terraform Format Check') {
            steps {
                sh 'terraform fmt -check -recursive'
            }
        }git status

        // Stage 3: Initialize Terraform
        stage('Terraform Init') {
            steps {
                dir('DEV') {
                    sh 'terraform init -backend=false -input=false'
                }
            }
        }

        // Stage 4: Validate Terraform configuration
        stage('Terraform Validate') {
            steps {
                dir('DEV') {
                    sh 'terraform validate'
                }
            }
        }

        // Stage 5: Generate Terraform execution plan
        stage('Terraform Plan') {
            steps {
                dir('DEV') {
                    sh 'terraform plan -refresh=false -input=false -lock=false'
                }
            }
        }
    }

    // Post-build actions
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
