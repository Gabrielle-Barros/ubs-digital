from fastapi import FastAPI

app = FastAPI(
    title="UBS Digital",
    description="API para gerenciamento de agendamentos em Unidades Básicas de Saúde.",
    version="1.0.0"
)


@app.get("/")
def inicio():
    return {
        "mensagem": "API UBS Digital funcionando!",
        "status": "online"
    }