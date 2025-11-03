# Cluster Setup steps

## 1) Create Cluster:

## 2) Connect Cluster from local:
- **update kubeconfig**: 
    > aws eks update-kubeconfig --name <EKS name> --region <region>
- **Check Connection**: 
    > kubectl get pods -A
    > kubectl get pods -o wide
## 3) Run the POD in Kubernetes Cluster:
- ### a) Create a namespace in kubernetes:
    Creating small division in my kubernetes cluster

    > kubectl create ns <an unique name/string>

    now check what all namespaces are created into the the Cluster
    > kubectl get ns
- ### b) Use below YAML : run-POD.yaml
    > kubectl apply -f <full path of the run-pod.yaml(e.g. C:\users\..\run-pod.yaml)>
    
    in above command "-f" denotes the the **file** that you are refering.

- ### c) Use below command to check if POD is running:
    > kubectl get pods -n <namespace(e.g. uniqueanmespace)>

    here "-n" denotes the name of the namespace you refering.
- ### d) check if nginx is running:
    > kubectl port-forward pod/multi-container-example 8081:80


# Deployment.yaml creates Replica set further Replicaset creates PODs.

## 4) Create a file deployment.yaml and apply:
    can refer pcatalog-deployment-demo.yaml
    also follow the video of 4th Oct for necessary changes
- create deployment

        > kubectl apply -f deployment.yaml 
- if you need to delete deployment
    > kubectl delete deployment <@deployment name> -n <@your namespace>

## 5) Create a Cluster IP service:
- pcatalog-service-cip-demo.yaml

    > kubectl apply -f pcatalog-service-cip-demo.yaml
- Check if the Service is created:
    > kubectl get service -n <@namespace>

- go inside a POD and run **apt update** command
    > kubectl exec -it <@POD name> -n <@namespace> -- bash
    - if not working
    > > kubectl exec -it <@POD name> -n <@namespace> -- /bin/bash
    - here "it" stand for interactive terminal.
- now run **apt update** command
- then run **apt install curl** command
- now run > curl http://<@service-name>.<@namespace>

## 6) Deploy Node-port

![catalog service](image.png)

## Create load balancer
- to create LB, apply pcatalog-service-lb-demo.yaml
  - add namespace to the file
  - and delete anotation part
    > kubectl apply -f <>
- now open AWS client and check if load balancers are created and what type of LB it is.
- then run the below command to get service details:
    > kubectl get service -n <@namespace>
- then copy the DNS of your LB and check in web browser.
- now modify the pcatalog-service-lb-demo.yaml by adding annotation part
- recreate load balancer
    > kubectl apply -f <>
