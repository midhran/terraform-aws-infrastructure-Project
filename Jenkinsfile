
pipeline {
    agent { label 'slave' }

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Build and Validate') {
            steps {
                sh '''
                    cd employee-app
                    python3 -m venv venv
                    . venv/bin/activate
                    pip install -r requirements.txt
                    pip check
                    python -m py_compile app.py
                '''
            }
        }

        stage('Deploy') {
            steps {
                sh '''
                    cd employee-app

                    scp -i ~/.ssh/employee-deploy-key \
                    -o BatchMode=yes \
                    -o StrictHostKeyChecking=yes \
                    app.py deployuser@10.0.1.142:/home/deployuser/deployment/

                    ssh -i ~/.ssh/employee-deploy-key \
                    -o BatchMode=yes \
                    -o StrictHostKeyChecking=yes \
                    deployuser@10.0.1.142 \
                    'sudo -n /usr/local/bin/deploy-employee-app.sh'
                '''
            }
        }

        stage('Health Check') {
            steps {
                sh '''
                    curl -f --retry 5 --retry-delay 2 --retry-all-errors \
                    http://10.0.1.142/ -o /dev/null
                    echo "Application is healthy"
                '''
            }
        }
    }

    post {
        success {
            echo 'CI/CD Pipeline Successful'
        }
        failure {
            echo 'CI/CD Pipeline Failed'
        }
    }
}
