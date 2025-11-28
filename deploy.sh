#!/bin/bash

# Скрипт развертывания ClickHouse в Kubernetes
# Использование: ./deploy.sh [namespace] [release-name]

set -e

# Параметры по умолчанию
NAMESPACE="${1:-clickhouse}"
RELEASE_NAME="${2:-clickhouse}"
CHART_PATH="./charts/clickhouse"

echo "Starting ClickHouse deployment..."
echo "Namespace: $NAMESPACE"
echo "Release name: $RELEASE_NAME"

# Проверка наличия Helm
if ! command -v helm &> /dev/null; then
    echo "Error: Helm is not installed. Please install Helm first."
    exit 1
fi

# Проверка наличия kubectl
if ! command -v kubectl &> /dev/null; then
    echo "Error: kubectl is not installed. Please install kubectl first."
    exit 1
fi

# Создание namespace если не существует
if ! kubectl get namespace "$NAMESPACE" &> /dev/null; then
    echo "Creating namespace $NAMESPACE..."
    kubectl create namespace "$NAMESPACE"
fi

# Установка ClickHouse с помощью Helm
echo "Deploying ClickHouse using Helm..."
helm upgrade --install "$RELEASE_NAME" "$CHART_PATH" \
    --namespace "$NAMESPACE" \
    --set image.tag="${CLICKHOUSE_VERSION:-23.3}" \
    --set deployment.resources.requests.memory="${MEMORY_REQUEST:-1Gi}" \
    --set deployment.resources.limits.memory="${MEMORY_LIMIT:-2Gi}"

# Ожидание запуска пода
echo "Waiting for ClickHouse pod to be ready..."
kubectl wait --for=condition=ready pod -l app=clickhouse \
    --namespace "$NAMESPACE" \
    --timeout=300s

# Получение информации о сервисе
echo "ClickHouse deployment completed!"
echo ""
echo "Connection information:"
kubectl get service "${RELEASE_NAME}-service" --namespace "$NAMESPACE"

echo ""
echo "To connect to ClickHouse:"
echo "  kubectl port-forward service/${RELEASE_NAME}-service 8123:8123 --namespace $NAMESPACE"
echo "  Then connect to: http://localhost:8123"
echo ""
echo "Default users:"
echo "  admin/admin123 (full access)"
echo "  readonly/readonly123 (read-only access)"