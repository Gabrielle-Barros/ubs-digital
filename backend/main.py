
from fastapi import FastAPI
from sqlalchemy import text

from app.database import engine
from app.routers.servicos import router as servicos_router

app = FastAPI(
    title="UBS Digital",
    description="API para gerenciamento de agendamentos em UBS.",
    version="1.0.0"
)

app.include_router(servicos_router)


@app.get("/")
def inicio():
    return {
        "mensagem": "API UBS Digital funcionando!",
        "status": "online"
    }


@app.get("/teste-conexao")
def teste_conexao():
    with engine.connect() as conexao:
        conexao.execute(text("SELECT 1"))

    return {
        "mensagem": "Conexão com PostgreSQL realizada!",
        "status": "online"
    }
