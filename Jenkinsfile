pipeline {
    agent any

    environment {
        // Vault password stored in Jenkins as a "Secret file" credential (never in Git)
        ANSIBLE_VAULT_PASSWORD_FILE = credentials('ansible-vault-password')
    }

    stages {

        stage('Checkout') {
            steps {
                git branch: 'main',
                    url: 'https://github.com/fuadadeys05-blip/ansible-lab2.git'
            }
        }

        stage('Validate') {
            steps {
                sh 'ansible-playbook --syntax-check playbooks/site.yml'
            }
        }

        stage('Deploy') {
            steps {
                sh 'ansible-playbook playbooks/site.yml'
            }
        }
    }
}
