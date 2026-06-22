<div align="center">
  <h1>DevVagas — Job Board</h1>
  <p><strong>Mural de vagas com busca textual, filtros e paginação, em Ruby on Rails 8.</strong></p>
</div>

<div align="center">
  <img src="docs/vagas.png" alt="Job board com busca e filtros" width="760" />
</div>

---

## Visão geral

Um mural de vagas de tecnologia com **busca por texto**, **filtros** (categoria,
localização e remoto) e **paginação** — funcionalidades de uma aplicação real. O destaque
é a composição de *scopes* no Active Record, que deixam a query legível e combinável.

## Busca e filtros como scopes combináveis

A controller apenas encadeia scopes; cada um sabe se aplicar ou não conforme o parâmetro:

```ruby
Job.recent
   .search(params[:q])            # título, empresa ou descrição
   .in_category(params[:category])
   .in_location(params[:location])
   .remote_only(params[:remote])
```

Cada scope retorna `all` quando o filtro está vazio, então a combinação funciona em
qualquer ordem e sem condicionais espalhadas pela controller. A busca usa `LIKE` com
`sanitize_sql_like` (seguro contra injeção); em PostgreSQL daria para evoluir para
full-text search sem mudar a interface.

## Funcionalidades

- Busca textual por cargo, empresa ou descrição
- Filtros por categoria, localização e "apenas remotas" (aplicados ao vivo)
- Paginação com [Pagy](https://github.com/ddnexus/pagy)
- Página de detalhe da vaga
- Faixa salarial formatada e badges de categoria/contrato

## Como rodar

```bash
git clone https://github.com/Dudainfinity/jobboard.git
cd jobboard
bundle install
bin/rails db:prepare db:seed   # cria ~12 vagas de exemplo
bin/rails server
```

Acesse `http://localhost:3000`, busque por "Go", filtre por categoria ou marque
"Apenas remotas".

## Testes

```bash
bin/rails test
```

Cobrem cada scope isoladamente (busca, categoria, localização, remoto), a **combinação**
deles (busca + filtros juntos), a busca em branco retornando tudo e a formatação da faixa
salarial.

## Stack

| Camada      | Tecnologia          |
|-------------|---------------------|
| Framework   | Ruby on Rails 8.1   |
| Paginação   | Pagy                |
| Banco       | SQLite              |
| Testes      | Minitest            |

---

Desenvolvido por [Dudainfinity](https://github.com/Dudainfinity).
