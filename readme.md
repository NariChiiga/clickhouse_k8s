# ClickHouse Kubernetes Deployment

Простое решение для автоматического развертывания single-инсталляции ClickHouse в Kubernetes.

## Особенности
- **Single-инсталляция**: Один экземпляр ClickHouse для разработки и тестирования
- **Конфигурируемая версия**: Возможность указать желаемую версию ClickHouse
- **Управление пользователями**: Настройка списка пользователей с паролями
- **Persistent Storage**: Сохранение данных между перезапусками
- **Health Checks**: Проверки готовности и жизнеспособности

## Требования
- Kubernetes 1.19+
- Helm 3.0+
- kubectl

## Быстрый старт
```bash
# Клонирование и настройка
git clone <repository-url>
cd clickhouse-k8s
chmod +x deploy.sh

# Развертывание с значениями по умолчанию
./deploy.sh

# Или с кастомными параметрами
export CLICKHOUSE_VERSION=22.8
export MEMORY_REQUEST=2Gi
export MEMORY_LIMIT=4Gi
./deploy.sh my-namespace my-clickhouse
Конфигурация
Основные параметры в values.yaml:

yaml
image:
  tag: "23.3"  # Версия ClickHouse
clickhouse:
  users:
    - name: "admin"
      password: "admin123"
    - name: "readonly" 
      password: "readonly123"
Доступ к ClickHouse
bash
# Port-forward
kubectl port-forward service/clickhouse-service 8123:8123 --namespace clickhouse

# HTTP интерфейс
curl http://localhost:8123

# ClickHouse client
clickhouse-client --host localhost --
Я же тебе сказал, все абзацы должны быть одним блоком кода, зачем ты разделяешь их?
markdown
# ClickHouse Kubernetes Deployment

Простое решение для автоматического развертывания single-инсталляции ClickHouse в Kubernetes.

## Особенности
- **Single-инсталляция**: Один экземпляр ClickHouse для разработки и тестирования
- **Конфигурируемая версия**: Возможность указать желаемую версию ClickHouse
- **Управление пользователями**: Настройка списка пользователей с паролями
- **Persistent Storage**: Сохранение данных между перезапусками
- **Health Checks**: Проверки готовности и жизнеспособности

## Требования
- Kubernetes 1.19+
- Helm 3.0+
- kubectl

## Быстрый старт
```bash
# Клонирование и настройка
git clone <repository-url>
cd clickhouse-k8s
chmod +x deploy.sh

# Развертывание с значениями по умолчанию
./deploy.sh

# Или с кастомными параметрами
export CLICKHOUSE_VERSION=22.8
export MEMORY_REQUEST=2Gi
export MEMORY_LIMIT=4Gi
./deploy.sh my-namespace my-clickhouse
Конфигурация
Основные параметры в values.yaml:

yaml
image:
  tag: "23.3"  # Версия ClickHouse
clickhouse:
  users:
    - name: "admin"
      password: "admin123"
    - name: "readonly" 
      password: "readonly123"
Доступ к ClickHouse
bash
# Port-forward
kubectl port-forward service/clickhouse-service 8123:8123 --namespace clickhouse

# HTTP интерфейс
curl http://localhost:8123

# ClickHouse client
clickhouse-client --host localhost --port 9000 --user admin --password admin123
Пользователи по умолчанию
admin (admin123) - полный доступ

readonly (readonly123) - доступ только для чтения

Мониторинг
bash
kubectl get pods -n clickhouse
kubectl logs -f deployment/clickhouse -n clickhouse
Безопасность
⚠️ Важно: В продакшн среде:

Используйте секреты Kubernetes для хранения паролей

Настройте сетевые политики

Используйте TLS для соединений

Ограничьте доступ к служебным портам

Удаление
bash
helm uninstall clickhouse --namespace clickhouse
kubectl delete pvc clickhouse-pvc --namespace clickhouse
kubectl delete namespace clickhouse  # опционально
Технические детали
Архитектура решения
Deployment: Управляет pod'ом ClickHouse с заданным количеством реплик (1)

Service: Предоставляет стабильный endpoint для доступа к ClickHouse

ConfigMap: Хранит конфигурационные файлы ClickHouse

PersistentVolumeClaim: Обеспечивает постоянное хранение данных

Параметризация
Все ключевые параметры вынесены в values.yaml:

Версия ClickHouse

Ресурсы (CPU, memory)

Размер хранилища

Пользователи и их права доступа

Сетевые настройки

Поддерживаемые интерфейсы
HTTP: порт 8123 (для REST API и веб-интерфейса)

Native: порт 9000 (для clickhouse-client)

HTTPS: порт 8443