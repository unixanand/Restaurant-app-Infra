pipelineJob('restaurant-ci') {
    definition {
        cpsScm {
            scm {
                git {
                    remote {
                        url('https://github.com/unixanand/restaurant-app-stcloud.git')
                    }
                    branch('*/main')
                }
            }
            scriptPath('Jenkinsfile')
        }
    }

    triggers {
        scm('* * * * *') // polling every minute (optional)
    }
}

