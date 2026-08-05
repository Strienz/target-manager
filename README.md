# Target Manager API - Pentest Lab 🎯

Uma API RESTful desenvolvida em FastAPI e PostgreSQL, projetada para servir como laboratório de apoio a estudos de cibersegurança e gestão de alvos (targets) de pentest.

O foco principal deste projeto é demonstrar a estruturação de uma infraestrutura robusta, segura e escalável utilizando **Docker** e **Docker Compose**, aplicando conceitos avançados de conteinerização.

## 🛠️ Arquitetura e Tecnologias

- **API:** Python 3.11 + FastAPI
- **Banco de Dados:** PostgreSQL 15 (Alpine)
- **Infraestrutura:** Docker & Docker Compose

## 🔒 Boas Práticas de Infraestrutura Aplicadas

Este laboratório foi construído seguindo diretrizes de segurança e otimização:

- **Multi-stage Builds:** Separação do ambiente de compilação do ambiente de execução, resultando em uma imagem final extremamente leve e com menor superfície de ataque.
- **Princípio do Menor Privilégio:** A API roda sob um usuário não-root (`secuser`) criado especificamente para a aplicação.
- **Isolamento de Segredos:** Gerenciamento de credenciais via variáveis de ambiente (`.env`), sem senhas *hardcoded* no repositório.
- **Persistência de Dados:** Configuração de *Named Volumes* para o PostgreSQL, garantindo que os dados não sejam perdidos ao recriar os containers.
- **Rede Privada:** API e Banco de Dados se comunicam através de uma rede virtual isolada criada pelo Docker Compose (`lab_network`).

## 🚀 Como executar o projeto na sua máquina

### Pré-requisitos
- [Docker](https://www.docker.com/get-started) e Docker Compose instalados.

### Passo a passo

1. Clone este repositório:
   ```bash
   git clone [https://github.com/SEU_USUARIO/target-manager.git](https://github.com/SEU_USUARIO/target-manager.git)
   cd target-manager