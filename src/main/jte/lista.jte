@param java.util.List<com.example.watchlistv2.Filme> filmes
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>Minha Lista - Watchlist</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<header>
    <h1>Minha Watchlist</h1>
    <p>Seus próximos filmes e séries</p>
</header>

<nav>
    <a href="/">Início</a>
    <a href="/filmes">Minha Lista</a>
    <a href="/filmes/novo">Adicionar Título</a>
    <a href="/assistidos">Já Assisti</a>
</nav>

<main>

    <h2>Para assistir</h2>

    <a class="botao" href="/filmes/novo">+ Adicionar título</a>

    @for(int i = 0; i < filmes.size(); i++)
        @if(!filmes.get(i).isAssistido())

            <div class="card">

                <h3>${filmes.get(i).getTitulo()}</h3>

                <p>Tipo: ${filmes.get(i).getTipo()}</p>

                <p>Gênero: ${filmes.get(i).getGenero()}</p>

                <p>Ano: ${filmes.get(i).getAno()}</p>

                <form action="/filmes/${i}/assistido" method="post">
                    <button type="submit">
                        Marcar como assistido
                    </button>
                </form>

            </div>

        @endif
    @endfor

</main>

</body>
</html>


