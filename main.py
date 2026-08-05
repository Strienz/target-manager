from fastapi import FastAPI
import os

app = FastAPI(title="Target Manager API - Pentest Lab")

@app.get("/")
def read_root():
    # A API ainda lê a variável secretamente para uso interno
    db_url = os.getenv("DATABASE_URL")
    
    # Mas agora retornamos apenas se a configuração existe ou não (sem mostrar o valor)
    is_db_configured = db_url is not None

    return {
        "status": "online",
        "message": "API de Gestão de Alvos Operacional",
        "database_ready": is_db_configured
    }