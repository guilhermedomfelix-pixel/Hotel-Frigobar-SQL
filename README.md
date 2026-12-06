# Sistema de Gestão de Frigobar (`hotel_frigobar`)

Banco de dados relacional feito em **MySQL 8.0** para controlar o consumo de frigobar, organizar a reposição da governança, agilizar o fechamento de conta na recepção e dar baixa automática no estoque central do hotel.

## Por que criei esse projeto?

Este é o meu **primeiro projeto independente de banco de dados**, desenvolvido em **05/12/2026**, enquanto curso o **1º semestre de Análise e Desenvolvimento de Sistemas (Faculdade FAM)**.

Trabalhando na hotelaria, vi de perto o quanto a conferência manual do frigobar atrasa o check-out e gera perda de receita quando o hotel precisa depender só da palavra do hóspede sobre o que foi consumido ou não. 

A ideia do sistema é funcionar integrado a um **sensor dentro do frigobar**: assim que o hóspede retira um item, o sensor registra a movimentação direto no banco de dados (`consumo_frigobar`), alimentando os relatórios dos setores em tempo real:

- **Governança:** mostra só os itens que foram retirados e ainda não foram repostos (`reposto = false`), já organizados por andar e número do quarto para facilitar a rota do camareiro.
- **Recepção:** soma o total de itens e o valor consumido em cada quarto ativo para fechar a conta no check-out sem depender de conferência manual de última hora.
- **Estoque Central:** desconta automaticamente a quantidade retirada assim que o sensor registra o consumo, usando uma `TRIGGER`.

## O que tem em cada arquivo

- `01_estrutura_ddl.sql`: criação do banco `hotel_frigobar`, das 5 tabelas (`apartamentos`, `produtos_frigobar`, `hospedes`, `hospedagens` e `consumo_frigobar`), chaves e regras de validação, além da trigger `trg_baixa_estoque_frigobar`.
- `02_dados_dml.sql`: cadastro de 20 apartamentos (divididos em 5 andares), hóspedes, produtos e uma simulação real de check-in, retiradas detectadas no frigobar, reposição e check-out.
- `03_relatorios_dql.sql`: consultas com `INNER JOIN`, `SUM` e `GROUP BY` que geram os relatórios da governança e da recepção.

## Como testar

1. Abra o **MySQL Workbench** (ou outro cliente MySQL 8.0+).
2. Rode o `01_estrutura_ddl.sql` para criar o banco, as tabelas e a trigger.
3. Rode o `02_dados_dml.sql` para popular as tabelas e simular as movimentações.
4. Rode o `03_relatorios_dql.sql` para visualizar os relatórios prontos.

---

## Resultado Visual

### Modelagem do Banco (Diagrama EER)
![Diagrama_EER](Diagrama_EER.png)

### Relatório da Recepção em Execução
![Resultado Consulta Recepção](Resultado_consulta_recepcao.png)

Desenvolvido por **Guilherme Domingos Felix Mendes** — estudante do 1º semestre de Análise e Desenvolvimento de Sistemas (Faculdade FAM), em transição de carreira da hotelaria para a área de TI.
