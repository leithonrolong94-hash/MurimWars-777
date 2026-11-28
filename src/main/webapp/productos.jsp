
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Productos | Murim Wars</title>

    <style>
        /* Configuración general de la identidad visual */
        :root {
            --negro: #050505;
            --panel: #141414;
            --dorado: #C8A95B;
            --rojo: #C1121F;
            --blanco: #F5F5F5;
            --gris: #999999;
        }

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: var(--negro);
            color: var(--blanco);
        }

        /* Encabezado principal */
        header {
            background: #111111;
            padding: 25px 15px;
            text-align: center;
            border-bottom: 2px solid var(--dorado);
        }

        header h1 {
            color: var(--dorado);
            font-size: 30px;
            letter-spacing: 4px;
            margin: 0;
        }

        header p {
            color: var(--gris);
            font-size: 13px;
        }

        /* Contenedor principal */
        main {
            max-width: 850px;
            margin: 40px auto;
            padding: 25px;
        }

        .titulo-seccion {
            margin-bottom: 20px;
        }

        .titulo-seccion h2 {
            color: var(--dorado);
            font-size: 23px;
        }

        .titulo-seccion p {
            color: var(--gris);
            font-size: 13px;
        }

        /* Tarjeta del formulario */
        .tarjeta {
            background: var(--panel);
            border: 1px solid #333333;
            border-radius: 12px;
            padding: 30px;
            margin-bottom: 25px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.4);
        }

        /* Organización de los campos */
        .formulario {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 18px;
        }

        .campo-completo {
            grid-column: 1 / -1;
        }

        label {
            display: block;
            margin-bottom: 8px;
            font-size: 13px;
            font-weight: bold;
            color: var(--blanco);
        }

        input, textarea {
            width: 100%;
            padding: 13px;
            background: #222222;
            color: white;
            border: 1px solid #444444;
            border-radius: 6px;
            outline: none;
            font-size: 14px;
        }

        input:focus, textarea:focus {
            border-color: var(--dorado);
            box-shadow: 0 0 5px rgba(200,169,91,0.3);
        }

        textarea {
            resize: vertical;
            min-height: 100px;
        }

        /* Botones de acción */
        .boton {
            display: inline-block;
            padding: 13px 22px;
            border: none;
            border-radius: 6px;
            background: var(--rojo);
            color: white;
            font-size: 13px;
            font-weight: bold;
            cursor: pointer;
            text-decoration: none;
            transition: 0.3s;
        }

        .boton:hover {
            background: #900D17;
            transform: translateY(-2px);
        }

        .boton-secundario {
            background: #292929;
            border: 1px solid var(--dorado);
        }

        .boton-secundario:hover {
            background: #3a3020;
        }

        .acciones {
            display: flex;
            gap: 12px;
            flex-wrap: wrap;
            margin-top: 10px;
        }

        hr {
            border: none;
            border-top: 1px solid #333333;
            margin: 30px 0;
        }

        .volver {
            display: inline-block;
            color: var(--dorado);
            text-decoration: none;
            margin-top: 10px;
            font-size: 13px;
        }

        .volver:hover {
            text-decoration: underline;
        }

        .obligatorio {
            color: #ff7777;
        }

        /* Pie de página */
        footer {
            text-align: center;
            padding: 25px;
            color: var(--gris);
            font-size: 12px;
            border-top: 1px solid #333333;
        }

        /* Adaptación para dispositivos móviles */
        @media (max-width: 600px) {
            main {
                margin: 20px auto;
                padding: 15px;
            }

            .tarjeta {
                padding: 20px;
            }

            .formulario {
                grid-template-columns: 1fr;
            }

            .campo-completo {
                grid-column: auto;
            }

            .acciones {
                flex-direction: column;
            }

            .boton {
                width: 100%;
                text-align: center;
            }
        }
    </style>
</head>

<body>

<!-- Encabezado de la aplicación -->
<header>
    <h1>MURIM WARS</h1>
    <p>Sistema de gestión de tienda urbana</p>
</header>

<main>

    <!-- Sección de registro de productos -->
    <section class="titulo-seccion">
        <h2>Gestión de productos</h2>
        <p>Administra los productos y las existencias de tu tienda.</p>
    </section>

    <section class="tarjeta">

        <h2>Registrar nuevo producto</h2>

        <p style="color:#999999; font-size:12px;">
            Los campos marcados con * son obligatorios.
        </p>

        <!-- Formulario conectado con el servlet del proyecto -->
        <form action="ProductoServlet" method="POST"
              class="formulario" id="formularioProducto">

            <div>
                <label for="nombre">
                    Nombre del producto <span class="obligatorio">*</span>
                </label>

                <input type="text"
                       id="nombre"
                       name="nombre"
                       placeholder="Ejemplo: Jean urbano"
                       maxlength="100"
                       required>
            </div>

            <div>
                <label for="precio">
                    Precio (COP) <span class="obligatorio">*</span>
                </label>

                <input type="number"
                       id="precio"
                       name="precio"
                       placeholder="Ejemplo: 90000"
                       step="0.01"
                       min="0.01"
                       required>
            </div>

            <div>
                <label for="stock">
                    Cantidad disponible <span class="obligatorio">*</span>
                </label>

                <input type="number"
                       id="stock"
                       name="stock"
                       placeholder="Ejemplo: 20"
                       min="0"
                       step="1"
                       required>
            </div>

            <div class="campo-completo">
                <label for="descripcion">
                    Descripción del producto
                </label>

                <textarea id="descripcion"
                          name="descripcion"
                          maxlength="500"
                          placeholder="Escribe las características del producto..."></textarea>
            </div>

            <div class="campo-completo">
                <div class="acciones">

                    <button type="submit" class="boton">
                        Guardar producto
                    </button>

                    <button type="reset"
                            class="boton boton-secundario">
                        Limpiar formulario
                    </button>

                </div>
            </div>

        </form>

    </section>

    <!-- Sección de consulta de productos -->
    <section class="tarjeta">

        <h2>Consultar inventario</h2>

        <p style="color:#999999; font-size:13px;">
            Consulta los productos registrados en el sistema.
        </p>

        <!-- Solicitud GET al servlet existente -->
        <form action="ProductoServlet" method="GET">

            <button type="submit" class="boton">
                Ver productos registrados
            </button>

        </form>

    </section>

    <!-- Regresar a la página de inicio -->
    <a href="index.html" class="volver">
        ← Volver al inicio
    </a>

</main>

<!-- Pie de página -->
<footer>
    <p>© 2026 Murim Wars</p>
    <p>No seguimos tendencias, creamos leyendas.</p>
</footer>

</body>
</html>