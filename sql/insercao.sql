-- Inserção dos Dados

-- Curso
INSERT INTO Curso (id_curso, nome, coordenador, departamento) VALUES
(1, 'Engenharia da Computação', 'Dr. Roberto Silva', 'Centro de Desenvolvimento Tecnológico'),
(2, 'Ciência da Computação', 'Dra. Ana Souza', 'Centro de Desenvolvimento Tecnológico');

-- Professores iniciais
INSERT INTO Professor (id_professor, nome, email, id_curso) VALUES
(1, 'João Almeida', 'joao.almeida@universidade.com', 1),
(2, 'Maria Fernanda', 'maria.fernanda@universidade.com', 2),
(3, 'Paulo Henrique', 'paulo.henrique@universidade.com', 1),
(4, 'Ana Cláudia', 'ana.claudia@universidade.com', 2),
(5, 'Marcos Vinícius', 'marcos.vinicius@universidade.com', 1),
(6, 'Juliana Santos', 'juliana.santos@universidade.com', 2),
(7, 'Felipe Costa', 'felipe.costa@universidade.com', 1);

-- Funcionários
INSERT INTO Funcionario (id_funcionario, nome, cargo, email) VALUES
(1, 'Carlos Mendes', 'Secretário', 'carlos.mendes@universidade.com'),
(2, 'Luciana Prado', 'Coordenadora', 'luciana.prado@universidade.com');

-- Publicadores
INSERT INTO Publicador (id_publicador, nome) VALUES
(1, 'Revista Científica A'),
(2, 'Revista Acadêmica B');

-- Comitê de Ética
INSERT INTO Comite_Etica (id_comite, nome, departamento) VALUES
(1, 'Comitê Central de Ética', 'Pesquisas Humanas'),
(2, 'Comitê Científico', 'Tecnologia e Sociedade');

-- Alunos
INSERT INTO Aluno (id_aluno, nome, email, id_curso, id_professor) VALUES
(20180001, 'Lucas Pereira', 'lucas.pereira@aluno.com', 1, 1),
(20190087, 'Carla Mendes', 'carla.mendes@aluno.com', 1, 1),
(20200012, 'Tiago Silva', 'tiago.silva@aluno.com', 2, 2),
(20210145, 'Fernanda Costa', 'fernanda.costa@aluno.com', 2, 2),
(20180134, 'Ricardo Lima', 'ricardo.lima@aluno.com', 1, 1),
(20190222, 'Aline Martins', 'aline.martins@aluno.com', 2, 2),
(20200333, 'Bruno Teixeira', 'bruno.teixeira@aluno.com', 1, 1),
(20210456, 'Marina Oliveira', 'marina.oliveira@aluno.com', 2, 2),
(20180567, 'Paulo Henrique', 'paulo.henrique@aluno.com', 1, 1),
(20220678, 'Juliana Barros', 'juliana.barros@aluno.com', 2, 2);

-- Trabalhos Acadêmicos 
INSERT INTO Trabalho_Academico (id_trabalho, titulo, data_submissao, id_aluno, id_professor) VALUES
(1, 'Reconhecimento Facial com IA', '2025-03-10', 20180001, 1),
(2, 'Redes Neurais Aplicadas', '2025-03-12', 20190087, 1),
(3, 'Sistemas Embarcados', '2025-03-15', 20200012, 3),
(4, 'Privacidade em IoT', '2025-03-18', 20210145, 4),
(5, 'Blockchain na Educação', '2025-03-22', 20180134, 5),
(6, 'Big Data em Saúde', '2025-03-25', 20190222, 6),
(7, 'Detecção de Fake News', '2025-03-28', 20200333, 7),
(8, 'Cidades Inteligentes', '2025-04-01', 20210456, 2),
(9, 'Computação Quântica', '2025-04-05', 20180567, 1),
(10, 'Robótica Educacional', '2025-04-10', 20220678, 2);

-- Tipo de Etapa
INSERT INTO Tipo_Etapa (id_tipo_etapa, nome) VALUES
(1, 'Submissão'),
(2, 'Avaliação'),
(3, 'Correções'),
(4, 'Aprovação'),
(5, 'Publicação');

-- Etapas
INSERT INTO Etapa (id_etapa, prazo, status, id_trabalho, id_funcionario, id_tipo_etapa) VALUES
(1, '2025-03-20', 'Concluído', 1, 1, 1),
(2, '2025-03-25', 'Em andamento', 2, 2, 2),
(3, '2025-03-30', 'Concluído', 3, 1, 1),
(4, '2025-04-02', 'Pendente', 4, 2, 3),
(5, '2025-04-05', 'Concluído', 5, 1, 1),
(6, '2025-04-08', 'Concluído', 6, 2, 2),
(7, '2025-04-10', 'Em andamento', 7, 1, 4),
(8, '2025-04-15', 'Concluído', 8, 2, 1),
(9, '2025-04-18', 'Concluído', 9, 1, 2),
(10, '2025-04-20', 'Pendente', 10, 2, 4);

-- Submete
INSERT INTO Submete (id_aluno, id_trabalho) VALUES
(20180001, 1),
(20190087, 2),
(20200012, 3),
(20210145, 4),
(20180134, 5),
(20190222, 6),
(20200333, 7),
(20210456, 8),
(20180567, 9),
(20220678, 10);

-- Avalia 
INSERT INTO Avalia (id_trabalho, id_professor) VALUES
(1, 3),
(2, 4),
(3, 1),
(4, 5),
(5, 6),
(6, 7),
(7, 2),
(8, 3),
(9, 4),
(10, 5);

-- Aprovações
INSERT INTO Aprova (id_trabalho, id_publicador, data) VALUES
(1, 1, '2025-04-01'),
(2, 1, '2025-04-03'),
(3, 2, '2025-04-04'),
(4, 1, '2025-04-05'),
(5, 2, '2025-04-06'),
(6, 2, '2025-04-07'),
(7, 1, '2025-04-08'),
(8, 1, '2025-04-09'),
(9, 2, '2025-04-10'),
(10, 1, '2025-04-11');