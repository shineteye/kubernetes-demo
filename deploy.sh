set -e

NAME="kubernetes-demo-api"
USERNAME="ciscokun"
IMAGE="$USERNAME/$NAME:latest"

echo "---------------------------"
echo "Building Dcoker image ..."
echo "---------------------------"
docker build -t $IMAGE .

echo "---------------------------"
echo "Pushing image to Docker Hub ..."
echo "---------------------------"
docker push $IMAGE

echo "---------------------------"
echo "Applying Kubernetes manifest"
echo "---------------------------"
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml

echo "---------------------------"
echo "Getting PODS"
echo "---------------------------"
kubectl get pods

echo "---------------------------"
echo "Getting SERVICES"
echo "---------------------------"
kubectl get services


echo "---------------------------"
echo "FETCHING THE MAIN SERVICE $NAME"
echo "---------------------------"
kubectl get services $NAME-service