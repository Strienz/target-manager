# ==========================================
# STAGE 1: O Construtor (A Oficina)
# ==========================================
FROM python:3.11-slim AS builder

WORKDIR /app

# Em projetos reais, às vezes precisamos compilar bibliotecas em C (ex: psycopg2).
# Aqui instalaríamos o 'gcc', mas não queremos ele na imagem final!
RUN apt-get update && apt-get install -y --no-install-recommends gcc build-essential

# Criamos um ambiente virtual isolado
RUN python -m venv /opt/venv
# Ativamos o ambiente virtual
ENV PATH="/opt/venv/bin:$PATH"

# Instalamos as dependências DENTRO do ambiente virtual
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# ==========================================
# STAGE 2: A Imagem Final (A Sala de Estar)
# ==========================================
FROM python:3.11-slim

WORKDIR /app

# O PULO DO GATO: Copiamos APENAS o ambiente virtual pronto do Stage 1
COPY --from=builder /opt/venv /opt/venv

# Ativamos o ambiente virtual copiado
ENV PATH="/opt/venv/bin:$PATH"

# Copiamos o nosso código limpo (o .dockerignore garante que nada extra venha)
COPY . .

# Criamos o usuário sem privilégios para segurança
RUN useradd -m secuser
USER secuser

EXPOSE 8000

CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]