# Banco de Dados - Barbearia 💈

## Descrição
Projeto de modelagem de banco de dados relacional para um sistema de gerenciamento de barbearia, incluindo controle de clientes, serviços oferecidos e agendamentos.

## Estrutura do Banco de Dados

### Tabelas

#### 1. **CLIENTES**
Armazena informações dos clientes da barbearia.

| Campo | Tipo | Descrição |
|-------|------|-----------|
| id | INT | Identificador único (PK, Auto_increment) |
| nome | VARCHAR(100) | Nome completo do cliente |
| email | VARCHAR(100) | Email do cliente (único) |
| telefone | VARCHAR(15) | Telefone para contato |
| data_cadastro | TIMESTAMP | Data do cadastro (padrão: atual) |
| ativo | BOOLEAN | Status do cliente (padrão: TRUE) |

#### 2. **SERVICOS**
Armazena os serviços oferecidos pela barbearia.

| Campo | Tipo | Descrição |
|-------|------|-----------|
| id | INT | Identificador único (PK, Auto_increment) |
| nome | VARCHAR(100) | Nome do serviço |
| descricao | TEXT | Descrição detalhada do serviço |
| preco | DECIMAL(10,2) | Valor do serviço |
| duracao_minutos | INT | Duração estimada em minutos |
| ativo | BOOLEAN | Status do serviço (padrão: TRUE) |

#### 3. **AGENDAMENTOS** ⭐ (Tabela Relacionada)
Armazena os agendamentos de clientes, relacionando clientes com serviços.

| Campo | Tipo | Descrição |
|-------|------|-----------|
| id | INT | Identificador único (PK, Auto_increment) |
| cliente_id | INT | Referência ao cliente (FK) |
| servico_id | INT | Referência ao serviço (FK) |
| data_agendamento | DATETIME | Data e hora do agendamento |
| status | ENUM | Status do agendamento (pendente, confirmado, cancelado, concluido) |
| observacoes | TEXT | Observações sobre o agendamento |
| data_criacao | TIMESTAMP | Data de criação do registro |

## Relacionamentos

```
CLIENTES (1) ──────→ (N) AGENDAMENTOS
                           ↓
                        (N) 
                           ↓
                      SERVICOS (1)
```

- Um cliente pode ter vários agendamentos
- Um serviço pode ter vários agendamentos
- Cada agendamento conecta um cliente a um serviço

## Dados de Exemplo Inseridos

### Clientes
- João Silva - (11) 98765-4321
- Carlos Mendes - (11) 97654-3210
- Pedro Santos - (11) 96543-2109

### Serviços
- Corte de Cabelo - R$ 45,00 (30 min)
- Barba Completa - R$ 55,00 (40 min)
- Pigmentação de Cabelo - R$ 120,00 (60 min)

### Agendamentos
- João Silva → Corte de Cabelo (20/11/2025 14:00) - Confirmado
- Carlos Mendes → Barba Completa (21/11/2025 15:30) - Confirmado
- Pedro Santos → Pigmentação de Cabelo (22/11/2025 10:00) - Pendente

## Como Usar

1. Execute o arquivo `schema.sql` em seu banco de dados MySQL/MariaDB:
```sql
mysql -u seu_usuario -p seu_banco < schema.sql
```

2. Para verificar os dados inseridos, descomente as queries de verificação no final do arquivo.

## Commits
- **Initial Commit**: Estrutura do banco de dados com tabelas de clientes, serviços e agendamentos, incluindo dados de exemplo.

## Autor
Samuel Zanatto

## Data
16 de novembro de 2025
