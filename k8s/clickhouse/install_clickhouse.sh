helm repo add clickhouse https://charts.clickhouse.com/

helm repo update

helm install clickhouse clickhouse/clickhouse  --namespace langfuse

kubectl get pods -n langfuse
