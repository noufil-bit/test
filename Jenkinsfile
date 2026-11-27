pipeline{
    agent any
    stages{
        stage("Terraform Initialize"){
            steps{
                withCredentials([[ $class: 'AmazonWebServicesCredentialsBinding', credentialsId: 'aws_cred']]){
                bat 'terraform --version'
                bat 'terraform init'
            }
        }
        }
        stage("Terraform valid check"){
            steps{
                withCredentials([[ $class: 'AmazonWebServicesCredentialsBinding', credentialsId: 'aws_cred']]){
                bat 'terraform fmt'
                bat 'terraform validate'
            }
        }
        }
        stage("Terraform Plan"){
            steps{
                withCredentials([[ $class: 'AmazonWebServicesCredentialsBinding', credentialsId: 'aws_cred']]){
                bat 'terraform plan'
            }
        }
        }
        stage("Terraform Apply"){
            steps{
                withCredentials([[ $class: 'AmazonWebServicesCredentialsBinding', credentialsId: 'aws_cred']]){
                bat 'terraform apply -auto-approve'
            }
        }
        }
            post{
                always{
                    echo "========always========"
                }
                success{
                    echo "========A executed successfully========"
                }
                failure{
                    echo "========A execution failed========"
                }
            }
        }
}