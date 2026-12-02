import streamlit as st
import mysql.connector

from modelos.create import Create
from modelos.read import Read
from modelos.update import Update
from modelos.delete import Delete

conexao = mysql.connector.connect(
    host="localhost",
    port=3307,
    user="root",
    password="senac",
    database="cadastro"
)

cursor = conexao.cursor()

def main():
    st.title("Sistema de Cadastro com CRUD")

    menu = [
        "Cadastrar Novo Aluno",
        "Consultar Alunos",
        "Editar Cadastro",
        "Remover Aluno",
        "Sair"
    ]
    choice = st.sidebar.selectbox("Escolha uma opção", menu)

    if choice == "Cadastrar Novo Aluno":
        st.subheader("Inserir novo registro")
        Create(cursor, conexao)

    elif choice == "Consultar Alunos":
        st.subheader("Visualizar registros")
        Read(cursor, conexao)

    elif choice == "Editar Cadastro":
        st.subheader("Atualizar registro")
        opcao = st.radio("Deseja ver a lista antes de atualizar?", ("Sim", "Não"))

        if opcao == "Sim":
            Read(cursor, conexao)
            Update(cursor, conexao)
        else:
            Update(cursor, conexao)

    elif choice == "Remover Aluno":
        st.subheader("Excluir registro")
        Delete(cursor, conexao)

    elif choice == "Sair":
        st.write("Programa encerrado.")
        st.stop()

if __name__ == "__main__":
    main()