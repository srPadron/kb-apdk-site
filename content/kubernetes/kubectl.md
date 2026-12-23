# Kubernetes: kubectl

Sustituye `mi-namespace`, `mi-pod`, `mi-cluster` por tus valores.

## Configuración y contextos

```bash
kubectl config view
kubectl config get-contexts                  # lista de contextos
kubectl config current-context               # contexto actual
kubectl config use-context mi-cluster        # cambia el contexto por defecto
```

Referencia: https://kubernetes.io/docs/reference/kubectl/cheatsheet/#kubectl-context-and-configuration

## Namespaces

```bash
kubectl get ns
kubectl get ns -o yaml
kubectl describe ns
```

## Recursos de un namespace

```bash
# Todos los recursos (pods, services, cronjobs, replicasets...)
kubectl get all --namespace mi-namespace

# Borrar un deployment
kubectl delete deployment.apps/mi-deployment --namespace mi-namespace
```

## Pods

```bash
kubectl get po
kubectl get po -o wide
kubectl get po --show-labels
kubectl get po -l app=nginx
kubectl get po -o yaml
kubectl get po --namespace mi-namespace
kubectl get pods --field-selector status.phase=Running
kubectl describe po mi-pod
```

> `--export` está obsoleto en versiones recientes de kubectl. Para exportar un pod usa `kubectl get pod mi-pod -o yaml > mi-pod.yaml`.

## CronJobs

```bash
# Listar cronjobs
kubectl get cronjob --namespace mi-namespace

# Ver las ejecuciones (jobs)
kubectl get jobs --namespace mi-namespace

# Ejecutar un cronjob bajo demanda
kubectl create job --from=cronjob/mi-cronjob mi-cronjob-test --namespace mi-namespace
```

Referencia: https://kubernetes.io/docs/reference/generated/kubectl/kubectl-commands#-em-cronjob-em-

## Logs

```bash
kubectl logs mi-pod
kubectl logs --since=1h mi-pod
kubectl logs --tail=20 mi-pod
kubectl logs -f -c mi-contenedor mi-pod
kubectl logs mi-pod --tail=500 --namespace mi-namespace > mi-pod.log
```

## Describe y nodos

```bash
kubectl describe po mi-pod > describe_mi-pod.yml
kubectl get nodes
kubectl describe node mi-nodo
```
