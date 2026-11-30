# projeto-bd-eventos
Projeto de banco de dados - Gestão de Eventos e Ingressos.

# PLATAFORMA DE GESTÃO DE EVENTOS E INGRESSOS

## 1. Integrantes do Grupo

- **Davi Cavalcanti Pereira** — RGM: 11261505858
- **Pedro Henrique Soares Bueno** — RGM: 11261105350

## 2. Ambiente Utilizado

- **SGBD:** MySQL 8.0.16 ou superior.
- **Ferramenta:** MySQL Workbench.
- **Banco de dados:** `atividade_m2`.

## 3. Ordem de Execução dos Scripts

Executar os arquivos na seguinte sequência:

1. **`01_ddl_estrutura.sql`** — cria o banco de dados, as tabelas, as chaves, as restrições e os índices.
2. **`02_dml_carga.sql`** — insere os dados iniciais nas tabelas.
3. **`03_objetos_prog.sql`** — cria as Views, Functions, Procedures e Triggers.
4. **`04_dql_consultas.sql`** — executa as cinco consultas analíticas do projeto.

## 4. Justificativa dos Índices Criados

- **`idx_evento_data_status`** — criado nas colunas `data_inicio` e `status` da tabela `Eventos`. O índice auxilia consultas que filtram eventos por data de início e status, facilitando a localização de eventos em períodos específicos e conforme sua situação.
- **`idx_pedido_participante`** — criado na coluna `id_participante` da tabela `Pedido`. O índice auxilia consultas que buscam os pedidos de um participante específico, como a consulta do histórico de pedidos.
