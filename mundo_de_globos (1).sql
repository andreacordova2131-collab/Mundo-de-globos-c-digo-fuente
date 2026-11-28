-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1:3306
-- Tiempo de generación: 08-11-2026 a las 13:45:09
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `mundo_de_globos`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `administrador`
--

CREATE TABLE `administrador` (
  `id_administrador` int(10) UNSIGNED NOT NULL,
  `id_usuario` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `administrador`
--

INSERT INTO `administrador` (`id_administrador`, `id_usuario`) VALUES
(1, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categoria`
--

CREATE TABLE `categoria` (
  `id_categoria` int(10) UNSIGNED NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  `estado` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `categoria`
--

INSERT INTO `categoria` (`id_categoria`, `nombre`, `descripcion`, `estado`) VALUES
(1, 'Cumpleaños', 'Arreglos de globos para cumpleaños infantiles y adultos.', 1),
(2, 'Baby Shower', 'Decoraciones para baby showers y celebraciones de bienvenida.', 1),
(3, 'Revelación de género', 'Arreglos y decoraciones para revelaciones de género.', 1),
(4, 'Bodas y aniversarios', 'Decoraciones elegantes para bodas, aniversarios y ocasiones románticas.', 1),
(5, 'Graduaciones y eventos', 'Arreglos para graduaciones, eventos empresariales y celebraciones especiales.', 1),
(6, 'Arreglos personalizados', 'Diseños especiales elaborados de acuerdo con las preferencias del cliente.', 1),
(7, 'Amor', NULL, 1),
(8, 'Graduación', NULL, 1),
(9, 'Personalizado', NULL, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cliente`
--

CREATE TABLE `cliente` (
  `id_cliente` int(10) UNSIGNED NOT NULL,
  `id_usuario` int(10) UNSIGNED NOT NULL,
  `telefono` varchar(20) NOT NULL,
  `direccion` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cliente`
--

INSERT INTO `cliente` (`id_cliente`, `id_usuario`, `telefono`, `direccion`) VALUES
(1, 2, '4775548819', 'prueba'),
(2, 3, '4771234546', 'version 1');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cotizacion`
--

CREATE TABLE `cotizacion` (
  `id_cotizacion` int(10) UNSIGNED NOT NULL,
  `id_cliente` int(10) UNSIGNED DEFAULT NULL,
  `nombre_contacto` varchar(100) NOT NULL,
  `telefono_contacto` varchar(20) NOT NULL,
  `correo_contacto` varchar(150) DEFAULT NULL,
  `tipo_solicitud` varchar(30) NOT NULL,
  `descripcion` varchar(500) DEFAULT NULL,
  `fecha_evento` date NOT NULL,
  `fecha_solicitud` datetime NOT NULL DEFAULT current_timestamp(),
  `estado` varchar(30) NOT NULL DEFAULT 'pendiente',
  `archivada` tinyint(1) NOT NULL DEFAULT 0,
  `fecha_archivado` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cotizacion`
--

INSERT INTO `cotizacion` (`id_cotizacion`, `id_cliente`, `nombre_contacto`, `telefono_contacto`, `correo_contacto`, `tipo_solicitud`, `descripcion`, `fecha_evento`, `fecha_solicitud`, `estado`, `archivada`, `fecha_archivado`) VALUES
(7, NULL, 'Angel', '4775524614', 'angel123@gmail.com', 'personalizado', 'Celebración: Ceremonia/Evento\r\nIdea: Colores neutros', '2026-11-30', '2026-11-08 06:14:42', 'solicitud_revisada', 1, '2026-11-08 12:24:04'),
(8, 1, 'Natalia Córdova', '4775548819', 'andrea@prueba.com', 'producto', 'Fiesta de cumpleaños, león gto zona sur\r\nCelebración especial x1\r\nBouquet de prueba x1', '2026-11-29', '2026-11-08 06:26:59', 'compra_realizada', 1, '2026-11-08 12:32:58'),
(9, 2, 'Vanesa', '4771234567', 'vane@prueba.com', 'personalizado', 'Celebración: festejo bonito\r\nIdea: colorido, tonos lindos, arreglo para una mujer', '2026-11-14', '2026-11-08 06:29:19', 'solicitud_revisada', 1, '2026-11-08 12:33:01');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_cotizacion`
--

CREATE TABLE `detalle_cotizacion` (
  `id_detalle` int(10) UNSIGNED NOT NULL,
  `id_cotizacion` int(10) UNSIGNED NOT NULL,
  `id_producto` int(10) UNSIGNED DEFAULT NULL,
  `cantidad` int(10) UNSIGNED NOT NULL DEFAULT 1,
  `cantidad_comprada` int(10) UNSIGNED DEFAULT NULL,
  `precio_referencial` decimal(10,2) DEFAULT NULL,
  `observaciones` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `detalle_cotizacion`
--

INSERT INTO `detalle_cotizacion` (`id_detalle`, `id_cotizacion`, `id_producto`, `cantidad`, `cantidad_comprada`, `precio_referencial`, `observaciones`) VALUES
(4, 8, 8, 1, 1, 380.00, NULL),
(5, 8, 16, 1, 1, 1000.00, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `favorito`
--

CREATE TABLE `favorito` (
  `id_favorito` int(10) UNSIGNED NOT NULL,
  `id_cliente` int(10) UNSIGNED NOT NULL,
  `id_producto` int(10) UNSIGNED NOT NULL,
  `fecha_agregado` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `favorito`
--

INSERT INTO `favorito` (`id_favorito`, `id_cliente`, `id_producto`, `fecha_agregado`) VALUES
(2, 1, 5, '2026-11-08 03:38:29'),
(3, 2, 5, '2026-11-08 03:41:28'),
(4, 1, 3, '2026-11-08 03:49:04'),
(5, 2, 7, '2026-11-08 06:17:16');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `imagen_producto`
--

CREATE TABLE `imagen_producto` (
  `id_imagen` int(10) UNSIGNED NOT NULL,
  `id_producto` int(10) UNSIGNED NOT NULL,
  `url_imagen` varchar(500) NOT NULL,
  `es_principal` tinyint(1) NOT NULL DEFAULT 0,
  `fecha_subida` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `imagen_producto`
--

INSERT INTO `imagen_producto` (`id_imagen`, `id_producto`, `url_imagen`, `es_principal`, `fecha_subida`) VALUES
(1, 1, 'uploads/productos/arco_pastel_lila_rosa.png', 1, '2026-11-07 22:09:12'),
(2, 2, 'uploads/productos/cumpleanos_pastel.png', 1, '2026-11-07 22:09:12'),
(3, 3, 'uploads/productos/baby_shower_teddy.png', 1, '2026-11-07 22:09:12'),
(4, 4, 'uploads/productos/revelacion_genero.png', 1, '2026-11-07 22:09:12'),
(5, 5, 'uploads/productos/boda_champagne_dorado.png', 1, '2026-11-07 22:09:12'),
(6, 6, 'uploads/productos/graduacion_negro_dorado.png', 1, '2026-11-07 22:09:12'),
(8, 7, 'https://images.unsplash.com/photo-1530103862676-de8c9de?auto=format&fit=crop&w=900&q=85', 0, '2026-11-08 00:24:59'),
(9, 8, 'https://images.unsplash.com/photo-1513151233558-d860c5398176?auto=format&fit=crop&w=900&q=85', 0, '2026-11-08 00:25:00'),
(10, 9, 'https://images.unsplash.com/photo-1492684223066-81342ee5ff30?auto=format&fit=crop&w=900&q=85', 0, '2026-11-08 00:25:01'),
(11, 10, 'https://images.unsplash.com/photo-1519225421980-715cb0215aed?auto=format&fit=crop&w=900&q=85', 0, '2026-11-08 00:25:01'),
(12, 11, 'https://images.unsplash.com/photo-1523580494863-6f3031224c94?auto=format&fit=crop&w=900&q=85', 0, '2026-11-08 00:25:03'),
(13, 12, 'https://images.unsplash.com/photo-1530103862676-de8c9de?auto=format&fit=crop&w=900&q=85', 1, '2026-11-08 00:25:04'),
(14, 13, 'https://images.unsplash.com/photo-1513151233558-d860c5398176?auto=format&fit=crop&w=900&q=85', 0, '2026-11-08 00:25:05'),
(15, 14, 'https://images.unsplash.com/photo-1519225421980-715cb0215aed?auto=format&fit=crop&w=900&q=85', 0, '2026-11-08 00:25:07'),
(16, 15, 'http://localhost:8080/uploads/productos/1794119108_03ba5803dbf518a2f1bd.png', 0, '2026-11-08 00:25:08'),
(17, 16, 'http://localhost:8080/uploads/productos/1794119221_13b80353e38f3e04e21d.png', 0, '2026-11-08 00:27:01'),
(18, 16, 'http://localhost:8080/uploads/productos/1794119221_13b80353e38f3e04e21d.png', 0, '2026-11-08 00:27:54'),
(19, 16, 'http://localhost:8080/uploads/productos/1794119221_13b80353e38f3e04e21d.png', 0, '2026-11-08 00:28:46'),
(20, 9, 'http://localhost:8080/uploads/productos/1794134478_2b357611e2d53ee966ac.jpg', 1, '2026-11-08 04:41:18'),
(21, 7, 'http://localhost:8080/uploads/productos/1794134538_9a1542fa931348cafd2a.jpg', 1, '2026-11-08 04:42:18'),
(22, 13, 'http://localhost:8080/uploads/productos/1794134933_adf494dff7dd770fdf4b.jpg', 1, '2026-11-08 04:48:53'),
(23, 16, 'http://localhost:8080/uploads/productos/1794135063_7f806ba4537198f56840.jpg', 1, '2026-11-08 04:51:03'),
(24, 8, 'http://localhost:8080/uploads/productos/1794135367_0a7991e29bfe86be8ebe.jpg', 1, '2026-11-08 04:56:07'),
(25, 11, 'http://localhost:8080/uploads/productos/1794136158_1386eae2bb274e2933a4.jpg', 1, '2026-11-08 05:09:18'),
(26, 14, 'http://localhost:8080/uploads/productos/1794138184_d4dcf66dda146c437783.jpg', 1, '2026-11-08 05:43:04'),
(27, 10, 'http://localhost:8080/uploads/productos/1794138474_8225dcd518be9558f569.jpg', 1, '2026-11-08 05:47:54'),
(28, 15, 'http://localhost:8080/uploads/productos/1794139851_8ef169e38043ed1f1d9b.jpg', 1, '2026-11-08 06:10:51');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `imagen_referencia`
--

CREATE TABLE `imagen_referencia` (
  `id_imagen_referencia` int(10) UNSIGNED NOT NULL,
  `id_cotizacion` int(10) UNSIGNED NOT NULL,
  `url_imagen` varchar(500) NOT NULL,
  `fecha_subida` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `imagen_referencia`
--

INSERT INTO `imagen_referencia` (`id_imagen_referencia`, `id_cotizacion`, `url_imagen`, `fecha_subida`) VALUES
(5, 9, 'http://localhost:8080/uploads/referencias/1794140959_78cc2a2f56bff37b82a4.jpg', '2026-11-08 06:29:19');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `movimiento_inventario`
--

CREATE TABLE `movimiento_inventario` (
  `id_movimiento` int(10) UNSIGNED NOT NULL,
  `id_producto` int(10) UNSIGNED NOT NULL,
  `id_administrador` int(10) UNSIGNED NOT NULL,
  `tipo_movimiento` enum('entrada','salida','ajuste') NOT NULL,
  `cantidad` int(10) UNSIGNED NOT NULL,
  `existencia_anterior` int(10) UNSIGNED NOT NULL,
  `existencia_nueva` int(10) UNSIGNED NOT NULL,
  `motivo` varchar(255) DEFAULT NULL,
  `fecha_movimiento` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `movimiento_inventario`
--

INSERT INTO `movimiento_inventario` (`id_movimiento`, `id_producto`, `id_administrador`, `tipo_movimiento`, `cantidad`, `existencia_anterior`, `existencia_nueva`, `motivo`, `fecha_movimiento`) VALUES
(1, 16, 1, 'ajuste', 3, 3, 0, 'Actualización de existencias desde edición de producto', '2026-11-08 00:27:54'),
(2, 16, 1, 'ajuste', 4, 0, 4, 'Ajuste desde el panel administrativo', '2026-11-08 00:28:15'),
(3, 16, 1, 'ajuste', 4, 4, 8, 'Actualización de existencias desde edición de producto', '2026-11-08 00:28:46'),
(4, 16, 1, 'ajuste', 8, 8, 0, 'Ajuste desde el panel administrativo', '2026-11-08 00:29:06'),
(5, 5, 1, 'salida', 2, 2, 0, 'Compra confirmada de cotización #6', '2026-11-08 05:57:59'),
(6, 7, 1, 'salida', 1, 10, 9, 'Compra confirmada de cotización #6', '2026-11-08 05:57:59'),
(7, 8, 1, 'salida', 2, 8, 6, 'Compra confirmada de cotización #5', '2026-11-08 05:59:59'),
(8, 15, 1, 'ajuste', 3, 2, 5, 'Actualización de existencias desde edición de producto', '2026-11-08 06:10:51'),
(9, 16, 1, 'ajuste', 1, 0, 1, 'Ajuste desde el panel administrativo', '2026-11-08 06:11:08'),
(10, 14, 1, 'ajuste', 3, 4, 7, 'Ajuste desde el panel administrativo', '2026-11-08 06:19:18'),
(11, 8, 1, 'salida', 1, 6, 5, 'Compra confirmada de cotización #8', '2026-11-08 06:31:09'),
(12, 16, 1, 'salida', 1, 1, 0, 'Compra confirmada de cotización #8', '2026-11-08 06:31:09');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `producto`
--

CREATE TABLE `producto` (
  `id_producto` int(10) UNSIGNED NOT NULL,
  `id_categoria` int(10) UNSIGNED NOT NULL,
  `nombre` varchar(150) NOT NULL,
  `descripcion` varchar(500) DEFAULT NULL,
  `precio` decimal(10,2) NOT NULL,
  `existencias` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `icono` varchar(255) DEFAULT NULL,
  `estado` tinyint(1) NOT NULL DEFAULT 1,
  `fecha_registro` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `producto`
--

INSERT INTO `producto` (`id_producto`, `id_categoria`, `nombre`, `descripcion`, `precio`, `existencias`, `icono`, `estado`, `fecha_registro`) VALUES
(1, 1, 'Arco orgánico pastel', 'Decoración con globos en tonos rosa, lila y blanco. Ideal para cumpleaños y mesas principales.', 1850.00, 3, '🎈', 1, '2026-11-07 16:36:29'),
(2, 1, 'Decoración de cumpleaños rosa y lila', 'Montaje decorativo con arco de globos, pedestales y detalles florales en paleta pastel.', 2350.00, 2, '🎈', 1, '2026-11-07 16:36:29'),
(3, 2, 'Arco de baby shower con osito', 'Decoración en rosa, lila y blanco con arco orgánico, flores y detalle de osito.', 2600.00, 2, '🎈', 1, '2026-11-07 16:36:29'),
(4, 3, 'Decoración para revelación de género', 'Arco de globos rosa y azul con detalles blancos y dorados para una celebración especial.', 2800.00, 2, '🎈', 1, '2026-11-07 16:36:29'),
(5, 4, 'Arco elegante champagne y dorado', 'Arco orgánico en tonos marfil, champagne y dorado con follaje y detalles florales.', 3200.00, 0, '🎈', 1, '2026-11-07 16:36:29'),
(6, 5, 'Decoración de graduación negro y dorado', 'Montaje de globos negros, blancos y dorados con pedestales y detalles para graduación.', 2950.00, 2, '🎈', 1, '2026-11-07 16:36:29'),
(7, 1, 'Bouquet de cumpleaños', 'Arreglo de globos en tonos rosa y pastel.', 450.00, 9, '🎈', 1, '2026-11-08 00:24:59'),
(8, 1, 'Celebración especial', 'Una decoración alegre para un día inolvidable.', 380.00, 5, '🎉', 1, '2026-11-08 00:25:00'),
(9, 2, 'Bienvenida de bebé', 'Detalles delicados para una llegada especial.', 550.00, 6, '🧸', 1, '2026-11-08 00:25:01'),
(10, 7, 'Sorpresa romántica', 'Una sorpresa llena de cariño y color.', 380.00, 7, '💗', 1, '2026-11-08 00:25:01'),
(11, 5, 'Arreglo de graduación', 'Celebra ese logro que tanto esfuerzo costó.', 420.00, 5, '🎓', 1, '2026-11-08 00:25:03'),
(12, 9, 'Diseño personalizado', 'Un arreglo pensado según tu estilo y tus colores.', 0.00, 10, '🎨', 0, '2026-11-08 00:25:04'),
(13, 2, 'Globos en tonos pastel', 'Una combinación suave y elegante para decorar.', 320.00, 9, '🎈', 1, '2026-11-08 00:25:05'),
(14, 7, 'Detalle para aniversario', 'Un detalle bonito para compartir en pareja.', 490.00, 7, '', 1, '2026-11-08 00:25:07'),
(15, 7, 'Aniversario', 'Amor y bodas.', 500.00, 5, '🌸', 0, '2026-11-08 00:25:08'),
(16, 1, 'Bouquet de prueba', 'PRUEBA CAMBIO', 1000.00, 0, '💗', 1, '2026-11-08 00:27:01');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sesion`
--

CREATE TABLE `sesion` (
  `id_sesion` int(10) UNSIGNED NOT NULL,
  `id_usuario` int(10) UNSIGNED NOT NULL,
  `token` varchar(255) NOT NULL,
  `fecha_inicio` datetime NOT NULL DEFAULT current_timestamp(),
  `fecha_fin` datetime DEFAULT NULL,
  `estado` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario`
--

CREATE TABLE `usuario` (
  `id_usuario` int(10) UNSIGNED NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `correo` varchar(150) NOT NULL,
  `contrasena` varchar(255) NOT NULL,
  `rol` varchar(20) NOT NULL,
  `fecha_registro` datetime NOT NULL DEFAULT current_timestamp(),
  `estado` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuario`
--

INSERT INTO `usuario` (`id_usuario`, `nombre`, `correo`, `contrasena`, `rol`, `fecha_registro`, `estado`) VALUES
(1, 'Administrador Mundo de Globos', 'admin@mundodeglobos.com', '$2y$10$2d70ox4Imi3WGBJWKFuIT.HpeAfiR2WR9GRVfB1XVRluXm0VT3LCa', 'administrador', '2026-11-07 02:39:40', 1),
(2, 'Natalia Córdova', 'andrea@prueba.com', '$2y$10$jL4Ol3J6oYTK.O34qUcN8uzI14ZUW/MVJ3jhPTf7nrb6roMlGRZmG', 'cliente', '2026-11-07 13:29:26', 1),
(3, 'Vanesa', 'vane@prueba.com', '$2y$10$OTnAaYrJM29gX0y89HVQOOXsctJk7gpZr0CK0MX6wBdNSyXW4bMQW', 'cliente', '2026-11-08 03:40:43', 1);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `administrador`
--
ALTER TABLE `administrador`
  ADD PRIMARY KEY (`id_administrador`),
  ADD UNIQUE KEY `id_usuario` (`id_usuario`);

--
-- Indices de la tabla `categoria`
--
ALTER TABLE `categoria`
  ADD PRIMARY KEY (`id_categoria`);

--
-- Indices de la tabla `cliente`
--
ALTER TABLE `cliente`
  ADD PRIMARY KEY (`id_cliente`),
  ADD UNIQUE KEY `id_usuario` (`id_usuario`),
  ADD UNIQUE KEY `telefono` (`telefono`);

--
-- Indices de la tabla `cotizacion`
--
ALTER TABLE `cotizacion`
  ADD PRIMARY KEY (`id_cotizacion`),
  ADD KEY `idx_cotizacion_cliente` (`id_cliente`),
  ADD KEY `idx_cotizacion_estado` (`estado`),
  ADD KEY `idx_cotizacion_fecha_evento` (`fecha_evento`),
  ADD KEY `idx_cotizacion_archivada_estado` (`archivada`,`estado`);

--
-- Indices de la tabla `detalle_cotizacion`
--
ALTER TABLE `detalle_cotizacion`
  ADD PRIMARY KEY (`id_detalle`),
  ADD KEY `fk_detalle_cotizacion` (`id_cotizacion`),
  ADD KEY `idx_detalle_producto` (`id_producto`);

--
-- Indices de la tabla `favorito`
--
ALTER TABLE `favorito`
  ADD PRIMARY KEY (`id_favorito`),
  ADD UNIQUE KEY `uq_cliente_producto` (`id_cliente`,`id_producto`),
  ADD KEY `idx_favorito_producto` (`id_producto`);

--
-- Indices de la tabla `imagen_producto`
--
ALTER TABLE `imagen_producto`
  ADD PRIMARY KEY (`id_imagen`),
  ADD KEY `idx_imagen_producto` (`id_producto`);

--
-- Indices de la tabla `imagen_referencia`
--
ALTER TABLE `imagen_referencia`
  ADD PRIMARY KEY (`id_imagen_referencia`),
  ADD KEY `idx_referencia_cotizacion` (`id_cotizacion`);

--
-- Indices de la tabla `movimiento_inventario`
--
ALTER TABLE `movimiento_inventario`
  ADD PRIMARY KEY (`id_movimiento`),
  ADD KEY `idx_movimiento_producto` (`id_producto`),
  ADD KEY `idx_movimiento_administrador` (`id_administrador`),
  ADD KEY `idx_movimiento_fecha` (`fecha_movimiento`);

--
-- Indices de la tabla `producto`
--
ALTER TABLE `producto`
  ADD PRIMARY KEY (`id_producto`),
  ADD KEY `idx_producto_categoria` (`id_categoria`);

--
-- Indices de la tabla `sesion`
--
ALTER TABLE `sesion`
  ADD PRIMARY KEY (`id_sesion`),
  ADD UNIQUE KEY `token` (`token`),
  ADD KEY `idx_sesion_usuario` (`id_usuario`);

--
-- Indices de la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`id_usuario`),
  ADD UNIQUE KEY `correo` (`correo`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `administrador`
--
ALTER TABLE `administrador`
  MODIFY `id_administrador` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `categoria`
--
ALTER TABLE `categoria`
  MODIFY `id_categoria` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT de la tabla `cliente`
--
ALTER TABLE `cliente`
  MODIFY `id_cliente` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `cotizacion`
--
ALTER TABLE `cotizacion`
  MODIFY `id_cotizacion` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT de la tabla `detalle_cotizacion`
--
ALTER TABLE `detalle_cotizacion`
  MODIFY `id_detalle` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `favorito`
--
ALTER TABLE `favorito`
  MODIFY `id_favorito` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `imagen_producto`
--
ALTER TABLE `imagen_producto`
  MODIFY `id_imagen` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT de la tabla `imagen_referencia`
--
ALTER TABLE `imagen_referencia`
  MODIFY `id_imagen_referencia` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `movimiento_inventario`
--
ALTER TABLE `movimiento_inventario`
  MODIFY `id_movimiento` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT de la tabla `producto`
--
ALTER TABLE `producto`
  MODIFY `id_producto` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT de la tabla `sesion`
--
ALTER TABLE `sesion`
  MODIFY `id_sesion` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `usuario`
--
ALTER TABLE `usuario`
  MODIFY `id_usuario` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `administrador`
--
ALTER TABLE `administrador`
  ADD CONSTRAINT `fk_administrador_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `cliente`
--
ALTER TABLE `cliente`
  ADD CONSTRAINT `fk_cliente_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `cotizacion`
--
ALTER TABLE `cotizacion`
  ADD CONSTRAINT `fk_cotizacion_cliente` FOREIGN KEY (`id_cliente`) REFERENCES `cliente` (`id_cliente`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Filtros para la tabla `detalle_cotizacion`
--
ALTER TABLE `detalle_cotizacion`
  ADD CONSTRAINT `fk_detalle_cotizacion` FOREIGN KEY (`id_cotizacion`) REFERENCES `cotizacion` (`id_cotizacion`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_detalle_producto` FOREIGN KEY (`id_producto`) REFERENCES `producto` (`id_producto`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Filtros para la tabla `favorito`
--
ALTER TABLE `favorito`
  ADD CONSTRAINT `fk_favorito_cliente` FOREIGN KEY (`id_cliente`) REFERENCES `cliente` (`id_cliente`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_favorito_producto` FOREIGN KEY (`id_producto`) REFERENCES `producto` (`id_producto`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `imagen_producto`
--
ALTER TABLE `imagen_producto`
  ADD CONSTRAINT `fk_imagen_producto` FOREIGN KEY (`id_producto`) REFERENCES `producto` (`id_producto`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `imagen_referencia`
--
ALTER TABLE `imagen_referencia`
  ADD CONSTRAINT `fk_referencia_cotizacion` FOREIGN KEY (`id_cotizacion`) REFERENCES `cotizacion` (`id_cotizacion`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `movimiento_inventario`
--
ALTER TABLE `movimiento_inventario`
  ADD CONSTRAINT `fk_movimiento_administrador` FOREIGN KEY (`id_administrador`) REFERENCES `administrador` (`id_administrador`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_movimiento_producto` FOREIGN KEY (`id_producto`) REFERENCES `producto` (`id_producto`) ON UPDATE CASCADE;

--
-- Filtros para la tabla `producto`
--
ALTER TABLE `producto`
  ADD CONSTRAINT `fk_producto_categoria` FOREIGN KEY (`id_categoria`) REFERENCES `categoria` (`id_categoria`) ON UPDATE CASCADE;

--
-- Filtros para la tabla `sesion`
--
ALTER TABLE `sesion`
  ADD CONSTRAINT `fk_sesion_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
