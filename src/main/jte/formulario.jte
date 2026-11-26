
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>Adicionar Título</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<header>
    <h1>Adicionar Filme ou Série</h1>
</header>

<nav>
    <a href="/">Início</a>
    <a href="/filmes">Minha Lista</a>
    <a href="/assistidos">Já Assisti</a>
</nav>

<main>
    <h2>Novo título</h2>

    <form action="/filmes" method="post">

        <label>Título:</label>
        <input type="text" name="titulo" placeholder="Digite o título" required>

        <label>Tipo:</label>
        <select name="tipo" required>
            <option value="Filme">Filme</option>
            <option value="Série">Série</option>
        </select>

        <label>Gênero:</label>
        <input type="text" name="genero" placeholder="Ex: Ação, Romance" required>

        <label>Ano:</label>
        <input type="number" name="ano" required>

        <button type="submit">Cadastrar título</button>

    </form>
</main>

</body>
</html>


