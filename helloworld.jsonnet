local systemslab = import 'systemslab.libsonnet';


function(msg="hello world", tag="ml")
{
        name: 'experiment name msg:%(msg)s tag:%(tag)s' % {msg: msg, tag: tag},
        metadata: {
            msg: msg,
        },
        jobs: {
            jobname: {
                host: {
                    tags: [tag],
                },
                steps: [
                  # In the bash step, systemslab sets the global variable JOBNAME_ADDR to the address of the host running the job
                  systemslab.bash(|||                  
                    echo Running on host ${JOBNAME_ADDR}                    
                    echo %(msg)s | tee msg.txt                    
                  ||| % {msg: msg}),                  
                  systemslab.upload_artifact("msg.txt"),
              ],
            },
        },
}

