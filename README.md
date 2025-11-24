# Projeto Lógico de Banco de Dados — E-commerce

Este repositório contém o esquema lógico, dados de teste e consultas SQL do projeto de e-commerce solicitado no desafio.

## Conteúdo do repositório

- **ecommerce_schema.sql** → Script completo de criação do banco (DDL)
- **seed.sql** → Inserts para testes
- **queries.sql** → Consultas SQL respondendo perguntas do desafio
- **Diagrama (opcional)** → Pode ser adicionado posteriormente

## Principais requisitos atendidos

✔ Cliente pode ser **PF ou PJ** (mas não ambos)  
✔ Uma conta pode ter **várias formas de pagamento**  
✔ Entrega possui **status** e **código de rastreio**  
✔ Suporte a clientes, produtos, fornecedores, vendedores, estoque, pedidos, pagamentos, entregas  
✔ Relacionamentos N:N entre produtos e fornecedores  
✔ Integridade via **CHECK**, **FK**, **UNIQUE**, **NOT NULL**  

## Como executar

1. Crie um banco PostgreSQL vazio.
2. Execute:
   ```bash
   psql -d seu_banco -f ecommerce_schema.sql
   ```
3. Em seguida:
   ```bash
   psql -d seu_banco -f seed.sql
   ```
4. Use `queries.sql` para testar o modelo.

## Perguntas respondidas nas queries

- Quantos pedidos cada cliente realizou  
- Quais vendedores também são fornecedores  
- Relação entre fornecedores, produtos e estoques  
- Total de cada pedido  
- Clientes com mais de 1 pedido  
- Produtos acima de um preço  
- Informações completas do pedido (pagamento + entrega)

---

Se desejar, posso gerar também um **diagrama EER em mermaid ou PNG** para adicionar ao repositório.
