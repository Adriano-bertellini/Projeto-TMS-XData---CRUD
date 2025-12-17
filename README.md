Projeto CRUD com Delphi + TMS Aurelius + XData + Firebird

📌 Descrição

Este projeto é um exemplo simples de CRUD (Create, Read, Update, Delete) desenvolvido em Delphi, utilizando ORM com TMS Aurelius, TMS XData Server para exposição de serviços REST e Firebird como banco de dados.
O objetivo do projeto é demonstrar uma arquitetura básica, organizada e funcional para aplicações que utilizam ORM, separando corretamente camadas de dados, serviços e consumo.

🧱 Tecnologias Utilizadas

Delphi

TMS Aurelius (ORM)

TMS XData Server (API REST)
Firebird SQL
Git (versionamento)

🗂 Estrutura do Projeto
De forma simplificada, o projeto está organizado da seguinte forma:
Entidades (ORM)
Cliente
Produto
Pedido
Fabricante
Camada de Serviços (XData)
Serviços REST para operações CRUD
Métodos expostos via XData Server
Banco de Dados
Firebird
Tabelas mapeadas via TMS Aurelius

📦 Funcionalidades
O projeto contempla as seguintes operações básicas:
Clientes
Cadastro
Consulta
Atualização
Exclusão
Produtos
Cadastro
Consulta
Atualização
Exclusão
Fabricantes
Cadastro
Consulta
Atualização
Exclusão
Pedidos
Cadastro de pedido
Associação com cliente
Associação com itens/produtos
Consulta de pedidos

🧩 ORM – TMS Aurelius
As entidades são mapeadas utilizando atributos do Aurelius
Relacionamentos:
Cliente → Pedids
Pedido → Itens
Produto → Fabricante
Persistência feita através do ObjectManager
Exemplo conceitual:
Não há SQL manual para CRUD
Toda persistência é feita via ORM

🌐 API – TMS XData Server
O projeto utiliza XData Server para expor os serviços
As operações CRUD são acessadas via endpoints REST

🗄 Banco de Dados – Firebird
Banco Firebird utilizado como persistência

Estrutura criada e mantida via mapeamento do ORM

Compatível com Firebird 2.5 ou superior
