import tkinter as tk
from tkinter import ttk, messagebox
import psycopg2

class UniversidadeApp:
    def __init__(self, root):
        self.root = root
        self.root.title("Sistema de Gerenciamento Universitário")
        self.root.geometry("1000x600")
        
        # Conectar ao banco
        self.conn = psycopg2.connect(
            dbname="universidade",
            user="postgres",
            password="sua_senha",  # Substitua pela sua senha
            host="localhost"
        )
        self.cursor = self.conn.cursor()
        
        # Criar interface
        self.create_widgets()
        
    def create_widgets(self):
        # Notebook (abas)
        self.notebook = ttk.Notebook(self.root)
        self.notebook.pack(fill='both', expand=True, padx=10, pady=10)
        
        # Aba de Alunos
        self.alunos_frame = ttk.Frame(self.notebook)
        self.notebook.add(self.alunos_frame, text='Alunos')
        self.create_alunos_tab()
        
        # Aba de Trabalhos
        self.trabalhos_frame = ttk.Frame(self.notebook)
        self.notebook.add(self.trabalhos_frame, text='Trabalhos Acadêmicos')
        self.create_trabalhos_tab()
        
    def create_alunos_tab(self):
        # Treeview para exibir alunos
        columns = ("ID", "Nome", "Email", "Curso", "Orientador")
        self.alunos_tree = ttk.Treeview(self.alunos_frame, columns=columns, show='headings')
        
        for col in columns:
            self.alunos_tree.heading(col, text=col)
            self.alunos_tree.column(col, width=100)
        
        self.alunos_tree.pack(fill='both', expand=True, padx=10, pady=10)
        
        # Botão para carregar dados
        btn_carregar = ttk.Button(self.alunos_frame, text="Carregar Alunos", command=self.load_alunos)
        btn_carregar.pack(pady=10)
        
    def create_trabalhos_tab(self):
        # Treeview para exibir trabalhos
        columns = ("ID", "Título", "Data Submissão", "Aluno", "Orientador")
        self.trabalhos_tree = ttk.Treeview(self.trabalhos_frame, columns=columns, show='headings')
        
        for col in columns:
            self.trabalhos_tree.heading(col, text=col)
            self.trabalhos_tree.column(col, width=150)
        
        self.trabalhos_tree.pack(fill='both', expand=True, padx=10, pady=10)
        
        # Botão para carregar dados
        btn_carregar = ttk.Button(self.trabalhos_frame, text="Carregar Trabalhos", command=self.load_trabalhos)
        btn_carregar.pack(pady=10)
        
    def load_alunos(self):
        try:
            self.alunos_tree.delete(*self.alunos_tree.get_children())
            self.cursor.execute("""
                SELECT a.id_aluno, a.nome, a.email, c.nome, p.nome 
                FROM gerenciamento_trabalhos.aluno a
                JOIN gerenciamento_trabalhos.curso c ON a.id_curso = c.id_curso
                JOIN gerenciamento_trabalhos.professor p ON a.id_professor = p.id_professor
            """)
            for row in self.cursor.fetchall():
                self.alunos_tree.insert("", "end", values=row)
        except Exception as e:
            messagebox.showerror("Erro", f"Erro ao carregar alunos: {str(e)}")
    
    def load_trabalhos(self):
        try:
            self.trabalhos_tree.delete(*self.trabalhos_tree.get_children())
            self.cursor.execute("""
                SELECT t.id_trabalho, t.titulo, t.data_submissao, a.nome, p.nome 
                FROM gerenciamento_trabalhos.trabalho_academico t
                JOIN gerenciamento_trabalhos.aluno a ON t.id_aluno = a.id_aluno
                JOIN gerenciamento_trabalhos.professor p ON t.id_professor = p.id_professor
            """)
            for row in self.cursor.fetchall():
                self.trabalhos_tree.insert("", "end", values=row)
        except Exception as e:
            messagebox.showerror("Erro", f"Erro ao carregar trabalhos: {str(e)}")
    
    def __del__(self):
        if hasattr(self, 'conn'):
            self.conn.close()

if __name__ == "__main__":
    root = tk.Tk()
    app = UniversidadeApp(root)
    root.mainloop()