# Divide pra Nois - Backend

Backend da aplicação **Divide pra Nois**, desenvolvido em **Laravel** com foco em uma **API** separada do frontend.

O objetivo deste diretório é concentrar toda a parte de regras de negócio, autenticação, persistência de dados e documentação da API.

## Papel Deste README

Enquanto o `README` da raiz apresenta o projeto como um todo, este arquivo documenta especificamente o backend:

- tecnologias adotadas
- decisões já tomadas
- configuração local
- estado atual da API
- próximos passos previstos

## Stack Atual

- **PHP 8.3+**
- **Laravel 13**
- **PostgreSQL**
- **Laravel Sanctum** para autenticação
- **Scribe** para documentação automática da API

## Direção Arquitetural

O backend foi configurado como **API-first**. Isso significa que ele não será responsável pela interface principal da aplicação.

Por esse motivo, o boilerplate de frontend que veio no skeleton do Laravel foi removido:

- sem Blade como interface principal
- sem Vite no fluxo normal do backend
- sem assets locais do Laravel para a aplicação final

Atualmente, a rota `/` retorna apenas um JSON simples com status da aplicação e link para a documentação.

## Configuração Atual

Hoje o backend está configurado com estas decisões iniciais:

- banco principal: **PostgreSQL**
- autenticação para SPA própria: **Sanctum**
- documentação automática: **Scribe**
- sessões locais com `file`
- cache local com `file`
- filas em `sync`

## Requisitos Locais

Para rodar este backend localmente, o ambiente precisa ter:

- PHP 8.3 ou superior
- Composer
- PostgreSQL
- extensão `pdo_pgsql` habilitada no PHP

## Configuração Local

1. Instale as dependências:

```bash
composer install
```

2. Crie o arquivo de ambiente, caso ainda não exista:

```bash
cp .env.example .env
```

3. Ajuste as credenciais do banco no `.env`:

```env
DB_CONNECTION=pgsql
DB_HOST=127.0.0.1
DB_PORT=5432
DB_DATABASE=divide_pra_nois
DB_USERNAME=postgres
DB_PASSWORD=
```

4. Gere a chave da aplicação, se necessário:

```bash
php artisan key:generate
```

5. Rode as migrations:

```bash
php artisan migrate
```

6. Suba o servidor local:

```bash
php artisan serve
```

## Rotas Úteis Neste Momento

- `/` retorna um JSON simples de status
- `/docs` exibe a documentação gerada pelo Scribe
- `/docs.openapi` expõe a especificação OpenAPI
- `/docs.postman` expõe a collection Postman
- `/sanctum/csrf-cookie` prepara autenticação stateful com Sanctum

## Observações Importantes

- O backend foi preparado para conversar com um frontend separado.
- O projeto ainda está em fase inicial, então parte das configurações do Laravel foi simplificada para reduzir complexidade.
- As traduções da aplicação ainda não foram implementadas. O locale principal está preparado para `pt_BR`, mas o fallback atual permanece em inglês até que os arquivos de tradução sejam adicionados.