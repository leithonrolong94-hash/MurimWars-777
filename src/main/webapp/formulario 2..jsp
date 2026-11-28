<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registrar producto | Murim Wars</title>
    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #050505;
            color: #F5F5F5;
        }
        header {
            background: #111111;
            padding: 25px;
            text-align: center;
            border-bottom: 2px solid #C8A95B;
        }
        h1, h2 {
            color: #C8A95B;
        }
        main {
            max-width: 550px;
            margin: 35px auto;
            padding: 25px;
            background: #111111;
            border-radius: 10px;
        }
        label {
            display: block;
            margin-top: 15px;
        }
        input, textarea {
            width: 100%;
            box-sizing: border-box;
            padding: 12px;
            margin-top: 7px;
            background: #222222;
            color: white;
            border: 1px solid #555;
            border-radius: 5px;
        }
        button {
            width: 100%;
            margin-top: 22px;
            padding: 13px;
            background: #C1121F;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-weight: bold;
        }
        a {
            color: #C8A95B;
        }
    </style>
</head>
<body>

<header>
    <h1>MURIM WARS</h1>
    <p>GESTIÓN DE PRODUCTOS</p>
</header>

<main>
    <h2>Registrar nuevo producto</h2>

    <form action="ProductoServlet" method="POST">

        <label>Nombre del producto:</label>
        <input type="text" name="nombre" required>

        <label>Descripción:</label>
        <textarea name="descripcion" rows="3"></textarea>

        <label>Precio:</label>
        <input type="number" name="precio" min="1" step="0.01" required>

        <label>Stock:</label>
        <input type="number" name="stock" min="0" required>

        <label>ID de categoría:</label>
        <input type="number" name="id_categoria" min="1" required>

        <button type="submit">GUARDAR PRODUCTO</button>

    </form>

    <p><a href="productos.jsp">Volver a productos</a></p>
</main>

</body>
</html>