@param int total

<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>Minha Watchlist</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<header>
    <h1>Minha Watchlist</h1>
    <p>Organize seus filmes e séries favoritos</p>
</header>

<nav>
    <a href="/">Início</a>
    <a href="/filmes">Minha Lista</a>
    <a href="/filmes/novo">Adicionar Título</a>
    <a href="/assistidos">Já Assisti</a>
</nav>

<main>
    <section class="destaque">
        <h2>Bem-vindo à sua Watchlist!</h2>
        <p>Tenha todos os seus filmes e séries organizados em um só lugar.</p>
        <h3>Total de títulos: ${total}</h3>
        <a class="botao" href="/filmes/novo">Adicionar título</a>
    </section>
</main>

</body>
</html>
