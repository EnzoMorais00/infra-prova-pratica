
# 📘 Infra Prova Prática

Este projeto demonstra a construção de uma **API Flask** simples, empacotada em **Docker**, orquestrada em **Kubernetes (Kind)** e com **infraestrutura simulada via Terraform + LocalStack** (S3 e IAM).

---

## 🚀 Estrutura do Projeto

infra-prova-pratica/
├── api/
│   ├── app.py
│   ├── requirements.txt
│   └── Dockerfile
├── k8s/
│   ├── deployment.yaml
│   └── service.yaml
├── terraform/
│   ├── main.tf
│   └── variables.tf
└── README.md

---

## 🐍 API Flask

### ▶️ Rodar localmente
cd api
pip install -r requirements.txt
python app.py

### 🔌 Endpoints:
- **GET /** → status da API  
- **POST /sum** → soma dois números  
  **Exemplo JSON:** `{ "a": 2, "b": 3 }`

---

## 🐳 Docker

### 📦 Build e executar
cd api
docker build -t infra-prova-api:latest .
docker run -p 5000:5000 infra-prova-api:latest

### 🧪 Testar
curl http://localhost:5000/
curl -X POST http://localhost:5000/sum -H "Content-Type: application/json" -d '{"a":5,"b":7}'

---

## ☸️ Kubernetes (Kind)

### 📥 Carregar imagem no Kind
kind load docker-image infra-prova-api:latest --name dev-cluster

### 🚀 Aplicar manifests
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml

### 🔎 Verificar
kubectl get pods
kubectl get svc

### 🌐 Port-forward
kubectl port-forward deployment/infra-prova-api 5000:5000

---

## 🌩️ Terraform + LocalStack

### ▶️ Subir LocalStack
localstack start -d

### 📌 Provisionar recursos
cd terraform
terraform init
terraform apply -auto-approve

### ✅ Recursos criados automaticamente:
- Bucket **S3:** `infra-prova-bucket`
- Usuário **IAM:** `infra-prova-user`

### 🧪 Testar com AWS CLI
echo "teste infraestrutura" > teste.txt
aws --endpoint-url=http://localhost:4566 s3 cp teste.txt s3://infra-prova-bucket/
aws --endpoint-url=http://localhost:4566 s3 ls s3://infra-prova-bucket/

---

## ✅ Conclusão Final
Este projeto integra Docker, Kubernetes, Terraform e AWS simulada com LocalStack para fins práticos e acadêmicos.
