# Projeto Delphi – Consulta a Banco de Dados

## Funcionalidades

* Consulta de registros por nome
* Consulta de registros por bairro
* Exibição dos dados em uma grade (DBGrid)

Campos exibidos:

* Nome
* Bairro
* Idade

---

## Estrutura do Banco de Dados

A aplicação utiliza uma tabela simples com a seguinte estrutura:

* id (INT, chave primária, auto incremento)
* nome (VARCHAR)
* bairro (VARCHAR)
* idade (INT)

Essa estrutura foi pensada para facilitar o entendimento de consultas SQL básicas.

---

## Demonstração

Tela principal da aplicação:

![Tela-de-Busca](https://github.com/user-attachments/assets/be224084-a3db-4701-bbc6-7a101aba65d0)

Busca utilizando o filtro por nome:

![Buscando-pelo-Nome](https://github.com/user-attachments/assets/aa778d55-2220-49b7-8180-4cf75cbbf5e8)

Busca utilizando o filtro por bairro:

![Buscando-pelo-Bairro](https://github.com/user-attachments/assets/456b4013-6ce0-4ffd-92fc-49851d7efa16)

---

## Estrutura do Projeto

* Unit1.pas / Unit1.dfm: formulário principal da aplicação, responsável pela interface e lógica de busca
* DMUnit2.pas / DMUnit2.dfm: DataModule responsável pela conexão com o banco de dados e execução das consultas

---

## Objetivo do Projeto

O principal objetivo deste projeto é o aprendizado, servindo como material de estudo para:

* Conexão entre Delphi e banco de dados
* Execução de consultas SQL
* Uso de componentes visuais de acesso a dados
* Organização básica de um projeto Delphi

Qualquer modificação ou reutilização do código deve ser feita com fins educacionais.

---

## Tecnologias Utilizadas

* Delphi (VCL)
* Banco de dados relacional
* SQL

---
