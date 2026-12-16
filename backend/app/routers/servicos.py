from fastapi import APIRouter, Depends
from sqlalchemy import text
from sqlalchemy.orm import Session

from app.database import get_db

router = APIRouter(
    prefix="/servicos",
    tags=["Serviços"]
)


@router.get("/")
def listar_servicos(db: Session = Depends(get_db)):
    consulta = text("""
        SELECT
            id,
            nome,
            ativo
        FROM servico
        ORDER BY nome;
    """)

    resultado = db.execute(consulta)

    return [
        dict(linha._mapping)
        for linha in resultado
    ]