@param java.util.List<com.example.watchlistv2.Filme> filmes
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>Já Assisti - Minha Watchlist</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<header>
    <h1>Minha Watchlist</h1>
    <p>Seus filmes e séries já assistidos</p>
</header>

<nav>
    <a href="/">Início</a>
    <a href="/filmes">Minha Lista</a>
    <a href="/filmes/novo">Adicionar Título</a>
    <a href="/assistidos">Já Assisti</a>
</nav>

<main>

    <h2>Já Assisti 🏆</h2>

    <p>Confira os títulos que você já assistiu e avalie cada um deles.</p>

    @for(int i = 0; i < filmes.size(); i++)
        @if(filmes.get(i).isAssistido())

            <div class="card">

                <h3>${filmes.get(i).getTitulo()}</h3>

                <p>Tipo: ${filmes.get(i).getTipo()}</p>

                <p>Gênero: ${filmes.get(i).getGenero()}</p>

                <p>Ano: ${filmes.get(i).getAno()}</p>

                <p>
                    Avaliação atual:
                    ${filmes.get(i).getAvaliacao()}/5 ⭐
                </p>

                <form action="/filmes/${i}/avaliar" method="post">

                    <label>Minha avaliação:</label>

                    <select name="avaliacao" required>
                        <option value="1">⭐</option>
                        <option value="2">⭐⭐</option>
                        <option value="3">⭐⭐⭐</option>
                        <option value="4">⭐⭐⭐⭐</option>
                        <option value="5">⭐⭐⭐⭐⭐</option>
                    </select>

                    <button type="submit">Salvar avaliação</button>

                </form>

            </div>

        @endif
    @endfor

</main>

</body>
</html>



