kind create cluster --config "./kind-cluster-config.yaml"

kubectl create -f "https://github.com/kubevirt/kubevirt/releases/download/v1.7.0/kubevirt-operator.yaml"

kubectl create -f "https://github.com/kubevirt/kubevirt/releases/download/v1.7.0/kubevirt-cr.yaml"

kubectl get kubevirt.kubevirt.io/kubevirt -n kubevirt -o=jsonpath="{.status.phase}"

kubectl get all -n kubevirt

kubectl --namespace vms apply \
    --filename vm.yaml