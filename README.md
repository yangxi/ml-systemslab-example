`helloworld.jsonnet` is a spec example showing how to use the bash step to print out a message and the systemslab.upload_artifact() to upload a file as the artifact.
```
# submit helloworld.jsonnet to a Systemslab server on localhost and check the experiment output
 systemslab --systemslab-url http://localhost submit --tail ./helloworld.jsonnet
```

`ml.jsonne`t` is a spec copying the ml.py to the agent machine and calling the script in the bash step.

```
# submit ml.jsonnet to a localhost Systemslab server 
systemslab --systemslab-url http://localhost submit ./ml.jsonnet
```

`ml.jsonnet` accepts one parameter `clf`. `classfiler.json` has a list of `clf` parameters that we want to test one by one and each one with one separate experiment. We can generate a list of experiments with systemslab sweep 
```
# generate experiments to sweep parameters in classfiler.json and put the experiments in a context called classfiler
systemslab --systmeslab-url http://localhost sweep --name classfiler ml.jsonnet classfiler.json
```