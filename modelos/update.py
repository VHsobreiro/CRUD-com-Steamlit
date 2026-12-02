import streamlit as st

def Update(cursor, conexao):
    st.write("Atualizar o curso preferido de um aluno:")

    nome = st.text_input("Digite o nome do aluno:")
    curso_id = st.number_input("Informe o ID do curso preferido:", min_value=0, step=1)

    if st.button("Atualizar Aluno"):
        if nome.strip():
            novo_curso = curso_id if curso_id > 0 else None

            comando = "UPDATE alunos SET cursopreferido = %s WHERE nome = %s"
            cursor.execute(comando, (novo_curso, nome.strip()))
            conexao.commit()

            if cursor.rowcount > 0:
                st.success(f"O curso preferido de {nome.strip()} foi atualizado para {novo_curso} com sucesso!")
            else:
                st.warning("Nenhum aluno encontrado com esse nome.")
        else:
            st.error("Por favor, coloque um nome de aluno válido.")