local systemslab = import 'systemslab.libsonnet';


function(clf = "QDA", tag = "ml")
{
        name: 'cla:%(clf)s' % {
            clf: clf,
        },
        metadata: {          
            clf: clf,
        },
        jobs: {
            bench: {
                host: {
                    tags: [tag],
                },
                steps: [                  
                  systemslab.write_file('ml.py', importstr 'ml.py'),
                  systemslab.bash(|||
                    time python3 ml.py %(clf)s
                  ||| % {clf:clf}),
                  systemslab.bash("echo hello > model.txt"),
                  systemslab.upload_artifact("model.txt")
              ],                
            },
        },
}

