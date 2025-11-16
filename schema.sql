-- =====================================================
-- Banco de Dados: Barbearia
-- Sistema de gerenciamento de clientes, serviços e agendamentos
-- =====================================================

-- =====================================================
-- TABELA: CLIENTES
-- Descrição: Armazena informações dos clientes da barbearia
-- =====================================================
CREATE TABLE IF NOT EXISTS clientes (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    telefone VARCHAR(15) NOT NULL,
    data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ativo BOOLEAN DEFAULT TRUE
);

-- =====================================================
-- TABELA: SERVICOS
-- Descrição: Armazena os serviços oferecidos pela barbearia
-- =====================================================
CREATE TABLE IF NOT EXISTS servicos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    descricao TEXT,
    preco DECIMAL(10, 2) NOT NULL,
    duracao_minutos INT NOT NULL,
    ativo BOOLEAN DEFAULT TRUE
);

-- =====================================================
-- TABELA: AGENDAMENTOS
-- Descrição: Armazena os agendamentos de clientes
-- Relacionada com: clientes e servicos
-- =====================================================
CREATE TABLE IF NOT EXISTS agendamentos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    cliente_id INT NOT NULL,
    servico_id INT NOT NULL,
    data_agendamento DATETIME NOT NULL,
    status ENUM('pendente', 'confirmado', 'cancelado', 'concluido') DEFAULT 'pendente',
    observacoes TEXT,
    data_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (cliente_id) REFERENCES clientes(id),
    FOREIGN KEY (servico_id) REFERENCES servicos(id)
);

-- =====================================================
-- INSERÇÃO DE DADOS - CLIENTES
-- =====================================================
INSERT INTO clientes (nome, email, telefone) VALUES
('João Silva', 'joao.silva@email.com', '(11) 98765-4321'),
('Carlos Mendes', 'carlos.mendes@email.com', '(11) 97654-3210'),
('Pedro Santos', 'pedro.santos@email.com', '(11) 96543-2109');

-- =====================================================
-- INSERÇÃO DE DADOS - SERVICOS
-- =====================================================
INSERT INTO servicos (nome, descricao, preco, duracao_minutos) VALUES
('Corte de Cabelo', 'Corte tradicional com navalha', 45.00, 30),
('Barba Completa', 'Barba com tesoura, navalha e hidratação', 55.00, 40),
('Pigmentação de Cabelo', 'Tingimento completo com produtos de qualidade', 120.00, 60);

-- =====================================================
-- INSERÇÃO DE DADOS - AGENDAMENTOS
-- =====================================================
INSERT INTO agendamentos (cliente_id, servico_id, data_agendamento, status, observacoes) VALUES
(1, 1, '2025-11-20 14:00:00', 'confirmado', 'Cliente solicitou corte mais curto'),
(2, 2, '2025-11-21 15:30:00', 'confirmado', 'Primeira vez no estabelecimento'),
(3, 3, '2025-11-22 10:00:00', 'pendente', 'Cliente quer consultar sobre cores antes');

-- =====================================================
-- VERIFICAÇÃO DOS DADOS INSERIDOS
-- =====================================================
-- SELECT * FROM clientes;
-- SELECT * FROM servicos;
-- SELECT * FROM agendamentos;
