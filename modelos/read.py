import streamlit as st
import pandas as pd

def Read(cursor, conexao):
    st.write("Relatório de alunos cadastrados:")
    comando = f'SELECT * FROM alunos'
    cursor.execute(comando)
    resultado = cursor.fetchall() # ler o banco de dados


    if resultado:

        colunas = [
    "ID",
    "Nome",
    "Profissão",
    "Nascimento",
    "Sexo",
    "Peso",
    "Altura",
    "Nacionalidade",
    "Curso Preferido"
]

        df = pd.DataFrame(resultado, columns=colunas)

        df["Nascimento"] = pd.to_datetime(df["Nascimento"], errors="coerce").dt.strftime("%d/%m/%Y").fillna("")

        st.dataframe(df, hide_index=True)

    else:
        st.info("Nenhum aluno cadastrado.")