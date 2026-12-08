
podTemplate(yaml: '''
apiVersion: v1
kind: Pod
spec:
  containers:
  - name: maven
    image: maven:3.9-eclipse-temurin-21
    command:
    - sleep
    args:
    - 99d

  - name: kaniko
    image: martizih/kaniko:v1.28.6-debug
    command:
    - sleep
    args:
    - 99d
    volumeMounts:
    - name: kaniko-secret
      mountPath: /kaniko/.docker
      readOnly: true

  restartPolicy: Never

  volumes:
  - name: kaniko-secret
    secret:
      secretName: dockercred
      items:
      - key: .dockerconfigjson
        path: config.json
''') {
    node(POD_LABEL) {

        stage('Get Simple Hello World App') {
            checkout scm

            container('maven') {
                stage('Test Hello World App') {
                    sh '''
                        echo "Testing Hello World App"
                        pwd
                        ls -la
                        test -s Dockerfile
                        test -s index.html
                        grep -q "Hello" index.html
                        echo "Tests passed"
                    '''
                }
            }
        }

        stage('Build Hello World App') {
            container(name: 'kaniko', shell: '/busybox/sh') {
                stage('Upload to DockerHub') {
                    sh '''
                        /kaniko/executor --context "dir://$(pwd)" --dockerfile "$(pwd)/Dockerfile" --destination "antonmaario/90daysofdevops:$BUILD_ID" --destination "antonmaario/90daysofdevops:latest"
                    '''
                }
            }
        }
    }
}
