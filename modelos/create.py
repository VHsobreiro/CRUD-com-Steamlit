import datetime
import streamlit as st
import mysql.connector

def Create(cursor, conexao):
    st.write("Cadastro de novo aluno")

    nome = st.text_input("Informe o nome do aluno:")
    profissao = st.text_input("Informe a profissão:")
    nascimento = st.date_input(
        "Informe a data de nascimento:",
        value=datetime.date(2005, 1, 1),
        min_value=datetime.date(1920, 1, 1),
        max_value=datetime.date.today(),
    )
    sexo = st.selectbox("Sexo:", ["M", "F"])
    peso = st.number_input("Informe o peso (kg):", min_value=0.0, step=0.1, format="%.2f")
    altura = st.number_input("Informe a altura (m):", min_value=0.0, step=0.01, format="%.2f")
    nacionalidade = st.text_input("Nacionalidade:", value="Brasil")
    cursopreferido = st.number_input("ID do curso preferido:", min_value=0, step=1)

    if st.button("Cadastrar Aluno"):
        if nome.strip():
            data_sql = nascimento.strftime("%Y-%m-%d")
            curso_sql = cursopreferido if cursopreferido > 0 else None

            comando = """
                INSERT INTO alunos
                (nome, profissao, nascimento, sexo, peso, altura, nacionalidade, cursopreferido)
                VALUES (%s, %s, %s, %s, %s, %s, %s, %s)
            """
            valores = (
                nome.strip(),
                profissao.strip() or None,
                data_sql,
                sexo,
                peso if peso > 0 else None,
                altura if altura > 0 else None,
                nacionalidade.strip() or "Brasil",
                curso_sql,
            )

            try:
                cursor.execute(comando, valores)
                conexao.commit()
                st.success("Aluno cadastrado com sucesso.")
            except mysql.connector.Error as err:
                st.error(f"Erro ao cadastrar aluno: {err}")
        else:
            st.error("Por favor, informe um nome válido.")