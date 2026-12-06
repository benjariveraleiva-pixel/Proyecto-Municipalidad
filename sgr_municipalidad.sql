-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1:3306
-- Tiempo de generación: 06-12-2026 a las 00:14:59
-- Versión del servidor: 9.1.0
-- Versión de PHP: 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `sgr_municipalidad`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_group`
--

DROP TABLE IF EXISTS `auth_group`;
CREATE TABLE IF NOT EXISTS `auth_group` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_group_permissions`
--

DROP TABLE IF EXISTS `auth_group_permissions`;
CREATE TABLE IF NOT EXISTS `auth_group_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `group_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_permission`
--

DROP TABLE IF EXISTS `auth_permission`;
CREATE TABLE IF NOT EXISTS `auth_permission` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `content_type_id` int NOT NULL,
  `codename` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`)
) ENGINE=InnoDB AUTO_INCREMENT=105 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can view log entry', 1, 'view_logentry'),
(5, 'Can add permission', 3, 'add_permission'),
(6, 'Can change permission', 3, 'change_permission'),
(7, 'Can delete permission', 3, 'delete_permission'),
(8, 'Can view permission', 3, 'view_permission'),
(9, 'Can add group', 2, 'add_group'),
(10, 'Can change group', 2, 'change_group'),
(11, 'Can delete group', 2, 'delete_group'),
(12, 'Can view group', 2, 'view_group'),
(13, 'Can add user', 4, 'add_user'),
(14, 'Can change user', 4, 'change_user'),
(15, 'Can delete user', 4, 'delete_user'),
(16, 'Can view user', 4, 'view_user'),
(17, 'Can add content type', 5, 'add_contenttype'),
(18, 'Can change content type', 5, 'change_contenttype'),
(19, 'Can delete content type', 5, 'delete_contenttype'),
(20, 'Can view content type', 5, 'view_contenttype'),
(21, 'Can add session', 6, 'add_session'),
(22, 'Can change session', 6, 'change_session'),
(23, 'Can delete session', 6, 'delete_session'),
(24, 'Can view session', 6, 'view_session'),
(25, 'Can add asignacion meta', 8, 'add_asignacionmeta'),
(26, 'Can change asignacion meta', 8, 'change_asignacionmeta'),
(27, 'Can delete asignacion meta', 8, 'delete_asignacionmeta'),
(28, 'Can view asignacion meta', 8, 'view_asignacionmeta'),
(29, 'Can add cargo', 10, 'add_cargo'),
(30, 'Can change cargo', 10, 'change_cargo'),
(31, 'Can delete cargo', 10, 'delete_cargo'),
(32, 'Can view cargo', 10, 'view_cargo'),
(33, 'Can add delegacion', 11, 'add_delegacion'),
(34, 'Can change delegacion', 11, 'change_delegacion'),
(35, 'Can delete delegacion', 11, 'delete_delegacion'),
(36, 'Can view delegacion', 11, 'view_delegacion'),
(37, 'Can add meta', 18, 'add_meta'),
(38, 'Can change meta', 18, 'change_meta'),
(39, 'Can delete meta', 18, 'delete_meta'),
(40, 'Can view meta', 18, 'view_meta'),
(41, 'Can add rol', 20, 'add_rol'),
(42, 'Can change rol', 20, 'change_rol'),
(43, 'Can delete rol', 20, 'delete_rol'),
(44, 'Can view rol', 20, 'view_rol'),
(45, 'Can add tipo atencion', 23, 'add_tipoatencion'),
(46, 'Can change tipo atencion', 23, 'change_tipoatencion'),
(47, 'Can delete tipo atencion', 23, 'delete_tipoatencion'),
(48, 'Can view tipo atencion', 23, 'view_tipoatencion'),
(49, 'Can add actividad', 7, 'add_actividad'),
(50, 'Can change actividad', 7, 'change_actividad'),
(51, 'Can delete actividad', 7, 'delete_actividad'),
(52, 'Can view actividad', 7, 'view_actividad'),
(53, 'Can add funcionario', 13, 'add_funcionario'),
(54, 'Can change funcionario', 13, 'change_funcionario'),
(55, 'Can delete funcionario', 13, 'delete_funcionario'),
(56, 'Can view funcionario', 13, 'view_funcionario'),
(57, 'Can add evidencia', 12, 'add_evidencia'),
(58, 'Can change evidencia', 12, 'change_evidencia'),
(59, 'Can delete evidencia', 12, 'delete_evidencia'),
(60, 'Can view evidencia', 12, 'view_evidencia'),
(61, 'Can add bitacora auditoria', 9, 'add_bitacoraauditoria'),
(62, 'Can change bitacora auditoria', 9, 'change_bitacoraauditoria'),
(63, 'Can delete bitacora auditoria', 9, 'delete_bitacoraauditoria'),
(64, 'Can view bitacora auditoria', 9, 'view_bitacoraauditoria'),
(65, 'Can add hito', 16, 'add_hito'),
(66, 'Can change hito', 16, 'change_hito'),
(67, 'Can delete hito', 16, 'delete_hito'),
(68, 'Can view hito', 16, 'view_hito'),
(69, 'Can add territorio', 22, 'add_territorio'),
(70, 'Can change territorio', 22, 'change_territorio'),
(71, 'Can delete territorio', 22, 'delete_territorio'),
(72, 'Can view territorio', 22, 'view_territorio'),
(73, 'Can add junta vecinos', 17, 'add_juntavecinos'),
(74, 'Can change junta vecinos', 17, 'change_juntavecinos'),
(75, 'Can delete junta vecinos', 17, 'delete_juntavecinos'),
(76, 'Can view junta vecinos', 17, 'view_juntavecinos'),
(77, 'Can add subtipo atencion', 21, 'add_subtipoatencion'),
(78, 'Can change subtipo atencion', 21, 'change_subtipoatencion'),
(79, 'Can delete subtipo atencion', 21, 'delete_subtipoatencion'),
(80, 'Can view subtipo atencion', 21, 'view_subtipoatencion'),
(81, 'Can add trimestre', 24, 'add_trimestre'),
(82, 'Can change trimestre', 24, 'change_trimestre'),
(83, 'Can delete trimestre', 24, 'delete_trimestre'),
(84, 'Can view trimestre', 24, 'view_trimestre'),
(85, 'Can add tubo carta', 25, 'add_tubocarta'),
(86, 'Can change tubo carta', 25, 'change_tubocarta'),
(87, 'Can delete tubo carta', 25, 'delete_tubocarta'),
(88, 'Can view tubo carta', 25, 'view_tubocarta'),
(89, 'Can add historial tubo', 15, 'add_historialtubo'),
(90, 'Can change historial tubo', 15, 'change_historialtubo'),
(91, 'Can delete historial tubo', 15, 'delete_historialtubo'),
(92, 'Can view historial tubo', 15, 'view_historialtubo'),
(93, 'Can add vecino', 26, 'add_vecino'),
(94, 'Can change vecino', 26, 'change_vecino'),
(95, 'Can delete vecino', 26, 'delete_vecino'),
(96, 'Can view vecino', 26, 'view_vecino'),
(97, 'Can add participacion junta', 19, 'add_participacionjunta'),
(98, 'Can change participacion junta', 19, 'change_participacionjunta'),
(99, 'Can delete participacion junta', 19, 'delete_participacionjunta'),
(100, 'Can view participacion junta', 19, 'view_participacionjunta'),
(101, 'Can add gestion social', 14, 'add_gestionsocial'),
(102, 'Can change gestion social', 14, 'change_gestionsocial'),
(103, 'Can delete gestion social', 14, 'delete_gestionsocial'),
(104, 'Can view gestion social', 14, 'view_gestionsocial');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_user`
--

DROP TABLE IF EXISTS `auth_user`;
CREATE TABLE IF NOT EXISTS `auth_user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `password` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `first_name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(254) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `auth_user`
--

INSERT INTO `auth_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`) VALUES
(1, 'pbkdf2_sha256$1500000$11arbgGT9mpKetsiowJR16$r/8RRA58gbs72ufbN21O+baWAe10j7h92yIXK1+dv08=', '2026-12-05 21:14:45.682923', 1, 'admin_sgr', 'Administrador', 'SGR', 'admin@laserena.cl', 1, 1, '2026-11-13 00:20:00.550703'),
(9, 'pbkdf2_sha256$1500000$H1z0bwyxEO7pgu67cfu0m8$33ZtY56FZXnZeJnorseZDzTM1SPlDOStD/pJrT7vteA=', '2026-12-05 20:59:09.878489', 0, 'admin', 'Administrador', 'Demostración', 'admin.demo@muni-demo.cl', 1, 1, '2026-12-05 20:01:10.600944'),
(10, 'pbkdf2_sha256$1500000$ddY7IDG2YizTvSkC9Bc676$KlLfV2hL5SUYChtpTCETkc9/1nolqwkkbDxl7CTaFoQ=', '2026-12-05 20:44:31.044510', 0, 'delegado', 'Delegado', 'Demostración', 'delegado.demo@muni-demo.cl', 0, 1, '2026-12-05 20:01:11.548623'),
(11, 'pbkdf2_sha256$1500000$0wNXut6By7aJdiOMO9wjjN$IuI7bYFxJjh0pgB5Qpf1P4w1nvOfL9Rs/Xgqem5sxmY=', '2026-12-05 21:24:08.261489', 0, 'funcionario', 'Funcionario', 'Demostración', 'funcionario.demo@muni-demo.cl', 0, 1, '2026-12-05 20:01:12.540780'),
(12, 'pbkdf2_sha256$1500000$mDjkdQcOMGEUncWXFsCs16$HNY/vRoPWiOLE7oErdrVl/hA2MChhBHfgzQ5ibfqMYY=', '2026-12-05 21:07:16.752044', 0, 'supervisor', 'Supervisor', 'Verificador', 'supervisor.demo@muni-demo.cl', 0, 1, '2026-12-05 20:01:13.487857'),
(13, 'pbkdf2_sha256$1500000$hOItZmuTyYVIiXWUqFggJi$8cPk9tIyoCKbf647Am1SRlJCpCohsq0v23lwfPUx54M=', NULL, 0, 'camila.rojas', 'Camila', 'Rojas Muñoz', 'camila.rojas@muni-demo.cl', 0, 1, '2026-12-05 20:01:14.472808'),
(14, 'pbkdf2_sha256$1500000$usZFTAcWGUpzAYvOnfw45S$+lHpS/0oRzB5Okj7UFWEBRSOU59qIOI5CRm1eUkw7vs=', NULL, 0, 'rodrigo.silva', 'Rodrigo', 'Silva Contreras', 'rodrigo.silva@muni-demo.cl', 0, 1, '2026-12-05 20:01:15.647865'),
(15, 'pbkdf2_sha256$1500000$1djo3qVCAC9IL7BlMPXxDR$wJ+A0yNrYTgGbMO6rirzpfwZ9a6UeHpk7LGuq2ugazc=', NULL, 0, 'matias.fuentes', 'Matías', 'Fuentes Araya', 'matias.fuentes@muni-demo.cl', 0, 1, '2026-12-05 20:01:16.827052'),
(16, 'pbkdf2_sha256$1500000$vhmR5G03qbWp7YbqFvwvv6$8KIEss1cVn4L7uQuNdpn0PlxuYaIG2s+Q0fcR24lkQw=', NULL, 0, 'valentina.paredes', 'Valentina', 'Paredes Cortés', 'valentina.paredes@muni-demo.cl', 0, 1, '2026-12-05 20:01:18.657003'),
(17, 'pbkdf2_sha256$1500000$t1EHMlDrn5hX9wmZtCzjU6$IBe+flEjvulDlNYUE2chEcvWiWDDa6Ein8CigDWw6FM=', NULL, 0, 'sebastian.morales', 'Sebastián', 'Morales Herrera', 'sebastian.morales@muni-demo.cl', 0, 1, '2026-12-05 20:01:20.413729'),
(18, 'pbkdf2_sha256$1500000$GpXoqU0YGIxymQCEvqtvup$Lnaw5ijS1PsjPOPkjeDMBENosTzBlmBUHuuADrHG/dk=', NULL, 0, 'javiera.pizarro', 'Javiera', 'Pizarro Vega', 'javiera.pizarro@muni-demo.cl', 0, 1, '2026-12-05 20:01:22.007150'),
(19, 'pbkdf2_sha256$1500000$DSNYmAEirIdNT0uoURKu9V$vPAcpeHeXcAiYotWa30K45Y2PDyFLkHE/4wp7XujOpI=', NULL, 0, 'felipe.castillo', 'Felipe', 'Castillo Núñez', 'felipe.castillo@muni-demo.cl', 0, 1, '2026-12-05 20:01:23.835950'),
(20, 'pbkdf2_sha256$1500000$fbRJfAEEOB0pqDoK11zl72$yCnOKxOOzRdtLKL+MdtiQa15Gh3IOw61e+v5jwYsUrk=', NULL, 0, 'constanza.tapia', 'Constanza', 'Tapia Olivares', 'constanza.tapia@muni-demo.cl', 0, 1, '2026-12-05 20:01:25.733220');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_user_groups`
--

DROP TABLE IF EXISTS `auth_user_groups`;
CREATE TABLE IF NOT EXISTS `auth_user_groups` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `group_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_user_user_permissions`
--

DROP TABLE IF EXISTS `auth_user_user_permissions`;
CREATE TABLE IF NOT EXISTS `auth_user_user_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_admin_log`
--

DROP TABLE IF EXISTS `django_admin_log`;
CREATE TABLE IF NOT EXISTS `django_admin_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext COLLATE utf8mb4_unicode_ci,
  `object_repr` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `action_flag` smallint UNSIGNED NOT NULL,
  `change_message` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `content_type_id` int DEFAULT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`)
) ;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_content_type`
--

DROP TABLE IF EXISTS `django_content_type`;
CREATE TABLE IF NOT EXISTS `django_content_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(2, 'auth', 'group'),
(3, 'auth', 'permission'),
(4, 'auth', 'user'),
(5, 'contenttypes', 'contenttype'),
(6, 'sessions', 'session'),
(7, 'sgr', 'actividad'),
(8, 'sgr', 'asignacionmeta'),
(9, 'sgr', 'bitacoraauditoria'),
(10, 'sgr', 'cargo'),
(11, 'sgr', 'delegacion'),
(12, 'sgr', 'evidencia'),
(13, 'sgr', 'funcionario'),
(14, 'sgr', 'gestionsocial'),
(15, 'sgr', 'historialtubo'),
(16, 'sgr', 'hito'),
(17, 'sgr', 'juntavecinos'),
(18, 'sgr', 'meta'),
(19, 'sgr', 'participacionjunta'),
(20, 'sgr', 'rol'),
(21, 'sgr', 'subtipoatencion'),
(22, 'sgr', 'territorio'),
(23, 'sgr', 'tipoatencion'),
(24, 'sgr', 'trimestre'),
(25, 'sgr', 'tubocarta'),
(26, 'sgr', 'vecino');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_migrations`
--

DROP TABLE IF EXISTS `django_migrations`;
CREATE TABLE IF NOT EXISTS `django_migrations` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `app` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2026-11-13 00:17:55.289519'),
(2, 'auth', '0001_initial', '2026-11-13 00:17:55.725865'),
(3, 'admin', '0001_initial', '2026-11-13 00:17:55.841833'),
(4, 'admin', '0002_logentry_remove_auto_add', '2026-11-13 00:17:55.850041'),
(5, 'admin', '0003_logentry_add_action_flag_choices', '2026-11-13 00:17:55.857372'),
(6, 'contenttypes', '0002_remove_content_type_name', '2026-11-13 00:17:55.925228'),
(7, 'auth', '0002_alter_permission_name_max_length', '2026-11-13 00:17:55.987062'),
(8, 'auth', '0003_alter_user_email_max_length', '2026-11-13 00:17:56.010314'),
(9, 'auth', '0004_alter_user_username_opts', '2026-11-13 00:17:56.025549'),
(10, 'auth', '0005_alter_user_last_login_null', '2026-11-13 00:17:56.078567'),
(11, 'auth', '0006_require_contenttypes_0002', '2026-11-13 00:17:56.080394'),
(12, 'auth', '0007_alter_validators_add_error_messages', '2026-11-13 00:17:56.091735'),
(13, 'auth', '0008_alter_user_username_max_length', '2026-11-13 00:17:56.146626'),
(14, 'auth', '0009_alter_user_last_name_max_length', '2026-11-13 00:17:56.194529'),
(15, 'auth', '0010_alter_group_name_max_length', '2026-11-13 00:17:56.211172'),
(16, 'auth', '0011_update_proxy_permissions', '2026-11-13 00:17:56.218913'),
(17, 'auth', '0012_alter_user_first_name_max_length', '2026-11-13 00:17:56.270628'),
(18, 'sessions', '0001_initial', '2026-11-13 00:17:56.294195'),
(19, 'sgr', '0001_initial', '2026-11-13 00:17:59.407221'),
(20, 'sgr', '0002_funcionario_codigo_expiracion_and_more', '2026-11-13 00:17:59.508728'),
(21, 'sgr', '0003_gestionsocial', '2026-11-13 00:17:59.681683'),
(22, 'sgr', '0004_alter_vecino_correo_alter_vecino_direccion', '2026-11-23 20:36:12.067942'),
(23, 'sgr', '0005_actividad_entidad_reparacion_and_more', '2026-11-26 18:30:45.020596'),
(24, 'sgr', '0006_funcionario_tutoriales_vistos', '2026-12-02 00:43:15.251224'),
(25, 'sgr', '0007_tubocarta_tipo_documento_asunto_archivo_pdf', '2026-12-03 23:42:33.080795'),
(26, 'sgr', '0008_seguridad_legal_integral', '2026-12-04 00:39:21.024788');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_session`
--

DROP TABLE IF EXISTS `django_session`;
CREATE TABLE IF NOT EXISTS `django_session` (
  `session_key` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `session_data` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('2veekkxybvnp4fdcf6bssje3s5lh2hdp', '.eJxVjjkOgzAQRe_iOkIe7JmBlOlzBsvLEEgiLLGIIsrdYySK0P7l_f9Rzq9L79ZZJjckdVUA6vIvBh9fMu5OevrxkauYx2UaQrVHqsOdq3tO8r4d2ROg93Nf2l0UAjTetsKoTWfJpEbrhohbBDABNQfSIMQoUFuNgGi6jqE21qMt0PkxuW0YU97cksvQ_okDpxCFC9QScAPWe5IY6ti0FOtzq9xT12Va5fsDmdtPNg:1xZxEo:I6pAgyof9LYo98OXxmfsq5ulrSYUJ2cnE7hj17as8kQ', '2026-12-05 21:54:10.718236');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sgr_actividad`
--

DROP TABLE IF EXISTS `sgr_actividad`;
CREATE TABLE IF NOT EXISTS `sgr_actividad` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `codigo` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha_registro` datetime(6) NOT NULL,
  `fecha_actividad` date NOT NULL,
  `tipo_actividad` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `origen` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `solicitante_nombre` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `solicitante_rut` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `solicitante_telefono` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ingresa_al_tubo` tinyint(1) NOT NULL,
  `area_apoyo` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha_compromiso` date DEFAULT NULL,
  `estado_tubo` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `avances_observaciones` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha_cierre` date DEFAULT NULL,
  `estado_verificacion` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `observacion_verificador` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha_verificacion` datetime(6) DEFAULT NULL,
  `meta_asignada_id` bigint NOT NULL,
  `funcionario_autor_id` bigint NOT NULL,
  `responsable_tubo_id` bigint NOT NULL,
  `verificado_por_id` bigint DEFAULT NULL,
  `hito_id` bigint DEFAULT NULL,
  `territorio_id` bigint NOT NULL,
  `vecino_solicitante_id` bigint DEFAULT NULL,
  `entidad_reparacion` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `etapa_seguimiento` smallint UNSIGNED NOT NULL,
  `fecha_etapa_2` date DEFAULT NULL,
  `fecha_etapa_3` date DEFAULT NULL,
  `fecha_etapa_4` date DEFAULT NULL,
  `fecha_etapa_5` date DEFAULT NULL,
  `junta_solicitante_id` bigint DEFAULT NULL,
  `obs_etapa_2` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `obs_etapa_3` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `obs_etapa_4` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `obs_etapa_5` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo_solicitante` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo` (`codigo`),
  KEY `sgr_actividad_funcionario_autor_id_20a7106e_fk_sgr_funci` (`funcionario_autor_id`),
  KEY `sgr_actividad_responsable_tubo_id_d7ec4855_fk_sgr_funcionario_id` (`responsable_tubo_id`),
  KEY `sgr_actividad_verificado_por_id_97b52e9c_fk_sgr_funcionario_id` (`verificado_por_id`),
  KEY `sgr_actividad_hito_id_37cb9844_fk_sgr_hito_id` (`hito_id`),
  KEY `sgr_actividad_territorio_id_2f93cfcc_fk_sgr_territorio_id` (`territorio_id`),
  KEY `sgr_actividad_vecino_solicitante_id_0f641294_fk_sgr_vecino_id` (`vecino_solicitante_id`),
  KEY `sgr_actividad_meta_asignada_id_7c42c822_fk_sgr_asignacionmeta_id` (`meta_asignada_id`),
  KEY `sgr_actividad_junta_solicitante_id_60122913_fk_sgr_junta` (`junta_solicitante_id`)
) ;

--
-- Volcado de datos para la tabla `sgr_actividad`
--

INSERT INTO `sgr_actividad` (`id`, `codigo`, `fecha_registro`, `fecha_actividad`, `tipo_actividad`, `descripcion`, `origen`, `solicitante_nombre`, `solicitante_rut`, `solicitante_telefono`, `ingresa_al_tubo`, `area_apoyo`, `fecha_compromiso`, `estado_tubo`, `avances_observaciones`, `fecha_cierre`, `estado_verificacion`, `observacion_verificador`, `fecha_verificacion`, `meta_asignada_id`, `funcionario_autor_id`, `responsable_tubo_id`, `verificado_por_id`, `hito_id`, `territorio_id`, `vecino_solicitante_id`, `entidad_reparacion`, `etapa_seguimiento`, `fecha_etapa_2`, `fecha_etapa_3`, `fecha_etapa_4`, `fecha_etapa_5`, `junta_solicitante_id`, `obs_etapa_2`, `obs_etapa_3`, `obs_etapa_4`, `obs_etapa_5`, `tipo_solicitante`) VALUES
(1, 'AC-0001', '2026-12-05 20:01:28.116451', '2026-10-08', 'Atención presencial por subsidio de agua potable', 'Orientación y recepción de antecedentes para postulación a subsidio de agua potable en oficina central.', 'EXTERNO', 'Elena Vargas Morales', '12.340.237-5', '+56 9 5551 1001', 1, 'DIDECO', '2026-10-20', 'CERRADO', 'Seguimiento activo coordinado con DIDECO.', '2026-10-16', 'APROBADA_PONDERA', 'Documentación completa y ficha validada.', '2026-12-03 20:01:28.112847', 9, 6, 6, 5, 1, 1, 1, 'DIDECO', 5, '2026-10-09', '2026-10-11', '2026-10-14', '2026-10-16', NULL, 'Verificación inicial realizada en terreno con registro de respaldo.', 'Derivado formalmente a DIDECO para ejecución técnica.', 'Trabajo revisado en terreno con conformidad de solicitante.', 'Actividad aprobada y cerrada por control de verificación.', 'VECINO'),
(2, 'AC-0002', '2026-12-05 20:01:28.236070', '2026-10-19', 'Atención telefónica por reclamo de aseo urbano', 'Coordinación con unidad de aseo por retraso en retiro de residuos domiciliarios en calle Cordovez.', 'EXTERNO', 'María José Araya Pizarro', '12.340.511-0', '+56 9 5551 1003', 1, 'Dirección de Aseo y Ornato', '2026-10-28', 'CERRADO', 'Seguimiento activo coordinado con Dirección de Aseo y Ornato.', '2026-10-27', 'APROBADA_PONDERA', 'Respaldo fotográfico conforme, suma a la meta.', '2026-12-03 20:01:28.232701', 9, 6, 6, 5, 1, 1, 3, 'Dirección de Aseo y Ornato', 5, '2026-10-20', '2026-10-22', '2026-10-25', '2026-10-27', NULL, 'Verificación inicial realizada en terreno con registro de respaldo.', 'Derivado formalmente a Dirección de Aseo y Ornato para ejecución técnica.', 'Trabajo revisado en terreno con conformidad de solicitante.', 'Actividad aprobada y cerrada por control de verificación.', 'VECINO'),
(3, 'AC-0003', '2026-12-05 20:01:28.302760', '2026-11-04', 'Visita domiciliaria de evaluación socioeconómica', 'Visita en terreno a familia adulto mayor de calle Los Carrera para emisión de informe social.', 'TERRENO', 'Héctor Molina Castillo', '12.340.648-6', '+56 9 5551 1004', 0, 'DIDECO', NULL, 'NO_APLICA', '', NULL, 'APROBADA_PONDERA', 'Informe social validado sin observaciones.', '2026-12-03 20:01:28.299559', 8, 6, 6, 5, 1, 1, 4, 'DIDECO', 5, '2026-11-05', '2026-11-07', '2026-11-10', '2026-11-12', NULL, 'Verificación inicial realizada en terreno con registro de respaldo.', 'Derivado formalmente a DIDECO para ejecución técnica.', 'Trabajo revisado en terreno con conformidad de solicitante.', 'Actividad aprobada y cerrada por control de verificación.', 'VECINO'),
(4, 'AC-0004', '2026-12-05 20:01:28.469399', '2026-11-12', 'Reposición de luminaria patrimonial en calle Prat', 'Se detectan 3 faroles apagados en acceso poniente a Plaza de Armas; derivados a Alumbrado Público.', 'TERRENO', 'JJVV Plaza de Armas y Centro', '', '', 1, 'Alumbrado Público', '2026-12-12', 'REALIZADO', 'Seguimiento activo coordinado con Alumbrado Público.', NULL, 'PENDIENTE', '', NULL, 10, 7, 7, NULL, 1, 1, NULL, 'Alumbrado Público', 4, '2026-11-13', '2026-11-15', '2026-11-18', NULL, 1, 'Verificación inicial realizada en terreno con registro de respaldo.', 'Derivado formalmente a Alumbrado Público para ejecución técnica.', 'Trabajo revisado en terreno con conformidad de solicitante.', '', 'JUNTA'),
(5, 'AC-0005', '2026-12-05 20:01:28.542211', '2026-11-20', 'Coordinación de accesibilidad universal en vereda Balmaceda', 'Requerimiento vecinal por baldosa suelta frente a centro médico; en proceso de reparación con DOM.', 'EXTERNO', 'Patricio Gutiérrez Soto', '12.340.374-6', '+56 9 5551 1002', 1, 'Dirección de Obras', '2026-11-29', 'VENCIDO', 'Seguimiento activo coordinado con Dirección de Obras.', NULL, 'PENDIENTE', '', NULL, 1, 2, 2, NULL, 1, 1, 2, 'Dirección de Obras', 3, '2026-11-21', '2026-11-23', NULL, NULL, NULL, 'Verificación inicial realizada en terreno con registro de respaldo.', 'Derivado formalmente a Dirección de Obras para ejecución técnica.', '', '', 'VECINO'),
(6, 'AC-0006', '2026-12-05 20:01:28.580774', '2026-11-28', 'Reunión de seguridad con JJVV Barrio Santa Lucía', 'Levantamiento de actas y mapa de puntos oscuros junto a la directiva del barrio patrimonial.', 'TERRENO', 'JJVV Barrio Patrimonial Santa Lucía', '', '', 1, 'Seguridad Ciudadana', '2026-12-03', 'CERRADO', 'Seguimiento activo coordinado con Seguridad Ciudadana.', '2026-12-06', 'APROBADA_PONDERA', 'Acta firmada y listado de asistencia conformes.', '2026-12-03 20:01:28.577222', 11, 7, 7, 5, 1, 1, NULL, 'Seguridad Ciudadana', 5, '2026-11-29', '2026-12-01', '2026-12-04', '2026-12-06', 2, 'Verificación inicial realizada en terreno con registro de respaldo.', 'Derivado formalmente a Seguridad Ciudadana para ejecución técnica.', 'Trabajo revisado en terreno con conformidad de solicitante.', 'Actividad aprobada y cerrada por control de verificación.', 'JUNTA'),
(7, 'AC-0007', '2026-12-05 20:01:28.651985', '2026-10-12', 'Seguimiento social a beca de apoyo estudiantil', 'Revisión de antecedentes y derivación de vecino del sector Colina El Pino a programa municipal.', 'EXTERNO', 'Tomás Espinoza Rojas', '12.340.922-1', '+56 9 5551 1006', 0, 'DIDECO', NULL, 'NO_APLICA', '', NULL, 'APROBADA_PONDERA', 'Verificado correctamente.', '2026-12-03 20:01:28.648634', 8, 6, 6, 5, 3, 2, 6, 'DIDECO', 5, '2026-10-13', '2026-10-15', '2026-10-18', '2026-10-20', NULL, 'Verificación inicial realizada en terreno con registro de respaldo.', 'Derivado formalmente a DIDECO para ejecución técnica.', 'Trabajo revisado en terreno con conformidad de solicitante.', 'Actividad aprobada y cerrada por control de verificación.', 'VECINO'),
(8, 'AC-0008', '2026-12-05 20:01:28.722114', '2026-10-26', 'Entrega de ayuda paliativa a familia en situación de emergencia', 'Visita de verificación y entrega de canasta familiar y frazadas tras anegamiento en vivienda.', 'TERRENO', 'Francisca Salazar Núñez', '12.341.059-9', '+56 9 5551 1007', 1, 'Emergencias / DIDECO', '2026-11-02', 'CERRADO', 'Seguimiento activo coordinado con Emergencias / DIDECO.', '2026-11-03', 'APROBADA_PONDERA', 'Acta de entrega firmada y evidencia completa.', '2026-12-03 20:01:28.718845', 8, 6, 6, 5, 3, 2, 7, 'Emergencias / DIDECO', 5, '2026-10-27', '2026-10-29', '2026-11-01', '2026-11-03', NULL, 'Verificación inicial realizada en terreno con registro de respaldo.', 'Derivado formalmente a Emergencias / DIDECO para ejecución técnica.', 'Trabajo revisado en terreno con conformidad de solicitante.', 'Actividad aprobada y cerrada por control de verificación.', 'VECINO'),
(9, 'AC-0009', '2026-12-05 20:01:28.791719', '2026-11-09', 'Atención telefónica por poda de árboles en Av. Cisternas', 'Solicitud de despeje de ramas que obstruyen señalética de tránsito y luminarias peatonales.', 'EXTERNO', 'Daniela Cortés Fuentes', '12.341.333-4', '+56 9 5551 1009', 1, 'Parques y Jardines', '2026-11-22', 'CERRADO', 'Seguimiento activo coordinado con Parques y Jardines.', '2026-11-17', 'APROBADA_PONDERA', 'Respaldo de poda completada conforme.', '2026-12-03 20:01:28.788453', 9, 6, 6, 5, 3, 2, 9, 'Parques y Jardines', 5, '2026-11-10', '2026-11-12', '2026-11-15', '2026-11-17', NULL, 'Verificación inicial realizada en terreno con registro de respaldo.', 'Derivado formalmente a Parques y Jardines para ejecución técnica.', 'Trabajo revisado en terreno con conformidad de solicitante.', 'Actividad aprobada y cerrada por control de verificación.', 'VECINO'),
(10, 'AC-0010', '2026-12-05 20:01:28.864457', '2026-11-18', 'Reparación de reja perimetral en multicancha Colina El Pino', 'Inspección técnica de malla rota y derivación a cuadrilla de Operaciones Municipales.', 'TERRENO', 'JJVV Colina El Pino', '', '', 1, 'Operaciones Municipales', '2026-12-15', 'EN_PROCESO', 'Seguimiento activo coordinado con Operaciones Municipales.', NULL, 'SOLICITUD_ANTECEDENTES', 'Se solicita adjuntar cotización o registro de derivación a Operaciones.', '2026-12-03 20:01:28.860893', 10, 7, 7, 5, NULL, 2, NULL, '', 2, '2026-11-19', NULL, NULL, NULL, 3, 'Verificación inicial realizada en terreno con registro de respaldo.', '', '', '', 'JUNTA'),
(11, 'AC-0011', '2026-12-05 20:01:28.900912', '2026-11-24', 'Respuesta formal a oficio de JJVV Villa Cisternas Norte', 'Elaboración y despacho de respuesta por solicitud de lomo de toro en pasaje Los Lúcumos.', 'INTERNO', 'JJVV Villa Cisternas Norte', '', '', 1, 'Dirección de Tránsito', '2026-12-01', 'CERRADO', 'Seguimiento activo coordinado con Dirección de Tránsito.', '2026-12-02', 'APROBADA_PONDERA', 'Oficio de respuesta timbrado y verificado.', '2026-12-03 20:01:28.897556', 2, 2, 2, 5, 3, 2, NULL, 'Dirección de Tránsito', 5, '2026-11-25', '2026-11-27', '2026-11-30', '2026-12-02', 4, 'Verificación inicial realizada en terreno con registro de respaldo.', 'Derivado formalmente a Dirección de Tránsito para ejecución técnica.', 'Trabajo revisado en terreno con conformidad de solicitante.', 'Actividad aprobada y cerrada por control de verificación.', 'JUNTA'),
(12, 'AC-0012', '2026-12-05 20:01:28.965984', '2026-12-01', 'Catastro de baches en calle Benavente', 'Registro inicial de deterioro de calzada frente a paradero universitario; pendiente visita técnica.', 'EXTERNO', 'Cristián Paredes Vega', '12.341.196-K', '+56 9 5551 1008', 1, 'Dirección de Obras', '2026-12-18', 'PENDIENTE', 'Seguimiento activo coordinado con Dirección de Obras.', NULL, 'PENDIENTE', '', NULL, 10, 7, 7, NULL, NULL, 2, 8, '', 1, NULL, NULL, NULL, NULL, NULL, '', '', '', '', 'VECINO'),
(13, 'AC-0013', '2026-12-05 20:01:28.970947', '2026-10-07', 'Reposición de 6 luminarias LED en Av. Viña del Mar', 'Recorrido nocturno con directiva vecinal y reposición ejecutada por cuadrilla eléctrica municipal.', 'TERRENO', 'JJVV Espejo del Sol', '', '', 1, 'Alumbrado Público', '2026-10-25', 'CERRADO', 'Seguimiento activo coordinado con Alumbrado Público.', '2026-10-15', 'APROBADA_PONDERA', 'Evidencia nocturna antes y después verificada.', '2026-12-03 20:01:28.967966', 3, 3, 3, 5, 5, 3, NULL, 'Alumbrado Público', 5, '2026-10-08', '2026-10-10', '2026-10-13', '2026-10-15', 5, 'Verificación inicial realizada en terreno con registro de respaldo.', 'Derivado formalmente a Alumbrado Público para ejecución técnica.', 'Trabajo revisado en terreno con conformidad de solicitante.', 'Actividad aprobada y cerrada por control de verificación.', 'JUNTA'),
(14, 'AC-0014', '2026-12-05 20:01:29.039542', '2026-10-21', 'Asamblea territorial con JJVV Espejo del Sol', 'Presentación de cartera de proyectos 2026 y levantamiento de prioridades del barrio.', 'TERRENO', 'JJVV Espejo del Sol', '', '', 1, 'OOCC', '2026-10-30', 'CERRADO', 'Seguimiento activo coordinado con OOCC.', '2026-10-29', 'APROBADA_PONDERA', 'Lista de asistencia y registro fotográfico válidos.', '2026-12-03 20:01:29.036309', 4, 3, 3, 5, 5, 3, NULL, 'OOCC', 5, '2026-10-22', '2026-10-24', '2026-10-27', '2026-10-29', 5, 'Verificación inicial realizada en terreno con registro de respaldo.', 'Derivado formalmente a OOCC para ejecución técnica.', 'Trabajo revisado en terreno con conformidad de solicitante.', 'Actividad aprobada y cerrada por control de verificación.', 'JUNTA'),
(15, 'AC-0015', '2026-12-05 20:01:29.104777', '2026-11-03', 'Atención presencial por certificación de residencia y becas', 'Atención a vecina de Av. Islón con derivación a plataforma de becas municipales.', 'EXTERNO', 'Rosa Campos Herrera', '12.341.607-4', '+56 9 5551 1011', 0, 'DIDECO', NULL, 'NO_APLICA', '', NULL, 'APROBADA_PONDERA', 'Atención registrada en plazo y con respaldo.', '2026-12-03 20:01:29.101495', 12, 8, 8, 5, 5, 3, 11, 'DIDECO', 5, '2026-11-04', '2026-11-06', '2026-11-09', '2026-11-11', NULL, 'Verificación inicial realizada en terreno con registro de respaldo.', 'Derivado formalmente a DIDECO para ejecución técnica.', 'Trabajo revisado en terreno con conformidad de solicitante.', 'Actividad aprobada y cerrada por control de verificación.', 'VECINO'),
(16, 'AC-0016', '2026-12-05 20:01:29.173710', '2026-11-14', 'Limpieza de sumideros de aguas lluvias en Gaspar Marín', 'Retiro de sedimentos y basura acumulada en rejillas antes de mantención preventiva.', 'TERRENO', 'Carolina Bustos Olivares', '12.341.881-6', '+56 9 5551 1013', 1, 'DISERCO', '2026-11-24', 'CERRADO', 'Seguimiento activo coordinado con DISERCO.', '2026-11-22', 'APROBADA_PONDERA', 'Trabajo verificado en terreno.', '2026-12-03 20:01:29.170470', 13, 8, 8, 5, 5, 3, 13, 'DISERCO', 5, '2026-11-15', '2026-11-17', '2026-11-20', '2026-11-22', NULL, 'Verificación inicial realizada en terreno con registro de respaldo.', 'Derivado formalmente a DISERCO para ejecución técnica.', 'Trabajo revisado en terreno con conformidad de solicitante.', 'Actividad aprobada y cerrada por control de verificación.', 'VECINO'),
(17, 'AC-0017', '2026-12-05 20:01:29.241081', '2026-11-21', 'Reparación de juegos infantiles en Plaza La Pradera', 'Cambio de cadenas de columpios y pintura de estructura metálica; trabajo terminado listo para revisión.', 'TERRENO', 'JJVV Villa La Pradera', '', '', 1, 'Operaciones Municipales', '2026-12-10', 'REALIZADO', 'Seguimiento activo coordinado con Operaciones Municipales.', NULL, 'PENDIENTE', '', NULL, 3, 3, 8, NULL, 5, 3, NULL, 'Operaciones Municipales', 4, '2026-11-22', '2026-11-24', '2026-11-27', NULL, 6, 'Verificación inicial realizada en terreno con registro de respaldo.', 'Derivado formalmente a Operaciones Municipales para ejecución técnica.', 'Trabajo revisado en terreno con conformidad de solicitante.', '', 'JUNTA'),
(18, 'AC-0018', '2026-12-05 20:01:29.315693', '2026-11-26', 'Reclamo por vehículo abandonado en pasaje Las Rosas', 'Derivado a Inspección Municipal para notificación y retiro con grúa; compromiso vencido por falta de stock de grúa.', 'EXTERNO', 'Mauricio Leiva Carvajal', '12.342.018-7', '+56 9 5551 1014', 1, 'Inspección Municipal', '2026-12-01', 'VENCIDO', 'Seguimiento activo coordinado con Inspección Municipal.', NULL, 'PENDIENTE', '', NULL, 12, 8, 3, NULL, 5, 3, 14, 'Inspección Municipal', 3, '2026-11-27', '2026-11-29', NULL, NULL, NULL, 'Verificación inicial realizada en terreno con registro de respaldo.', 'Derivado formalmente a Inspección Municipal para ejecución técnica.', '', '', 'VECINO'),
(19, 'AC-0019', '2026-12-05 20:01:29.364914', '2026-10-14', 'Reunión de coordinación con JJVV Monjitas Oriente', 'Planificación de operativo de bacheo y demarcación de cruce escolar en Av. Monjitas.', 'TERRENO', 'JJVV Avenida Monjitas Oriente', '', '', 1, 'Dirección de Tránsito', '2026-10-29', 'CERRADO', 'Seguimiento activo coordinado con Dirección de Tránsito.', '2026-10-22', 'APROBADA_PONDERA', 'Compromisos documentados y validados.', '2026-12-03 20:01:29.360722', 4, 3, 3, 5, 7, 4, NULL, 'Dirección de Tránsito', 5, '2026-10-15', '2026-10-17', '2026-10-20', '2026-10-22', 7, 'Verificación inicial realizada en terreno con registro de respaldo.', 'Derivado formalmente a Dirección de Tránsito para ejecución técnica.', 'Trabajo revisado en terreno con conformidad de solicitante.', 'Actividad aprobada y cerrada por control de verificación.', 'JUNTA'),
(20, 'AC-0020', '2026-12-05 20:01:29.466949', '2026-10-24', 'Visita domiciliaria por postulación a catre clínico', 'Evaluación en terreno de adulto mayor postrado en Población Juan XXIII.', 'TERRENO', 'Verónica Pinto Echeverría', '12.342.703-3', '+56 9 5551 1019', 0, 'DIDECO / Salud', NULL, 'NO_APLICA', '', NULL, 'APROBADA_PONDERA', 'Informe social completo y firmado.', '2026-12-03 20:01:29.463751', 14, 9, 9, 5, 7, 4, 19, 'DIDECO / Salud', 5, '2026-10-25', '2026-10-27', '2026-10-30', '2026-11-01', NULL, 'Verificación inicial realizada en terreno con registro de respaldo.', 'Derivado formalmente a DIDECO / Salud para ejecución técnica.', 'Trabajo revisado en terreno con conformidad de solicitante.', 'Actividad aprobada y cerrada por control de verificación.', 'VECINO'),
(21, 'AC-0021', '2026-12-05 20:01:29.532524', '2026-11-06', 'Entrega de materiales de mejora habitacional básica', 'Apoyo en techumbre preventiva para familia priorizada en calle México.', 'TERRENO', 'Raúl Zúñiga Barraza', '12.342.566-9', '+56 9 5551 1018', 1, 'DIDECO', '2026-11-18', 'CERRADO', 'Seguimiento activo coordinado con DIDECO.', '2026-11-14', 'APROBADA_PONDERA', 'Evidencia de instalación final conforme.', '2026-12-03 20:01:29.529403', 14, 9, 9, 5, 7, 4, 18, 'DIDECO', 5, '2026-11-07', '2026-11-09', '2026-11-12', '2026-11-14', NULL, 'Verificación inicial realizada en terreno con registro de respaldo.', 'Derivado formalmente a DIDECO para ejecución técnica.', 'Trabajo revisado en terreno con conformidad de solicitante.', 'Actividad aprobada y cerrada por control de verificación.', 'VECINO'),
(22, 'AC-0022', '2026-12-05 20:01:29.599717', '2026-11-15', 'Taller de prevención de estafas a adultos mayores', 'Jornada comunitaria en sede Juan XXIII con participación de 35 vecinos.', 'TERRENO', 'JJVV Población Juan XXIII', '', '', 0, 'Seguridad Pública', NULL, 'NO_APLICA', '', NULL, 'APROBADA_PONDERA', 'Actividad comunitaria aprobada.', '2026-12-03 20:01:29.596379', 15, 9, 9, 5, 7, 4, NULL, 'Seguridad Pública', 5, '2026-11-16', '2026-11-18', '2026-11-21', '2026-11-23', 8, 'Verificación inicial realizada en terreno con registro de respaldo.', 'Derivado formalmente a Seguridad Pública para ejecución técnica.', 'Trabajo revisado en terreno con conformidad de solicitante.', 'Actividad aprobada y cerrada por control de verificación.', 'JUNTA'),
(23, 'AC-0023', '2026-12-05 20:01:29.667617', '2026-11-23', 'Retiro de microbasural en quebrada cercana a Av. La Paz', 'Se ejecutó retiro con maquinaria municipal y se instaló letrero de prohibición de botar escombros.', 'TERRENO', 'Esteban Lagos Cárdenas', '12.342.840-4', '+56 9 5551 1020', 1, 'Dirección de Aseo', '2026-12-02', 'CERRADO', 'Seguimiento activo coordinado con Dirección de Aseo.', '2026-12-01', 'APROBADA_PONDERA', 'Comparativa Antes/Después clara y verificada.', '2026-12-03 20:01:29.664260', 3, 3, 3, 5, 7, 4, 20, 'Dirección de Aseo', 5, '2026-11-24', '2026-11-26', '2026-11-29', '2026-12-01', NULL, 'Verificación inicial realizada en terreno con registro de respaldo.', 'Derivado formalmente a Dirección de Aseo para ejecución técnica.', 'Trabajo revisado en terreno con conformidad de solicitante.', 'Actividad aprobada y cerrada por control de verificación.', 'VECINO'),
(24, 'AC-0024', '2026-12-05 20:01:29.741520', '2026-11-29', 'Solicitud duplicada de poda en pasaje Los Aromos', 'Registro cerrado sin ponderación por corresponder a una solicitud ya atendida en operativo previo.', 'EXTERNO', 'Marcela Toro Sepúlveda', '12.342.429-8', '+56 9 5551 1017', 0, 'Parques y Jardines', NULL, 'NO_APLICA', '', NULL, 'APROBADA_NO_PONDERA', 'Gestión realizada correctamente pero no pondera por corresponder a repaso.', '2026-12-03 20:01:29.737839', 13, 8, 8, 5, NULL, 4, 17, '', 2, '2026-11-30', NULL, NULL, NULL, NULL, 'Verificación inicial realizada en terreno con registro de respaldo.', '', '', '', 'VECINO'),
(25, 'AC-0025', '2026-12-05 20:01:29.784716', '2026-10-06', 'Atención a vecina por permiso de feria costumbrista', 'Orientación presencial sobre requisitos sanitarios y plazos de postulación temporada verano.', 'EXTERNO', 'Sofía Méndez Aguilera', '12.342.977-K', '+56 9 5551 1021', 0, 'Patentes Comerciales', NULL, 'NO_APLICA', '', NULL, 'APROBADA_PONDERA', 'Registro completo, suma a meta de atenciones.', '2026-12-03 20:01:29.781144', 5, 4, 4, 5, 9, 5, 21, 'Patentes Comerciales', 5, '2026-10-07', '2026-10-09', '2026-10-12', '2026-10-14', NULL, 'Verificación inicial realizada en terreno con registro de respaldo.', 'Derivado formalmente a Patentes Comerciales para ejecución técnica.', 'Trabajo revisado en terreno con conformidad de solicitante.', 'Actividad aprobada y cerrada por control de verificación.', 'VECINO'),
(26, 'AC-0026', '2026-12-05 20:01:29.866043', '2026-10-18', 'Atención telefónica por mantención de duchas en sector El Faro', 'Ingreso y seguimiento de reparación de llaves de paso en acceso peatonal del balneario.', 'EXTERNO', 'Andrés Reyes Figueroa', '12.343.114-6', '+56 9 5551 1022', 1, 'Operaciones Borde Costero', '2026-10-28', 'CERRADO', 'Seguimiento activo coordinado con Operaciones Borde Costero.', '2026-10-26', 'APROBADA_PONDERA', 'Reparación confirmada con respaldo fotográfico.', '2026-12-03 20:01:29.861093', 5, 4, 4, 5, 9, 5, 22, 'Operaciones Borde Costero', 5, '2026-10-19', '2026-10-21', '2026-10-24', '2026-10-26', NULL, 'Verificación inicial realizada en terreno con registro de respaldo.', 'Derivado formalmente a Operaciones Borde Costero para ejecución técnica.', 'Trabajo revisado en terreno con conformidad de solicitante.', 'Actividad aprobada y cerrada por control de verificación.', 'VECINO'),
(27, 'AC-0027', '2026-12-05 20:01:29.934472', '2026-11-02', 'Reposición de señalética de evacuación tsunami en Av. Pacífico', 'Instalación de 4 letreros reflectantes de vía de evacuación junto a equipo de Emergencias.', 'TERRENO', 'JJVV Residentes Av. Pacífico', '', '', 1, 'Gestión de Riesgos', '2026-11-16', 'CERRADO', 'Seguimiento activo coordinado con Gestión de Riesgos.', '2026-11-10', 'APROBADA_PONDERA', 'Evidencias antes y después impecables.', '2026-12-03 20:01:29.931007', 6, 4, 4, 5, 9, 5, NULL, 'Gestión de Riesgos', 5, '2026-11-03', '2026-11-05', '2026-11-08', '2026-11-10', 10, 'Verificación inicial realizada en terreno con registro de respaldo.', 'Derivado formalmente a Gestión de Riesgos para ejecución técnica.', 'Trabajo revisado en terreno con conformidad de solicitante.', 'Actividad aprobada y cerrada por control de verificación.', 'JUNTA'),
(28, 'AC-0028', '2026-12-05 20:01:29.988563', '2026-11-11', 'Nivelación de pasarela inclusiva en acceso playa', 'Mantención de rampla de madera para personas con movilidad reducida frente a sector Cuatro Esquinas.', 'TERRENO', 'JJVV Borde Costero El Faro', '', '', 1, 'Dirección de Obras', '2026-11-25', 'CERRADO', 'Seguimiento activo coordinado con Dirección de Obras.', '2026-11-19', 'APROBADA_PONDERA', 'Cumple estándar de accesibilidad.', '2026-12-03 20:01:29.985832', 16, 10, 10, 5, 9, 5, NULL, 'Dirección de Obras', 5, '2026-11-12', '2026-11-14', '2026-11-17', '2026-11-19', 9, 'Verificación inicial realizada en terreno con registro de respaldo.', 'Derivado formalmente a Dirección de Obras para ejecución técnica.', 'Trabajo revisado en terreno con conformidad de solicitante.', 'Actividad aprobada y cerrada por control de verificación.', 'JUNTA'),
(29, 'AC-0029', '2026-12-05 20:01:30.041496', '2026-11-27', 'Reparación de luminarias ornamentales en Paseo El Faro', 'Verificación en terreno del problema, derivación a Alumbrado Público y reposición completada. Lista para aprobación en demo.', 'TERRENO', 'Gabriel Herrera Donoso', '12.343.388-2', '+56 9 5551 1024', 1, 'Alumbrado Público', '2026-12-12', 'REALIZADO', 'Seguimiento activo coordinado con Alumbrado Público.', NULL, 'PENDIENTE', '', NULL, 6, 4, 4, NULL, 9, 5, 24, 'Alumbrado Público', 4, '2026-11-28', '2026-11-30', '2026-12-03', NULL, NULL, 'Verificación inicial realizada en terreno con registro de respaldo.', 'Derivado formalmente a Alumbrado Público para ejecución técnica.', 'Trabajo revisado en terreno con conformidad de solicitante.', '', 'VECINO'),
(30, 'AC-0030', '2026-12-05 20:01:30.087415', '2026-11-20', 'Tramitación de oficio por estacionamientos reservados borde costero', 'Derivado a Dirección de Tránsito para informe de factibilidad; compromiso requiere actualización urgente.', 'INTERNO', 'JJVV Residentes Av. Pacífico', '', '', 1, 'Dirección de Tránsito', '2026-11-30', 'VENCIDO', 'Seguimiento activo coordinado con Dirección de Tránsito.', NULL, 'PENDIENTE', '', NULL, 7, 4, 4, NULL, 9, 5, NULL, 'Dirección de Tránsito', 3, '2026-11-21', '2026-11-23', NULL, NULL, 10, 'Verificación inicial realizada en terreno con registro de respaldo.', 'Derivado formalmente a Dirección de Tránsito para ejecución técnica.', '', '', 'JUNTA'),
(31, 'AC-0031', '2026-12-05 20:01:30.112811', '2026-10-15', 'Atención presencial por poda de árbol peligroso en Huanhualí', 'Recepción de solicitud de vecina y coordinación de cuadrilla de Parques y Jardines.', 'EXTERNO', 'Patricia Oyarzún Flores', '12.343.799-3', '+56 9 5551 1027', 1, 'Parques y Jardines', '2026-10-29', 'CERRADO', 'Seguimiento activo coordinado con Parques y Jardines.', '2026-10-23', 'APROBADA_PONDERA', 'Aprobada y pondera.', '2026-12-03 20:01:30.110071', 5, 4, 4, 5, 11, 6, 27, 'Parques y Jardines', 5, '2026-10-16', '2026-10-18', '2026-10-21', '2026-10-23', NULL, 'Verificación inicial realizada en terreno con registro de respaldo.', 'Derivado formalmente a Parques y Jardines para ejecución técnica.', 'Trabajo revisado en terreno con conformidad de solicitante.', 'Actividad aprobada y cerrada por control de verificación.', 'VECINO'),
(32, 'AC-0032', '2026-12-05 20:01:30.161147', '2026-11-08', 'Atención telefónica por luminaria intermitente en Cuatro Esquinas', 'Ingreso y cierre exitoso tras cambio de fotocelda por equipo eléctrico municipal.', 'EXTERNO', 'Carlos Miranda Astudillo', '12.343.662-8', '+56 9 5551 1026', 1, 'Alumbrado Público', '2026-11-19', 'CERRADO', 'Seguimiento activo coordinado con Alumbrado Público.', '2026-11-16', 'APROBADA_PONDERA', 'Sobrecumplimiento válido (demuestra tope 120% en meta 4/3).', '2026-12-03 20:01:30.158434', 5, 4, 4, 5, 11, 6, 26, 'Alumbrado Público', 5, '2026-11-09', '2026-11-11', '2026-11-14', '2026-11-16', NULL, 'Verificación inicial realizada en terreno con registro de respaldo.', 'Derivado formalmente a Alumbrado Público para ejecución técnica.', 'Trabajo revisado en terreno con conformidad de solicitante.', 'Actividad aprobada y cerrada por control de verificación.', 'VECINO'),
(33, 'AC-0033', '2026-12-05 20:01:30.208721', '2026-11-17', 'Demarcación de paso peatonal en Larraín Alcalde', 'Pintura termoplástica en cruce escolar solicitada por vecinos del sector.', 'TERRENO', 'Víctor Palma Quezada', '12.344.210-5', '+56 9 5551 1030', 1, 'Dirección de Tránsito', '2026-11-28', 'CERRADO', 'Seguimiento activo coordinado con Dirección de Tránsito.', '2026-11-25', 'APROBADA_PONDERA', 'Verificación conforme.', '2026-12-03 20:01:30.206469', 6, 4, 4, 5, 11, 6, 30, 'Dirección de Tránsito', 5, '2026-11-18', '2026-11-20', '2026-11-23', '2026-11-25', NULL, 'Verificación inicial realizada en terreno con registro de respaldo.', 'Derivado formalmente a Dirección de Tránsito para ejecución técnica.', 'Trabajo revisado en terreno con conformidad de solicitante.', 'Actividad aprobada y cerrada por control de verificación.', 'VECINO'),
(34, 'AC-0034', '2026-12-05 20:01:30.256206', '2026-10-27', 'Asesoría de personalidad jurídica a JJVV Jardines de La Pampa', 'Revisión de estatutos y preparación de renovación de directiva ante Secretaría Municipal.', 'EXTERNO', 'JJVV Jardines de La Pampa', '', '', 0, 'Secretaría Municipal', NULL, 'NO_APLICA', '', NULL, 'APROBADA_PONDERA', 'Respaldo de acta válido.', '2026-12-03 20:01:30.253444', 18, 11, 11, 5, 11, 6, NULL, 'Secretaría Municipal', 5, '2026-10-28', '2026-10-30', '2026-11-02', '2026-11-04', 12, 'Verificación inicial realizada en terreno con registro de respaldo.', 'Derivado formalmente a Secretaría Municipal para ejecución técnica.', 'Trabajo revisado en terreno con conformidad de solicitante.', 'Actividad aprobada y cerrada por control de verificación.', 'JUNTA'),
(35, 'AC-0035', '2026-12-05 20:01:30.309960', '2026-11-19', 'Coordinación de plaza activa en JJVV Cuatro Esquinas Sur', 'Gestión de equipamiento deportivo y difusión vecinal; actividad completada.', 'TERRENO', 'JJVV Cuatro Esquinas Sur', '', '', 0, 'Deportes', NULL, 'NO_APLICA', '', NULL, 'APROBADA_PONDERA', 'Evidencia fotográfica aprobada.', '2026-12-03 20:01:30.306999', 18, 11, 11, 5, 11, 6, NULL, 'Deportes', 5, '2026-11-20', '2026-11-22', '2026-11-25', '2026-11-27', 11, 'Verificación inicial realizada en terreno con registro de respaldo.', 'Derivado formalmente a Deportes para ejecución técnica.', 'Trabajo revisado en terreno con conformidad de solicitante.', 'Actividad aprobada y cerrada por control de verificación.', 'JUNTA'),
(36, 'AC-0036', '2026-12-05 20:01:30.350545', '2026-12-02', 'Mesa de seguridad vecinal sector Los Perales', 'Reunión programada con Carabineros y vecinos para instalación de cámaras comunitarias.', 'TERRENO', 'Lorena Cáceres Rivera', '12.344.073-0', '+56 9 5551 1029', 1, 'Seguridad Ciudadana', '2026-12-16', 'PENDIENTE', 'Seguimiento activo coordinado con Seguridad Ciudadana.', NULL, 'PENDIENTE', '', NULL, 17, 10, 10, NULL, NULL, 6, 29, '', 2, '2026-12-03', NULL, NULL, NULL, NULL, 'Verificación inicial realizada en terreno con registro de respaldo.', '', '', '', 'VECINO'),
(37, 'AC-0037', '2026-12-05 20:01:30.371457', '2026-10-10', 'Bacheo de calzada en Av. Colo Colo altura 2100', 'Sellado de eventos críticos en vía estructurante con cuadrilla de Vialidad.', 'TERRENO', 'JJVV Población 17 de Septiembre', '', '', 1, 'Dirección de Obras', '2026-10-26', 'CERRADO', 'Seguimiento activo coordinado con Dirección de Obras.', '2026-10-18', 'APROBADA_PONDERA', 'Aprobada y pondera.', '2026-12-03 20:01:30.369497', 20, 12, 12, 5, 13, 7, NULL, 'Dirección de Obras', 5, '2026-10-11', '2026-10-13', '2026-10-16', '2026-10-18', 13, 'Verificación inicial realizada en terreno con registro de respaldo.', 'Derivado formalmente a Dirección de Obras para ejecución técnica.', 'Trabajo revisado en terreno con conformidad de solicitante.', 'Actividad aprobada y cerrada por control de verificación.', 'JUNTA'),
(38, 'AC-0038', '2026-12-05 20:01:30.420253', '2026-11-05', 'Reposición de basureros antivandálicos en calle 18 de Septiembre', 'Instalación de 8 contenedores metálicos en paraderos de locomoción colectiva.', 'TERRENO', 'Fernando Acuña Vergara', '12.344.484-1', '+56 9 5551 1032', 1, 'Aseo y Ornato', '2026-11-18', 'CERRADO', 'Seguimiento activo coordinado con Aseo y Ornato.', '2026-11-13', 'APROBADA_PONDERA', 'Respaldo de instalación validado.', '2026-12-03 20:01:30.417571', 20, 12, 12, 5, 13, 7, 32, 'Aseo y Ornato', 5, '2026-11-06', '2026-11-08', '2026-11-11', '2026-11-13', NULL, 'Verificación inicial realizada en terreno con registro de respaldo.', 'Derivado formalmente a Aseo y Ornato para ejecución técnica.', 'Trabajo revisado en terreno con conformidad de solicitante.', 'Actividad aprobada y cerrada por control de verificación.', 'VECINO'),
(39, 'AC-0039', '2026-12-05 20:01:30.465516', '2026-10-29', 'Visita domiciliaria a familia damnificada por incendio menor', 'Levantamiento de ficha FIBE y gestión urgente de ayuda social municipal.', 'TERRENO', 'Isabel Guerra Morales', '12.344.621-6', '+56 9 5551 1033', 1, 'Emergencias / DIDECO', '2026-11-04', 'CERRADO', 'Seguimiento activo coordinado con Emergencias / DIDECO.', '2026-11-06', 'APROBADA_PONDERA', 'Informe social y entrega validados.', '2026-12-03 20:01:30.463493', 22, 13, 13, 5, 13, 7, 33, 'Emergencias / DIDECO', 5, '2026-10-30', '2026-11-01', '2026-11-04', '2026-11-06', NULL, 'Verificación inicial realizada en terreno con registro de respaldo.', 'Derivado formalmente a Emergencias / DIDECO para ejecución técnica.', 'Trabajo revisado en terreno con conformidad de solicitante.', 'Actividad aprobada y cerrada por control de verificación.', 'VECINO'),
(40, 'AC-0040', '2026-12-05 20:01:30.507577', '2026-11-16', 'Gestión de oficio por cierre perimetral de sitio eriazo', 'Notificación al propietario e inspección conjunta con Dirección de Obras.', 'INTERNO', 'JJVV Villa Coll Oriente', '', '', 1, 'Inspección Municipal', '2026-12-11', 'REALIZADO', 'Seguimiento activo coordinado con Inspección Municipal.', NULL, 'PENDIENTE', '', NULL, 21, 12, 12, NULL, 13, 7, NULL, 'Inspección Municipal', 4, '2026-11-17', '2026-11-19', '2026-11-22', NULL, 14, 'Verificación inicial realizada en terreno con registro de respaldo.', 'Derivado formalmente a Inspección Municipal para ejecución técnica.', 'Trabajo revisado en terreno con conformidad de solicitante.', '', 'JUNTA'),
(41, 'AC-0041', '2026-12-05 20:01:30.549831', '2026-11-25', 'Atención presencial sin respaldo adjunto de beneficiario', 'Ingreso rechazado por falta de firma en ficha de atención ciudadana; debe reingresarse corregido.', 'EXTERNO', 'Sergio Carrasco Ibáñez', '12.344.758-1', '+56 9 5551 1034', 0, 'DIDECO', NULL, 'NO_APLICA', '', NULL, 'RECHAZADA', 'Falta comprobante firmado por el solicitante según protocolo SGR.', '2026-12-03 20:01:30.547330', 23, 13, 13, 5, NULL, 7, 34, '', 2, '2026-11-26', NULL, NULL, NULL, NULL, 'Verificación inicial realizada en terreno con registro de respaldo.', '', '', '', 'VECINO'),
(42, 'AC-0042', '2026-12-05 20:01:30.574816', '2026-11-22', 'Reparación de señalética Pare derribada en Pedro Pablo Muñoz', 'Derivado a Dirección de Tránsito; plazo vencido en espera de reposición de poste.', 'EXTERNO', 'Sergio Carrasco Ibáñez', '12.344.758-1', '+56 9 5551 1034', 1, 'Dirección de Tránsito', '2026-12-01', 'VENCIDO', 'Seguimiento activo coordinado con Dirección de Tránsito.', NULL, 'PENDIENTE', '', NULL, 20, 12, 12, NULL, 13, 7, 34, 'Dirección de Tránsito', 3, '2026-11-23', '2026-11-25', NULL, NULL, NULL, 'Verificación inicial realizada en terreno con registro de respaldo.', 'Derivado formalmente a Dirección de Tránsito para ejecución técnica.', '', '', 'VECINO'),
(43, 'AC-0043', '2026-12-05 20:01:30.599757', '2026-10-16', 'Mejoramiento de paradero en Av. Panorámica', 'Reparación de techumbre, banca metálica y pintura preventiva en paradero de locomoción.', 'TERRENO', 'JJVV Altos de La Florida', '', '', 1, 'Operaciones Municipales', '2026-10-31', 'CERRADO', 'Seguimiento activo coordinado con Operaciones Municipales.', '2026-10-24', 'APROBADA_PONDERA', 'Trabajo terminado conforme.', '2026-12-03 20:01:30.597382', 20, 12, 12, 5, 15, 8, NULL, 'Operaciones Municipales', 5, '2026-10-17', '2026-10-19', '2026-10-22', '2026-10-24', 15, 'Verificación inicial realizada en terreno con registro de respaldo.', 'Derivado formalmente a Operaciones Municipales para ejecución técnica.', 'Trabajo revisado en terreno con conformidad de solicitante.', 'Actividad aprobada y cerrada por control de verificación.', 'JUNTA'),
(44, 'AC-0044', '2026-12-05 20:01:30.644625', '2026-11-07', 'Seguimiento social de pensión garantizada y ayudas técnicas', 'Orientación domiciliaria a vecina de calle Las Lilas y derivación a Oficina del Adulto Mayor.', 'TERRENO', 'Beatriz Ortiz Henríquez', '12.345.169-4', '+56 9 5551 1037', 0, 'Oficina Adulto Mayor', NULL, 'NO_APLICA', '', NULL, 'APROBADA_PONDERA', 'Verificado correctamente.', '2026-12-03 20:01:30.642051', 22, 13, 13, 5, 15, 8, 37, 'Oficina Adulto Mayor', 5, '2026-11-08', '2026-11-10', '2026-11-13', '2026-11-15', NULL, 'Verificación inicial realizada en terreno con registro de respaldo.', 'Derivado formalmente a Oficina Adulto Mayor para ejecución técnica.', 'Trabajo revisado en terreno con conformidad de solicitante.', 'Actividad aprobada y cerrada por control de verificación.', 'VECINO'),
(45, 'AC-0045', '2026-12-05 20:01:30.691671', '2026-11-13', 'Respuesta a oficio por tránsito de camiones en calle Araucaria', 'Coordinación con Tránsito para restricción horaria y señalización de tonelaje máximo.', 'INTERNO', 'JJVV Valle del Elqui Oriente', '', '', 1, 'Dirección de Tránsito', '2026-11-27', 'CERRADO', 'Seguimiento activo coordinado con Dirección de Tránsito.', '2026-11-21', 'APROBADA_PONDERA', 'Oficio despachado y cerrado.', '2026-12-03 20:01:30.689203', 21, 12, 12, 5, 15, 8, NULL, 'Dirección de Tránsito', 5, '2026-11-14', '2026-11-16', '2026-11-19', '2026-11-21', 16, 'Verificación inicial realizada en terreno con registro de respaldo.', 'Derivado formalmente a Dirección de Tránsito para ejecución técnica.', 'Trabajo revisado en terreno con conformidad de solicitante.', 'Actividad aprobada y cerrada por control de verificación.', 'JUNTA'),
(46, 'AC-0046', '2026-12-05 20:01:30.753750', '2026-11-26', 'Atención telefónica por operativo veterinario en Valle del Elqui', 'Inscripción de 18 vecinos del sector para jornada de esterilización municipal.', 'EXTERNO', 'Eduardo Romero Bustamante', '12.345.306-9', '+56 9 5551 1038', 0, 'Centro Veterinario Municipal', NULL, 'NO_APLICA', '', NULL, 'PENDIENTE', '', NULL, 23, 13, 13, NULL, 15, 8, 38, 'Centro Veterinario Municipal', 4, '2026-11-27', '2026-11-29', '2026-12-02', NULL, NULL, 'Verificación inicial realizada en terreno con registro de respaldo.', 'Derivado formalmente a Centro Veterinario Municipal para ejecución técnica.', 'Trabajo revisado en terreno con conformidad de solicitante.', '', 'VECINO'),
(47, 'AC-0047', '2026-12-05 20:01:30.810146', '2026-12-02', 'Revisión de riego tecnificado en área verde Av. Arauco Oriente', 'Detección de fuga en matriz de riego de plaza comunitaria; derivado a Parques y Jardines.', 'TERRENO', 'Óscar Yáñez Cabrera', '12.345.580-0', '+56 9 5551 1040', 1, 'Parques y Jardines', '2026-12-14', 'EN_PROCESO', 'Seguimiento activo coordinado con Parques y Jardines.', NULL, 'PENDIENTE', '', NULL, 20, 12, 12, NULL, 15, 8, 40, 'Parques y Jardines', 3, '2026-12-03', '2026-12-05', NULL, NULL, NULL, 'Verificación inicial realizada en terreno con registro de respaldo.', 'Derivado formalmente a Parques y Jardines para ejecución técnica.', '', '', 'VECINO'),
(48, 'AC-0048', '2026-12-05 20:01:30.843426', '2026-10-20', 'Registro anulado por error de digitación de territorio', 'Anulada por ingreso duplicado en otra delegación; no afecta indicadores.', 'INTERNO', 'Karina Medina Sandoval', '12.345.443-K', '+56 9 5551 1039', 0, 'DIDECO', NULL, 'NO_APLICA', '', NULL, 'ANULADA', 'Anulada por solicitud del funcionario ante duplicidad.', '2026-12-03 20:01:30.840626', 23, 13, 13, 5, NULL, 8, 39, '', 1, NULL, NULL, NULL, NULL, NULL, '', '', '', '', 'VECINO');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sgr_asignacionmeta`
--

DROP TABLE IF EXISTS `sgr_asignacionmeta`;
CREATE TABLE IF NOT EXISTS `sgr_asignacionmeta` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `cantidad_objetivo` int UNSIGNED NOT NULL,
  `ponderacion` decimal(5,2) NOT NULL,
  `fecha_asignacion` datetime(6) NOT NULL,
  `observacion` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `activa` tinyint(1) NOT NULL,
  `funcionario_id` bigint NOT NULL,
  `meta_id` bigint NOT NULL,
  `trimestre_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `sgr_asignacionmeta_funcionario_id_meta_id_t_856827ad_uniq` (`funcionario_id`,`meta_id`,`trimestre_id`),
  KEY `sgr_asignacionmeta_meta_id_c1c54843_fk_sgr_meta_id` (`meta_id`),
  KEY `sgr_asignacionmeta_trimestre_id_d90b48c6_fk_sgr_trimestre_id` (`trimestre_id`)
) ;

--
-- Volcado de datos para la tabla `sgr_asignacionmeta`
--

INSERT INTO `sgr_asignacionmeta` (`id`, `cantidad_objetivo`, `ponderacion`, `fecha_asignacion`, `observacion`, `activa`, `funcionario_id`, `meta_id`, `trimestre_id`) VALUES
(1, 5, 50.00, '2026-12-05 20:01:27.625439', 'Coordinación de atenciones escaladas a nivel comunal.', 1, 2, 1, 2),
(2, 4, 30.00, '2026-12-05 20:01:27.634714', 'Control global de cartas y oficios críticos.', 1, 2, 5, 2),
(3, 4, 45.00, '2026-12-05 20:01:27.646126', 'Supervisión de operativos en Las Compañías.', 1, 3, 2, 2),
(4, 4, 35.00, '2026-12-05 20:01:27.656216', 'Coordinación con directivas de JJVV de la delegación.', 1, 3, 4, 2),
(5, 3, 40.00, '2026-12-05 20:01:27.665797', 'Atenciones ciudadanas de Av. del Mar y La Pampa.', 1, 4, 1, 2),
(6, 3, 40.00, '2026-12-05 20:01:27.674911', 'Resolución de requerimientos en terreno y espacios públicos.', 1, 4, 2, 2),
(7, 3, 20.00, '2026-12-05 20:01:27.684348', 'Seguimiento de solicitudes y oficios de la delegación.', 1, 4, 5, 2),
(8, 3, 60.00, '2026-12-05 20:01:27.694769', 'Casos sociales prioritarios en Centro.', 1, 6, 3, 2),
(9, 4, 40.00, '2026-12-05 20:01:27.705082', 'Atención presencial en oficina central.', 1, 6, 1, 2),
(10, 6, 50.00, '2026-12-05 20:01:27.715612', 'Mantención del Casco Histórico y Sector Universitario.', 1, 7, 2, 2),
(11, 5, 30.00, '2026-12-05 20:01:27.725288', 'Mesas de trabajo con comercio y vecinos del Centro.', 1, 7, 4, 2),
(12, 4, 50.00, '2026-12-05 20:01:27.734763', 'Atención de público en delegación Las Compañías.', 1, 8, 1, 2),
(13, 4, 50.00, '2026-12-05 20:01:27.745098', 'Apoyo en levantamiento de problemas en terreno.', 1, 8, 2, 2),
(14, 3, 60.00, '2026-12-05 20:01:27.755259', 'Seguimiento social territorial en Compañía Alta.', 1, 9, 3, 2),
(15, 3, 40.00, '2026-12-05 20:01:27.765113', 'Trabajo con clubes de adulto mayor y JJVV.', 1, 9, 4, 2),
(16, 4, 55.00, '2026-12-05 20:01:27.774502', 'Operativos borde costero Avenida del Mar.', 1, 10, 2, 2),
(17, 4, 35.00, '2026-12-05 20:01:27.783634', 'Coordinación vecinal sector La Pampa.', 1, 10, 4, 2),
(18, 4, 60.00, '2026-12-05 20:01:27.791983', 'Fortalecimiento de organizaciones comunitarias.', 1, 11, 4, 2),
(19, 4, 40.00, '2026-12-05 20:01:27.799690', 'Orientación a dirigentes vecinales.', 1, 11, 1, 2),
(20, 4, 50.00, '2026-12-05 20:01:27.808418', 'Supervisión de obras menores en La Antena y La Florida.', 1, 12, 2, 2),
(21, 4, 30.00, '2026-12-05 20:01:27.816790', 'Gestión de oficios y cartas de la delegación.', 1, 12, 5, 2),
(22, 5, 60.00, '2026-12-05 20:01:27.825239', 'Visitas domiciliarias e informes en La Florida.', 1, 13, 3, 2),
(23, 5, 40.00, '2026-12-05 20:01:27.833368', 'Atención ciudadana en delegación La Antena.', 1, 13, 1, 2);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sgr_bitacoraauditoria`
--

DROP TABLE IF EXISTS `sgr_bitacoraauditoria`;
CREATE TABLE IF NOT EXISTS `sgr_bitacoraauditoria` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `modulo` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `accion` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `detalle` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha_hora` datetime(6) NOT NULL,
  `usuario_id` bigint DEFAULT NULL,
  `ip_origen` char(39) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nivel` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_agent` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sgr_bitacoraauditoria_usuario_id_9ef3991c_fk_sgr_funcionario_id` (`usuario_id`)
) ENGINE=InnoDB AUTO_INCREMENT=42 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `sgr_bitacoraauditoria`
--

INSERT INTO `sgr_bitacoraauditoria` (`id`, `modulo`, `accion`, `detalle`, `fecha_hora`, `usuario_id`, `ip_origen`, `nivel`, `user_agent`) VALUES
(1, 'Seguridad', 'Inicio de Sesión Exitoso', 'Acceso institucional validado correctamente.', '2026-12-05 20:01:30.985977', 2, '190.161.42.10', 'INFO', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/131.0.0.0 Safari/537.36'),
(2, 'Asignación de Metas', 'Asignación Trimestral', 'Asignación de metas T4-2026 en Delegación Las Compañías.', '2026-12-05 20:01:30.987582', 3, '190.161.42.14', 'INFO', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/131.0.0.0 Safari/537.36'),
(3, 'Actividades', 'Registro de Actividad', 'Creación de actividad con respaldo fotográfico sellado en SHA-256.', '2026-12-05 20:01:30.988499', 4, '190.161.42.21', 'INFO', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/131.0.0.0 Safari/537.36'),
(4, 'Verificación', 'Aprobación de Actividad', 'Validación de evidencias e integridad SHA-256 completada sin anomalías.', '2026-12-05 20:01:30.989512', 5, '190.161.42.33', 'INFO', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/131.0.0.0 Safari/537.36'),
(5, 'Protección de Datos', 'Bloqueo Temporal ARCOPB', 'Se aplicó bloqueo temporal de datos a solicitud del titular (Ley 21.719).', '2026-12-05 20:01:30.990523', 2, '190.161.42.10', 'INFO', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/131.0.0.0 Safari/537.36'),
(6, 'Tubo de Cartas', 'Carga de Oficio PDF', 'Documento PDF validado por magic bytes y sellado con hash SHA-256.', '2026-12-05 20:01:30.991427', 3, '190.161.42.14', 'INFO', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/131.0.0.0 Safari/537.36'),
(7, 'Gestiones Sociales', 'Actualización de Etapa', 'Registro de visita domiciliaria en módulo DIDECO.', '2026-12-05 20:01:30.992687', 4, '190.161.42.21', 'INFO', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/131.0.0.0 Safari/537.36'),
(8, 'Verificación', 'Solicitud de Antecedentes', 'Se solicitaron antecedentes complementarios antes de ponderar actividad.', '2026-12-05 20:01:30.993721', 5, '190.161.42.33', 'INFO', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/131.0.0.0 Safari/537.36'),
(9, 'Seguridad', 'Intento Fallido de Login', 'Credenciales incorrectas registradas para usuario inexistente \'externo_test\'.', '2026-12-05 20:01:30.994923', NULL, '181.43.112.88', 'ADVERTENCIA', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/131.0.0.0 Safari/537.36'),
(10, 'Seguridad', 'Intento Fallido de Login', 'Segundo intento fallido consecutivo desde misma IP externa.', '2026-12-05 20:01:30.995908', NULL, '181.43.112.88', 'ADVERTENCIA', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/131.0.0.0 Safari/537.36'),
(11, 'Seguridad', 'Acceso Denegado (IDOR)', 'Intento bloqueado de consultar registro fuera de la delegación asignada.', '2026-12-05 20:01:30.996903', 4, '190.161.42.21', 'ALERTA', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/131.0.0.0 Safari/537.36'),
(12, 'Seguridad', 'Verificación de Integridad SHA-256', 'Comprobación periódica de documentos en producción: 100% íntegros.', '2026-12-05 20:01:30.997967', 2, '190.161.42.10', 'INFO', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/131.0.0.0 Safari/537.36'),
(13, 'Seguridad', 'Inicio de Sesión', 'Ingreso exitoso al SGR (usuario: admin_sgr)', '2026-12-05 20:02:42.787841', 1, '127.0.0.1', 'INFO', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36'),
(14, 'Evidencias', 'Consulta de Archivo Privado', 'Acceso autorizado a evidencia EV-AC-0047-01 (Actividad AC-0047).', '2026-12-05 20:27:38.863595', 1, '127.0.0.1', 'INFO', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36'),
(15, 'Evidencias', 'Consulta de Archivo Privado', 'Acceso autorizado a evidencia EV-AC-0047-01 (Actividad AC-0047).', '2026-12-05 20:28:02.412221', 1, '127.0.0.1', 'INFO', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36'),
(16, 'Integridad Documental', 'Verificación SHA-256 (INTEGRO)', 'Evidencia EV-AC-0004-01 verificada. Resultado: INTEGRO. Hash actual: d1dcc934678764f7...', '2026-12-05 20:28:18.156506', 1, '127.0.0.1', 'INFO', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36'),
(17, 'Tubo de Cartas', 'Consulta de PDF Privado', 'Acceso autorizado al PDF de la carta CA-0014 (Oficio OF-2026-402).', '2026-12-05 20:28:59.315169', 1, '127.0.0.1', 'INFO', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36'),
(18, 'Seguridad', 'Cierre de Sesión', 'Cierre manual de sesión (usuario: admin_sgr).', '2026-12-05 20:44:10.357331', 1, '127.0.0.1', 'INFO', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36'),
(19, 'Seguridad', 'Inicio de Sesión', 'Ingreso exitoso al SGR (usuario: delegado)', '2026-12-05 20:44:31.037361', 3, '127.0.0.1', 'INFO', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36'),
(20, 'Integridad Documental', 'Verificación SHA-256 (INTEGRO)', 'Evidencia EV-AC-0024-01 verificada. Resultado: INTEGRO. Hash actual: eeeb72452d89053d...', '2026-12-05 20:44:53.151136', 3, '127.0.0.1', 'INFO', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36'),
(21, 'Seguridad', 'Cierre de Sesión', 'Cierre manual de sesión (usuario: delegado).', '2026-12-05 20:45:23.510189', 3, '127.0.0.1', 'INFO', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36'),
(22, 'Seguridad', 'Inicio de Sesión', 'Ingreso exitoso al SGR (usuario: funcionario)', '2026-12-05 20:48:38.861745', 4, '127.0.0.1', 'INFO', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36'),
(23, 'Seguridad', 'Cierre de Sesión', 'Cierre manual de sesión (usuario: funcionario).', '2026-12-05 20:53:27.655629', 4, '127.0.0.1', 'INFO', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36'),
(24, 'Seguridad', 'Inicio de Sesión', 'Ingreso exitoso al SGR (usuario: supervisor)', '2026-12-05 20:53:36.740248', 5, '127.0.0.1', 'INFO', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36'),
(25, 'Reportes y Bitácora', 'Exportación CSV (incidentes_anci)', 'Descarga de reporte \'incidentes_anci\' (alcance: La Antena y La Florida).', '2026-12-05 20:54:10.970247', 5, '127.0.0.1', 'INFO', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36'),
(26, 'Seguridad', 'Cierre de Sesión', 'Cierre manual de sesión (usuario: supervisor).', '2026-12-05 20:56:52.340058', 5, '127.0.0.1', 'INFO', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36'),
(27, 'Seguridad', 'Inicio de Sesión', 'Ingreso exitoso al SGR (usuario: funcionario)', '2026-12-05 20:57:06.817406', 4, '127.0.0.1', 'INFO', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36'),
(28, 'Tubo de Cartas', 'Consulta de PDF Privado', 'Acceso autorizado al PDF de la carta CA-0010 (Oficio OF-2026-302).', '2026-12-05 20:57:43.039963', 4, '127.0.0.1', 'INFO', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36'),
(29, 'Integridad Documental', 'Verificación SHA-256 (INTEGRO)', 'Carta CA-0010 verificada. Resultado: INTEGRO. Hash actual: e330ca2ec086999e...', '2026-12-05 20:57:53.841512', 4, '127.0.0.1', 'INFO', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36'),
(30, 'Seguridad', 'Cierre de Sesión', 'Cierre manual de sesión (usuario: funcionario).', '2026-12-05 20:59:02.935554', 4, '127.0.0.1', 'INFO', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36'),
(31, 'Seguridad', 'Inicio de Sesión', 'Ingreso exitoso al SGR (usuario: admin)', '2026-12-05 20:59:09.869926', 2, '127.0.0.1', 'INFO', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36'),
(32, 'Seguridad', 'Cierre de Sesión', 'Cierre manual de sesión (usuario: admin).', '2026-12-05 21:06:29.422351', 2, '127.0.0.1', 'INFO', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36'),
(33, 'Seguridad', 'Inicio de Sesión', 'Ingreso exitoso al SGR (usuario: funcionario)', '2026-12-05 21:06:46.562681', 4, '127.0.0.1', 'INFO', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36'),
(34, 'Seguridad', 'Cierre de Sesión', 'Cierre manual de sesión (usuario: funcionario).', '2026-12-05 21:07:07.274157', 4, '127.0.0.1', 'INFO', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36'),
(35, 'Seguridad', 'Inicio de Sesión', 'Ingreso exitoso al SGR (usuario: supervisor)', '2026-12-05 21:07:16.745454', 5, '127.0.0.1', 'INFO', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36'),
(36, 'Seguridad', 'Cierre de Sesión', 'Cierre manual de sesión (usuario: supervisor).', '2026-12-05 21:14:36.345794', 5, '127.0.0.1', 'INFO', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36'),
(37, 'Seguridad', 'Inicio de Sesión', 'Ingreso exitoso al SGR (usuario: admin_sgr)', '2026-12-05 21:14:45.674181', 1, '127.0.0.1', 'INFO', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36'),
(38, 'Seguridad', 'Cierre de Sesión', 'Cierre manual de sesión (usuario: admin_sgr).', '2026-12-05 21:23:28.174454', 1, '127.0.0.1', 'INFO', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36'),
(39, 'Seguridad', 'Inicio de Sesión', 'Ingreso exitoso al SGR (usuario: funcionario)', '2026-12-05 21:23:40.163671', 4, '127.0.0.1', 'INFO', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36'),
(40, 'Seguridad', 'Cierre de Sesión', 'Cierre manual de sesión (usuario: funcionario).', '2026-12-05 21:24:00.945761', 4, '127.0.0.1', 'INFO', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36'),
(41, 'Seguridad', 'Inicio de Sesión', 'Ingreso exitoso al SGR (usuario: funcionario)', '2026-12-05 21:24:08.253916', 4, '127.0.0.1', 'INFO', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sgr_cargo`
--

DROP TABLE IF EXISTS `sgr_cargo`;
CREATE TABLE IF NOT EXISTS `sgr_cargo` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `codigo` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `activo` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo` (`codigo`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `sgr_cargo`
--

INSERT INTO `sgr_cargo` (`id`, `codigo`, `nombre`, `descripcion`, `activo`) VALUES
(1, 'CAR-001', 'Administrador Municipal SGR', 'Coordinación general del sistema, parámetros y seguridad.', 1),
(2, 'CAR-002', 'Delegado Municipal', 'Representante territorial de la alcaldía y jefatura de delegación.', 1),
(3, 'CAR-003', 'Gestor Social', 'Atención de casos sociales, visitas domiciliarias e informes DIDECO.', 1),
(4, 'CAR-004', 'Apoyo Administrativo', 'Registro de atenciones, ingreso de cartas y soporte operativo.', 1),
(5, 'CAR-005', 'Encargado de Organizaciones Comunitarias', 'Vinculación con Juntas de Vecinos y dirigentes sociales.', 1),
(6, 'CAR-006', 'Profesional de Gestión y Planificación', 'Seguimiento de matriz SGR, metas e indicadores trimestrales.', 1),
(7, 'CAR-007', 'Verificador de Control de Gestión', 'Revisión independiente de evidencias y aprobación de metas.', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sgr_delegacion`
--

DROP TABLE IF EXISTS `sgr_delegacion`;
CREATE TABLE IF NOT EXISTS `sgr_delegacion` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `codigo` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `direccion` varchar(250) COLLATE utf8mb4_unicode_ci NOT NULL,
  `activa` tinyint(1) NOT NULL,
  `fecha_creacion` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo` (`codigo`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `sgr_delegacion`
--

INSERT INTO `sgr_delegacion` (`id`, `codigo`, `nombre`, `direccion`, `activa`, `fecha_creacion`) VALUES
(1, 'DEL-001', 'Centro', 'Arturo Prat 451, Centro, La Serena', 1, '2026-12-05 20:01:10.543381'),
(2, 'DEL-002', 'Las Compañías', 'Av. Esmeralda 2450, Las Compañías, La Serena', 1, '2026-12-05 20:01:10.553893'),
(3, 'DEL-003', 'Avenida del Mar y La Pampa', 'Av. Cuatro Esquinas 1490, La Pampa, La Serena', 1, '2026-12-05 20:01:10.559973'),
(4, 'DEL-004', 'La Antena y La Florida', 'Av. Colo Colo 1820, La Antena, La Serena', 1, '2026-12-05 20:01:10.565111');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sgr_evidencia`
--

DROP TABLE IF EXISTS `sgr_evidencia`;
CREATE TABLE IF NOT EXISTS `sgr_evidencia` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `codigo` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `archivo` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo_archivo` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha_carga` datetime(6) NOT NULL,
  `observacion` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `actividad_id` bigint NOT NULL,
  `autor_id` bigint NOT NULL,
  `etapa` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `hash_sha256` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo` (`codigo`),
  KEY `sgr_evidencia_actividad_id_567d1af1_fk_sgr_actividad_id` (`actividad_id`),
  KEY `sgr_evidencia_autor_id_ca9f0657_fk_sgr_funcionario_id` (`autor_id`)
) ENGINE=InnoDB AUTO_INCREMENT=84 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `sgr_evidencia`
--

INSERT INTO `sgr_evidencia` (`id`, `codigo`, `archivo`, `tipo_archivo`, `fecha_carga`, `observacion`, `actividad_id`, `autor_id`, `etapa`, `hash_sha256`) VALUES
(1, 'EV-AC-0001-01', 'evidencias/2026/12/ev_5aac57109fea40ce8e931f21db6c22a4.png', 'Fotografía PNG', '2026-12-05 20:01:28.200621', 'Respaldo fotográfico inicial levantado en terreno.', 1, 6, 'PROBLEMA', 'd585333dba7fc44d7db7bffbc7ec743348e561438861f578c585220881eb7b2e'),
(2, 'EV-AC-0001-02', 'evidencias/2026/12/ev_288e5ad5734f4502b97c6f80268c5421.png', 'Fotografía PNG', '2026-12-05 20:01:28.231213', 'Respaldo fotográfico de término y conformidad vecinal.', 1, 6, 'TERMINADO', 'b9ea9ec194902ce8a3d20a3512222854e71f8f531410c36d038716c1633da460'),
(3, 'EV-AC-0002-01', 'evidencias/2026/12/ev_70c11342a3164f34882ac4807d68331a.png', 'Fotografía PNG', '2026-12-05 20:01:28.266932', 'Respaldo fotográfico inicial levantado en terreno.', 2, 6, 'PROBLEMA', '95b8655ec3414f041dcd236951d6b280bcf35d355b914231ee337132824ed23d'),
(4, 'EV-AC-0002-02', 'evidencias/2026/12/ev_5336af0e0b444c33a04d04bf52af73fb.png', 'Fotografía PNG', '2026-12-05 20:01:28.297858', 'Respaldo fotográfico de término y conformidad vecinal.', 2, 6, 'TERMINADO', '1ae7bc2b665bd58ddc2186ce1d23986c894079f026305747d135778ecc48980f'),
(5, 'EV-AC-0003-01', 'evidencias/2026/12/ev_fba7e59dfabb4367ad1039d2fb4954ff.png', 'Fotografía PNG', '2026-12-05 20:01:28.331253', 'Respaldo fotográfico inicial levantado en terreno.', 3, 6, 'PROBLEMA', '8477d7e45189c25193c46beb73fdad92e1e1e2b539e992f6b544f989f52d82cf'),
(6, 'EV-AC-0003-02', 'evidencias/2026/12/ev_82f3708508b04d31b9a74aed4a88869b.png', 'Fotografía PNG', '2026-12-05 20:01:28.362973', 'Respaldo fotográfico de término y conformidad vecinal.', 3, 6, 'TERMINADO', 'e432ce00eb17d9e94f014bc1fcdf5d1a7177cecf2b842ee7a69d3514ecf90fdc'),
(7, 'EV-AC-0004-01', 'evidencias/2026/12/ev_18b8990d80c742dbb2a82b366dd8d97f.png', 'Fotografía PNG', '2026-12-05 20:01:28.502837', 'Respaldo fotográfico inicial levantado en terreno.', 4, 7, 'PROBLEMA', 'd1dcc934678764f77a6d8395f21b9c7032f28f3e95f8dc19b18dd8f57974bd61'),
(8, 'EV-AC-0004-02', 'evidencias/2026/12/ev_3a1d25aeeb2041818523499ab024c339.png', 'Fotografía PNG', '2026-12-05 20:01:28.536556', 'Respaldo fotográfico de término y conformidad vecinal.', 4, 7, 'TERMINADO', '16706a018c62b7590fd347cb12b3cd15bce5f80fd06c554e376545335e6fbc79'),
(9, 'EV-AC-0005-01', 'evidencias/2026/12/ev_9a5a81bad1aa4000a60f72d68fa6a308.png', 'Fotografía PNG', '2026-12-05 20:01:28.575429', 'Respaldo fotográfico inicial levantado en terreno.', 5, 2, 'PROBLEMA', '1a80370a044a2e6784fabb67c00dcb38e80073a633d0b7b917928c7d011e1af6'),
(10, 'EV-AC-0006-01', 'evidencias/2026/12/ev_99b9fb2af3b5452c904140f797410e5c.png', 'Fotografía PNG', '2026-12-05 20:01:28.613521', 'Respaldo fotográfico inicial levantado en terreno.', 6, 7, 'PROBLEMA', '1ab6d43c35a44c2c215d8dd4851d52b780e65ba901ae5f23de0e9ce2d3b92710'),
(11, 'EV-AC-0006-02', 'evidencias/2026/12/ev_660ce2ae29bb4c58b6d2ae26d5d9f882.png', 'Fotografía PNG', '2026-12-05 20:01:28.646979', 'Respaldo fotográfico de término y conformidad vecinal.', 6, 7, 'TERMINADO', 'a860babb77e66ae5e9cd837fec30c8fc337f917a41033049d766a94b7338d984'),
(12, 'EV-AC-0007-01', 'evidencias/2026/12/ev_1fbf24f0678247a2ad616129fea56d80.png', 'Fotografía PNG', '2026-12-05 20:01:28.684262', 'Respaldo fotográfico inicial levantado en terreno.', 7, 6, 'PROBLEMA', 'e06c93e5d7fcb6d261c916ba88f8eeea627f082d018ca6769892d947e5e7341e'),
(13, 'EV-AC-0007-02', 'evidencias/2026/12/ev_ea78555443ed4defb66744ed40cf0216.png', 'Fotografía PNG', '2026-12-05 20:01:28.717131', 'Respaldo fotográfico de término y conformidad vecinal.', 7, 6, 'TERMINADO', '3971ce1da1c1690e3947fdb3f0b594e60ab2f87777e191af13f4261fc7e5af1b'),
(14, 'EV-AC-0008-01', 'evidencias/2026/12/ev_da1061e9debb4c0a951884483447ea46.png', 'Fotografía PNG', '2026-12-05 20:01:28.753868', 'Respaldo fotográfico inicial levantado en terreno.', 8, 6, 'PROBLEMA', '7b0d96fffe4b5b1c62b7079d92442d7da3759fcd014402aca313aaa41355bc40'),
(15, 'EV-AC-0008-02', 'evidencias/2026/12/ev_9e3a0ba80d124ff889cc11b69bb94faf.png', 'Fotografía PNG', '2026-12-05 20:01:28.786911', 'Respaldo fotográfico de término y conformidad vecinal.', 8, 6, 'TERMINADO', 'ed14c04c54a729c4a2a9a3b11465fa10a843673eef660105597050a540e9f4eb'),
(16, 'EV-AC-0009-01', 'evidencias/2026/12/ev_51a3bdb8efc94407931258a29ce763a1.png', 'Fotografía PNG', '2026-12-05 20:01:28.825223', 'Respaldo fotográfico inicial levantado en terreno.', 9, 6, 'PROBLEMA', 'cc0e16c99f63fe8b32bc119a29a00449ed95aee7069d48dde6813b31fb5712d2'),
(17, 'EV-AC-0009-02', 'evidencias/2026/12/ev_54e91d72d779491486fb573241ba4771.png', 'Fotografía PNG', '2026-12-05 20:01:28.858774', 'Respaldo fotográfico de término y conformidad vecinal.', 9, 6, 'TERMINADO', 'ff6fa78309546561cf304b551afaae72437279ff78a5c1548d2a890502f2c80e'),
(18, 'EV-AC-0010-01', 'evidencias/2026/12/ev_ad76b8357d5b455fba885355bdf0eb3a.png', 'Fotografía PNG', '2026-12-05 20:01:28.895583', 'Respaldo fotográfico inicial levantado en terreno.', 10, 7, 'PROBLEMA', 'feafccf843aacd900dc09d22fc823177f342b0d80dfecba6cf52e523bcae9802'),
(19, 'EV-AC-0011-01', 'evidencias/2026/12/ev_6c8cb5788b4d4229b0eb6531052bb675.png', 'Fotografía PNG', '2026-12-05 20:01:28.930930', 'Respaldo fotográfico inicial levantado en terreno.', 11, 2, 'PROBLEMA', 'bdd445fae4dd0db6c3f3b59e94dbb2af63ea2347390ad36381ba4849eb770286'),
(20, 'EV-AC-0011-02', 'evidencias/2026/12/ev_050e6008e301437e9ec3c693d52a2f7d.png', 'Fotografía PNG', '2026-12-05 20:01:28.961270', 'Respaldo fotográfico de término y conformidad vecinal.', 11, 2, 'TERMINADO', '2f8622d92b1ae88e58b269ba63e8b17e42833046f83d772e5b7fd3e4c36f2827'),
(21, 'EV-AC-0013-01', 'evidencias/2026/12/ev_cee10839f86b40199f988528c4d4b52e.png', 'Fotografía PNG', '2026-12-05 20:01:29.001552', 'Respaldo fotográfico inicial levantado en terreno.', 13, 3, 'PROBLEMA', 'a1b8f891d4b91f360cedce06dcde3dc80c3d4eff500aaeafc04cee7a73df4c21'),
(22, 'EV-AC-0013-02', 'evidencias/2026/12/ev_192089f91f2b4e3787f2bc479a3ec6c5.png', 'Fotografía PNG', '2026-12-05 20:01:29.034809', 'Respaldo fotográfico de término y conformidad vecinal.', 13, 3, 'TERMINADO', '708ccbb635ca50bdbb154748a093a5996a813a37b7586959c8edcda3c139d080'),
(23, 'EV-AC-0014-01', 'evidencias/2026/12/ev_0c6dda7fc1834c16a626769f54ae6766.png', 'Fotografía PNG', '2026-12-05 20:01:29.070081', 'Respaldo fotográfico inicial levantado en terreno.', 14, 3, 'PROBLEMA', 'ebf882e2e26e047c7aa9bb472ad25aac7ad0d36a1b2e4eb078080b2196734c57'),
(24, 'EV-AC-0014-02', 'evidencias/2026/12/ev_be5709a278904b1ca62139c832e62986.png', 'Fotografía PNG', '2026-12-05 20:01:29.099909', 'Respaldo fotográfico de término y conformidad vecinal.', 14, 3, 'TERMINADO', 'ce8a2f5a688bea6f91e22f1944de1c9b01f5dc05450f3de82fc0663fd001fe8a'),
(25, 'EV-AC-0015-01', 'evidencias/2026/12/ev_aa4e5b4558644967a0fe33aada20ee00.png', 'Fotografía PNG', '2026-12-05 20:01:29.137187', 'Respaldo fotográfico inicial levantado en terreno.', 15, 8, 'PROBLEMA', '5f40c54396fa6619fb95d0fd1968dbbba5f915244d562b5f53a1e12bb57de82d'),
(26, 'EV-AC-0015-02', 'evidencias/2026/12/ev_627440c4597648159191cd75e611a18a.png', 'Fotografía PNG', '2026-12-05 20:01:29.168664', 'Respaldo fotográfico de término y conformidad vecinal.', 15, 8, 'TERMINADO', '7eab48f9c497ab713b05993836b33fc6f3dc38d7bccbf27d5321b25b0b898756'),
(27, 'EV-AC-0016-01', 'evidencias/2026/12/ev_201c4ca67cda46bebe2e1d1929fd6c8e.png', 'Fotografía PNG', '2026-12-05 20:01:29.204080', 'Respaldo fotográfico inicial levantado en terreno.', 16, 8, 'PROBLEMA', 'e4cee9498e396c1449511a094f9c6407a01bcd3e33d3567d6454d6af5e7ae874'),
(28, 'EV-AC-0016-02', 'evidencias/2026/12/ev_5200aeddda9f4deb968e4a100126784c.png', 'Fotografía PNG', '2026-12-05 20:01:29.235771', 'Respaldo fotográfico de término y conformidad vecinal.', 16, 8, 'TERMINADO', '34900941068dd220506dcb5f8f6f6e7b1979371cbfa067ab4bbe38147acb88c2'),
(29, 'EV-AC-0017-01', 'evidencias/2026/12/ev_25be675f3749441b8e38515bf4c2b266.png', 'Fotografía PNG', '2026-12-05 20:01:29.274516', 'Respaldo fotográfico inicial levantado en terreno.', 17, 3, 'PROBLEMA', '4d109177cb86dff0c1a9d39e03f3c68f44e0b21b5586344b62bf88298bb70732'),
(30, 'EV-AC-0017-02', 'evidencias/2026/12/ev_17566c27d9c942e9b06fd7e4b1f67ba9.png', 'Fotografía PNG', '2026-12-05 20:01:29.310134', 'Respaldo fotográfico de término y conformidad vecinal.', 17, 3, 'TERMINADO', 'fed55106cdd58da5e859dc2cd46ed44985c7d55c5300128c297743d1bcec2c26'),
(31, 'EV-AC-0018-01', 'evidencias/2026/12/ev_c5d080c729324490973ea519b7196383.png', 'Fotografía PNG', '2026-12-05 20:01:29.348784', 'Respaldo fotográfico inicial levantado en terreno.', 18, 8, 'PROBLEMA', '0324ba9ad860f16bb87a3647ca8a41361dd338dd36fb917e1c35b52ca19450af'),
(32, 'EV-AC-0019-01', 'evidencias/2026/12/ev_a43b9c5637a54cbd93c7232c82b21ed5.png', 'Fotografía PNG', '2026-12-05 20:01:29.429354', 'Respaldo fotográfico inicial levantado en terreno.', 19, 3, 'PROBLEMA', '74e9cc18009b91502ec0f031653ad8dc67a1947161702e620fa8cf5a661f2f1e'),
(33, 'EV-AC-0019-02', 'evidencias/2026/12/ev_5e7b8640a2694295aa015c284f81ff70.png', 'Fotografía PNG', '2026-12-05 20:01:29.461777', 'Respaldo fotográfico de término y conformidad vecinal.', 19, 3, 'TERMINADO', '6f9e85d0dc3f5afcaffaa734e976ae15d27131d26c0acb1abc10849cfb3ea24c'),
(34, 'EV-AC-0020-01', 'evidencias/2026/12/ev_df22d16ad42b492e98518aeaacde9019.png', 'Fotografía PNG', '2026-12-05 20:01:29.498519', 'Respaldo fotográfico inicial levantado en terreno.', 20, 9, 'PROBLEMA', '6040c8e88e33743a415de72c9ff0b029ade4b886b9eb3ebe8efcd8098528c612'),
(35, 'EV-AC-0020-02', 'evidencias/2026/12/ev_67eef0746ba344c1a6e61deed4f5d433.png', 'Fotografía PNG', '2026-12-05 20:01:29.527824', 'Respaldo fotográfico de término y conformidad vecinal.', 20, 9, 'TERMINADO', 'c56dfc952e91a37b0dd3f63fcb4fc26f8ffb1c469dbc0ea82bb5d516fd734431'),
(36, 'EV-AC-0021-01', 'evidencias/2026/12/ev_27271d124caa4c3f8d29352e20adfa2e.png', 'Fotografía PNG', '2026-12-05 20:01:29.562637', 'Respaldo fotográfico inicial levantado en terreno.', 21, 9, 'PROBLEMA', 'd9f833bf158cf351266b8fa3ea72864514076053320bf55f460c21e29d03c068'),
(37, 'EV-AC-0021-02', 'evidencias/2026/12/ev_f76e6b894bc84dd5a49f43599c0b389b.png', 'Fotografía PNG', '2026-12-05 20:01:29.594580', 'Respaldo fotográfico de término y conformidad vecinal.', 21, 9, 'TERMINADO', '0f2a61663373e67ec56ffcf3cdccc060250f40add9f2d972ce6ab93ac052befb'),
(38, 'EV-AC-0022-01', 'evidencias/2026/12/ev_a32977587535447b98948400c58fe7ac.png', 'Fotografía PNG', '2026-12-05 20:01:29.630896', 'Respaldo fotográfico inicial levantado en terreno.', 22, 9, 'PROBLEMA', '14827b87af18f79b4c7f496714f86aea9609cbe11352990a2200ba35cd37da0f'),
(39, 'EV-AC-0022-02', 'evidencias/2026/12/ev_94e6dbaaf2784acbbd413b25373fcb0f.png', 'Fotografía PNG', '2026-12-05 20:01:29.662514', 'Respaldo fotográfico de término y conformidad vecinal.', 22, 9, 'TERMINADO', 'b211bccc5488169a19e1d46342f867e5ff87eafc1ea9adbe318439686e7aa450'),
(40, 'EV-AC-0023-01', 'evidencias/2026/12/ev_37a2a18d59fd4de982e1fbc48232a6ea.png', 'Fotografía PNG', '2026-12-05 20:01:29.703214', 'Respaldo fotográfico inicial levantado en terreno.', 23, 3, 'PROBLEMA', '97ee1dc1aabcfcb29dcca550ecbd122a2050546fd33f08d2321b2987c4e56441'),
(41, 'EV-AC-0023-02', 'evidencias/2026/12/ev_3cefadb98fa348c59869f70bde403501.png', 'Fotografía PNG', '2026-12-05 20:01:29.736137', 'Respaldo fotográfico de término y conformidad vecinal.', 23, 3, 'TERMINADO', 'c8bdabd148d20e794db9e580ef24bdf1b92450b0d0ab1b13a9c90b3f245e902d'),
(42, 'EV-AC-0024-01', 'evidencias/2026/12/ev_16276b456cec464696648da60703ee87.png', 'Fotografía PNG', '2026-12-05 20:01:29.779321', 'Respaldo fotográfico inicial levantado en terreno.', 24, 8, 'PROBLEMA', 'eeeb72452d89053db655292742d50f84f3b75cceb9e34e6f65eae58688bc48f7'),
(43, 'EV-AC-0025-01', 'evidencias/2026/12/ev_efd17704bc5c4deda717f5a4190623b0.png', 'Fotografía PNG', '2026-12-05 20:01:29.814883', 'Respaldo fotográfico inicial levantado en terreno.', 25, 4, 'PROBLEMA', '25b71c7e333071505a3143e292f3784882266a3f1aafaaea0ea4bd65c050c1f9'),
(44, 'EV-AC-0025-02', 'evidencias/2026/12/ev_3c6067340f594d0fbf14f27fb27e3133.png', 'Fotografía PNG', '2026-12-05 20:01:29.857639', 'Respaldo fotográfico de término y conformidad vecinal.', 25, 4, 'TERMINADO', 'df35311d23e8d5e4b96f2f39b5c0864c1381dbb7ad675a276bd67534554ff225'),
(45, 'EV-AC-0026-01', 'evidencias/2026/12/ev_1f9206dcff884a838156fa83bf5cfcd6.png', 'Fotografía PNG', '2026-12-05 20:01:29.899741', 'Respaldo fotográfico inicial levantado en terreno.', 26, 4, 'PROBLEMA', 'c3f21aa27d74e959c07069923ac9f3e2b4a279074c540f88baae7a1bccc10df0'),
(46, 'EV-AC-0026-02', 'evidencias/2026/12/ev_910d985f68714638ac0b1ef5d4497930.png', 'Fotografía PNG', '2026-12-05 20:01:29.929311', 'Respaldo fotográfico de término y conformidad vecinal.', 26, 4, 'TERMINADO', 'd070675477a1a085660019ca012c52406252250dcae9d9cf296016040510d0b7'),
(47, 'EV-AC-0027-01', 'evidencias/2026/12/ev_f1099a41c04a4e059b01bfea5df152ca.png', 'Fotografía PNG', '2026-12-05 20:01:29.961165', 'Respaldo fotográfico inicial levantado en terreno.', 27, 4, 'PROBLEMA', '6243b274b57712b5c75d3561d953ff38df169ad2a4c828509f25c5f981207e24'),
(48, 'EV-AC-0027-02', 'evidencias/2026/12/ev_b027840936354c418c71924820c4e68e.png', 'Fotografía PNG', '2026-12-05 20:01:29.984606', 'Respaldo fotográfico de término y conformidad vecinal.', 27, 4, 'TERMINADO', 'c426c87ee4e0c8a13d821383a538968149dadc89643394d64be637565d75727f'),
(49, 'EV-AC-0028-01', 'evidencias/2026/12/ev_1a3320c0adf84d00acf8b5eba4eee9ce.png', 'Fotografía PNG', '2026-12-05 20:01:30.011864', 'Respaldo fotográfico inicial levantado en terreno.', 28, 10, 'PROBLEMA', 'f6067cc59478858a032bcfb0f2a6bc8026319617a0ecd7d26622c7a9b869719d'),
(50, 'EV-AC-0028-02', 'evidencias/2026/12/ev_6b5dde17ce3a4aebbe55361460190b17.png', 'Fotografía PNG', '2026-12-05 20:01:30.037411', 'Respaldo fotográfico de término y conformidad vecinal.', 28, 10, 'TERMINADO', '24bee146a4f392f27c570c66219ea174ea13e98113b9cbc3691c7825be0d3fdd'),
(51, 'EV-AC-0029-01', 'evidencias/2026/12/ev_c7f1086c8e264a2d9470160528cea428.png', 'Fotografía PNG', '2026-12-05 20:01:30.063724', 'Respaldo fotográfico inicial levantado en terreno.', 29, 4, 'PROBLEMA', 'a8d554dbfac32ec23fc6587d38f984c722e9acff7959b6cd6ff26a097f7aaf51'),
(52, 'EV-AC-0029-02', 'evidencias/2026/12/ev_79c00d24c534400fa8b9a28544fd55ff.png', 'Fotografía PNG', '2026-12-05 20:01:30.083688', 'Respaldo fotográfico de término y conformidad vecinal.', 29, 4, 'TERMINADO', '648f337be82f189330d164f996ca275c116d715cfc211e957142ffdf9f56eccf'),
(53, 'EV-AC-0030-01', 'evidencias/2026/12/ev_d3147d34a24e451ba4859d91ce214807.png', 'Fotografía PNG', '2026-12-05 20:01:30.108726', 'Respaldo fotográfico inicial levantado en terreno.', 30, 4, 'PROBLEMA', '8b254021b053f013ea73b6c6037dcab48f6ab32a1caea903a32f14876238e3b5'),
(54, 'EV-AC-0031-01', 'evidencias/2026/12/ev_a7d526439d9a4514b45e26f55f210163.png', 'Fotografía PNG', '2026-12-05 20:01:30.134727', 'Respaldo fotográfico inicial levantado en terreno.', 31, 4, 'PROBLEMA', '407fd07f6c85292c35289384d239043457b2ea494415063b414ce01baa243158'),
(55, 'EV-AC-0031-02', 'evidencias/2026/12/ev_6b9ebe6513014c13b25c18eb5eb87827.png', 'Fotografía PNG', '2026-12-05 20:01:30.157025', 'Respaldo fotográfico de término y conformidad vecinal.', 31, 4, 'TERMINADO', '84b741c58044ac1fecdf1d61ced92a3b9040dbc46c937fe712c29edf3e6f0264'),
(56, 'EV-AC-0032-01', 'evidencias/2026/12/ev_b2312a33cb2445efad6acb7b4dfef35c.png', 'Fotografía PNG', '2026-12-05 20:01:30.182803', 'Respaldo fotográfico inicial levantado en terreno.', 32, 4, 'PROBLEMA', 'defc9e2b7f9d0d67bfc62ab1fc3dfa27cd62f7e41f9954e5440ba653cb859e3b'),
(57, 'EV-AC-0032-02', 'evidencias/2026/12/ev_431417875aa0457e9bcc228af2039338.png', 'Fotografía PNG', '2026-12-05 20:01:30.204646', 'Respaldo fotográfico de término y conformidad vecinal.', 32, 4, 'TERMINADO', '272dfd1290975b7d0568ea524af4c305813e81223e08ac6be8c356aacb4fd326'),
(58, 'EV-AC-0033-01', 'evidencias/2026/12/ev_3c220f3889aa4f54a7386cc5144ebfde.png', 'Fotografía PNG', '2026-12-05 20:01:30.229292', 'Respaldo fotográfico inicial levantado en terreno.', 33, 4, 'PROBLEMA', '6d11b197c058db59a59023bad1e3924ffcd95655f72eb7f88c6dd00139b9f370'),
(59, 'EV-AC-0033-02', 'evidencias/2026/12/ev_e755de4b35ed4c609377ae21a04c83f0.png', 'Fotografía PNG', '2026-12-05 20:01:30.252175', 'Respaldo fotográfico de término y conformidad vecinal.', 33, 4, 'TERMINADO', 'd35514304e202afabf2f438a6790e3ed26acc665e91add635732869019e70059'),
(60, 'EV-AC-0034-01', 'evidencias/2026/12/ev_f1f947d54f314ab69a97692a19232470.png', 'Fotografía PNG', '2026-12-05 20:01:30.280498', 'Respaldo fotográfico inicial levantado en terreno.', 34, 11, 'PROBLEMA', '39f672de58fab81e44cee487547d654f68ad87fa65d68c97bdff2b2af9c81c3d'),
(61, 'EV-AC-0034-02', 'evidencias/2026/12/ev_d872aaee80e143f7865ff20c801d1b42.png', 'Fotografía PNG', '2026-12-05 20:01:30.305885', 'Respaldo fotográfico de término y conformidad vecinal.', 34, 11, 'TERMINADO', '2dd170733d9ad5691351d916f45ff6127f9aaffceff1e31a452a999e89ba08bd'),
(62, 'EV-AC-0035-01', 'evidencias/2026/12/ev_73a7aec991d04d1cb794fee59ae04eac.png', 'Fotografía PNG', '2026-12-05 20:01:30.329204', 'Respaldo fotográfico inicial levantado en terreno.', 35, 11, 'PROBLEMA', 'e5e7e537c6d8c646f202c552fc59ba244257e94452db2861de5a43487445d2d8'),
(63, 'EV-AC-0035-02', 'evidencias/2026/12/ev_9793f260497e4621bd89ecf8a359eb1c.png', 'Fotografía PNG', '2026-12-05 20:01:30.346528', 'Respaldo fotográfico de término y conformidad vecinal.', 35, 11, 'TERMINADO', '3a3647c78b4c5775d521392632f8fe75b194ec575aae84bb8500e34e1d5ac467'),
(64, 'EV-AC-0036-01', 'evidencias/2026/12/ev_42a9aaa282344f6fb359f030358a2d51.png', 'Fotografía PNG', '2026-12-05 20:01:30.368457', 'Respaldo fotográfico inicial levantado en terreno.', 36, 10, 'PROBLEMA', '085ccf76283f44f08df980e3df31a4c90807b34642fe783c3287c0ed4a7fb213'),
(65, 'EV-AC-0037-01', 'evidencias/2026/12/ev_fc23dc94cb0f4b83b10103f45518a766.png', 'Fotografía PNG', '2026-12-05 20:01:30.391323', 'Respaldo fotográfico inicial levantado en terreno.', 37, 12, 'PROBLEMA', '8f5e58ce09dad53a1eaeb5b5c4e45b39db65216cede70e52fb08d7a4629a06c1'),
(66, 'EV-AC-0037-02', 'evidencias/2026/12/ev_09bcf0d21ddb4b588209402b1f5b7065.png', 'Fotografía PNG', '2026-12-05 20:01:30.416028', 'Respaldo fotográfico de término y conformidad vecinal.', 37, 12, 'TERMINADO', '6a8cc36982778c758dd6e4201ba8056df223ad272571f686f81656e7465ee0b7'),
(67, 'EV-AC-0038-01', 'evidencias/2026/12/ev_d41be85db87f4e6da316d9a98869df06.png', 'Fotografía PNG', '2026-12-05 20:01:30.442437', 'Respaldo fotográfico inicial levantado en terreno.', 38, 12, 'PROBLEMA', 'fc1905d9b8808b1dafb70affb2b5e35e1931a4ec89d8f5edf64d24a10100036c'),
(68, 'EV-AC-0038-02', 'evidencias/2026/12/ev_28d33beb584c4ff3afcfa6cbf4df3e8d.png', 'Fotografía PNG', '2026-12-05 20:01:30.462454', 'Respaldo fotográfico de término y conformidad vecinal.', 38, 12, 'TERMINADO', '7f352839722e6a3008e1288e8b8b46438e0acaa289850ab3a50933886910d9e8'),
(69, 'EV-AC-0039-01', 'evidencias/2026/12/ev_731d4e2643e646bebd8e638a6b569c66.png', 'Fotografía PNG', '2026-12-05 20:01:30.482542', 'Respaldo fotográfico inicial levantado en terreno.', 39, 13, 'PROBLEMA', '1e2c86d26797b0f6a08e05ba62ba3edffd4fdbc5a21600afb9b0b53cff7256fd'),
(70, 'EV-AC-0039-02', 'evidencias/2026/12/ev_4ca48ae3e54f4df6a68a9ae4884b392e.png', 'Fotografía PNG', '2026-12-05 20:01:30.503706', 'Respaldo fotográfico de término y conformidad vecinal.', 39, 13, 'TERMINADO', 'dcc63e194846b9555302b61fbdc53ee29419739e2e94befbb9de137b13819be4'),
(71, 'EV-AC-0040-01', 'evidencias/2026/12/ev_f7f9475ff52c4424af9cbeaf42625caa.png', 'Fotografía PNG', '2026-12-05 20:01:30.525208', 'Respaldo fotográfico inicial levantado en terreno.', 40, 12, 'PROBLEMA', '63b6b6a1e0df917af2289f416355cc9b7490bea508ec6c1673cc069bf2925e8f'),
(72, 'EV-AC-0040-02', 'evidencias/2026/12/ev_51c4d1c925d840208cd5225973b7ec00.png', 'Fotografía PNG', '2026-12-05 20:01:30.546080', 'Respaldo fotográfico de término y conformidad vecinal.', 40, 12, 'TERMINADO', 'c7933adf559039ee36da4b3f16454994c94bb33460ea03f5bd73fb0bd351dc56'),
(73, 'EV-AC-0041-01', 'evidencias/2026/12/ev_684e465176ad4ce49dae1fd68c2ac76c.png', 'Fotografía PNG', '2026-12-05 20:01:30.570975', 'Respaldo fotográfico inicial levantado en terreno.', 41, 13, 'PROBLEMA', '3f2101737230465dc8cd94d316906580e2d7c87ac3893e66d7a733cde1a77e97'),
(74, 'EV-AC-0042-01', 'evidencias/2026/12/ev_229482a6c6304f208df6d7cdf97263b9.png', 'Fotografía PNG', '2026-12-05 20:01:30.596161', 'Respaldo fotográfico inicial levantado en terreno.', 42, 12, 'PROBLEMA', '56048b560a8b616d147b3283625844fa08246ee2abbced829dd9d38404cd989d'),
(75, 'EV-AC-0043-01', 'evidencias/2026/12/ev_4d501c29be5f48029313d393a84e19e3.png', 'Fotografía PNG', '2026-12-05 20:01:30.619884', 'Respaldo fotográfico inicial levantado en terreno.', 43, 12, 'PROBLEMA', '81102c7b0b365de06f64bb22ae20026572252a40c3fed1687fc100059a6ba458'),
(76, 'EV-AC-0043-02', 'evidencias/2026/12/ev_5ea682188b484da7aae566b5c0655c7a.png', 'Fotografía PNG', '2026-12-05 20:01:30.640926', 'Respaldo fotográfico de término y conformidad vecinal.', 43, 12, 'TERMINADO', 'e45dc0d168e842f4ff49ffa6032d004161139899ef86c7461b7bc3a1d50c4a77'),
(77, 'EV-AC-0044-01', 'evidencias/2026/12/ev_d479c7c075eb4a94a8ff267d576560c6.png', 'Fotografía PNG', '2026-12-05 20:01:30.666137', 'Respaldo fotográfico inicial levantado en terreno.', 44, 13, 'PROBLEMA', '677dc92a6dbcc4938d15b9c4a7f67b3d5f54a6755707df972ac5890ac8c8d707'),
(78, 'EV-AC-0044-02', 'evidencias/2026/12/ev_eb754eb0cd8a49ea8b65e8df5c62f889.png', 'Fotografía PNG', '2026-12-05 20:01:30.688010', 'Respaldo fotográfico de término y conformidad vecinal.', 44, 13, 'TERMINADO', '4248e3295ab7d7bb5d61940232186e50a018811724bd58b76d9dc6fb495e333f'),
(79, 'EV-AC-0045-01', 'evidencias/2026/12/ev_18df37a1624e4de088ce4c2a8b947850.png', 'Fotografía PNG', '2026-12-05 20:01:30.720768', 'Respaldo fotográfico inicial levantado en terreno.', 45, 12, 'PROBLEMA', '713d951a5c04889f92eaf343c5aa21e46e523b2a19f17b04e164fe7b0741a273'),
(80, 'EV-AC-0045-02', 'evidencias/2026/12/ev_d6a07e323bab490092492a4cc903accf.png', 'Fotografía PNG', '2026-12-05 20:01:30.748718', 'Respaldo fotográfico de término y conformidad vecinal.', 45, 12, 'TERMINADO', '2497a64840eeb62f0925ef726fdce87e702d32604b3ac4b912f893e6afeea673'),
(81, 'EV-AC-0046-01', 'evidencias/2026/12/ev_2653eacf83e54302984558a92c343c8d.png', 'Fotografía PNG', '2026-12-05 20:01:30.780989', 'Respaldo fotográfico inicial levantado en terreno.', 46, 13, 'PROBLEMA', '34cf204fe082d505106c377d88571c0568f82b1b094e4a68e2e892e0d20bc76b'),
(82, 'EV-AC-0046-02', 'evidencias/2026/12/ev_7ca82d0e7a9e44d49817bacf6a2c2ba0.png', 'Fotografía PNG', '2026-12-05 20:01:30.805644', 'Respaldo fotográfico de término y conformidad vecinal.', 46, 13, 'TERMINADO', '68795f000079bc6bafef6b1a333ff5219352fc923d63e64f94e5d78ff0712cc0'),
(83, 'EV-AC-0047-01', 'evidencias/2026/12/ev_fb82c66227cf406ca53ea4a9afdeb07b.png', 'Fotografía PNG', '2026-12-05 20:01:30.839099', 'Respaldo fotográfico inicial levantado en terreno.', 47, 12, 'PROBLEMA', 'b5df0c12c82d0620bfbdcb8b0d1a592f1e7146468e893449e1234dced9c22713');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sgr_funcionario`
--

DROP TABLE IF EXISTS `sgr_funcionario`;
CREATE TABLE IF NOT EXISTS `sgr_funcionario` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `rut` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombres` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `apellidos` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `correo` varchar(254) COLLATE utf8mb4_unicode_ci NOT NULL,
  `telefono` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `estado` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `debe_cambiar_clave` tinyint(1) NOT NULL,
  `intentos_fallidos` int UNSIGNED NOT NULL,
  `bloqueado_hasta` datetime(6) DEFAULT NULL,
  `ultimo_acceso` datetime(6) DEFAULT NULL,
  `cargo_id` bigint NOT NULL,
  `delegacion_id` bigint NOT NULL,
  `user_id` int NOT NULL,
  `codigo_expiracion` datetime(6) DEFAULT NULL,
  `codigo_recuperacion` varchar(6) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tutoriales_vistos` json NOT NULL DEFAULT (_utf8mb4'{}'),
  `acepto_confidencialidad` tinyint(1) NOT NULL,
  `codigo_mfa` varchar(6) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `codigo_mfa_expiracion` datetime(6) DEFAULT NULL,
  `fecha_confidencialidad` datetime(6) DEFAULT NULL,
  `mfa_habilitado` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `rut` (`rut`),
  UNIQUE KEY `correo` (`correo`),
  UNIQUE KEY `user_id` (`user_id`),
  KEY `sgr_funcionario_cargo_id_b28525e9_fk_sgr_cargo_id` (`cargo_id`),
  KEY `sgr_funcionario_delegacion_id_27871d4a_fk_sgr_delegacion_id` (`delegacion_id`)
) ;

--
-- Volcado de datos para la tabla `sgr_funcionario`
--

INSERT INTO `sgr_funcionario` (`id`, `rut`, `nombres`, `apellidos`, `correo`, `telefono`, `estado`, `debe_cambiar_clave`, `intentos_fallidos`, `bloqueado_hasta`, `ultimo_acceso`, `cargo_id`, `delegacion_id`, `user_id`, `codigo_expiracion`, `codigo_recuperacion`, `tutoriales_vistos`, `acepto_confidencialidad`, `codigo_mfa`, `codigo_mfa_expiracion`, `fecha_confidencialidad`, `mfa_habilitado`) VALUES
(1, '11.100.001-8', 'Superusuario', 'Sistema SGR', 'admin@laserena.cl', '+56 9 5550 0000', 'ACTIVO', 0, 0, NULL, '2026-12-05 21:14:45.670699', 1, 1, 1, NULL, NULL, '{\"bienvenida\": true, \"juntas_list\": true, \"tubo_cartas\": true, \"admin_sgr_home\": true, \"admin_sgr_list\": true, \"actividades_list\": true, \"asignacion_metas\": true, \"dashboard_inicio\": true, \"seguimiento_list\": true, \"tubo_compromisos\": true, \"dashboard_aprobadas\": true, \"seguimiento_detalle\": true, \"bandeja_verificacion\": true, \"dashboard_cumplimiento\": true}', 1, NULL, NULL, '2026-12-05 20:01:10.595453', 0),
(2, '14.100.101-9', 'Administrador', 'Demostración', 'admin.demo@muni-demo.cl', '+56 9 5550 0101', 'ACTIVO', 0, 0, NULL, '2026-12-05 20:59:09.865154', 1, 1, 9, NULL, NULL, '{\"bienvenida\": true, \"juntas_list\": true, \"actividades_list\": true, \"asignacion_metas\": true, \"dashboard_inicio\": true, \"funcionarios_list\": true, \"crud_form_generico\": true}', 1, NULL, NULL, '2026-12-05 20:01:11.545060', 0),
(3, '15.200.202-5', 'Delegado', 'Demostración', 'delegado.demo@muni-demo.cl', '+56 9 5550 0102', 'ACTIVO', 0, 0, NULL, '2026-12-05 20:44:31.033215', 2, 2, 10, NULL, NULL, '{\"bienvenida\": true, \"actividades_list\": true, \"dashboard_inicio\": true, \"seguimiento_list\": true, \"seguimiento_detalle\": true}', 1, NULL, NULL, '2026-12-05 20:01:12.535843', 0),
(4, '16.300.303-1', 'Funcionario', 'Demostración', 'funcionario.demo@muni-demo.cl', '+56 9 5550 0103', 'ACTIVO', 0, 0, NULL, '2026-12-05 21:24:08.249060', 4, 3, 11, NULL, NULL, '{\"bienvenida\": true, \"hitos_list\": true, \"juntas_list\": true, \"tubo_cartas\": true, \"vecinos_list\": true, \"actividades_list\": true, \"dashboard_inicio\": true, \"seguimiento_list\": true, \"tubo_compromisos\": true, \"gestiones_sociales\": true}', 1, NULL, NULL, '2026-12-05 20:01:13.482825', 0),
(5, '17.400.404-8', 'Supervisor', 'Verificador', 'supervisor.demo@muni-demo.cl', '+56 9 5550 0104', 'ACTIVO', 0, 0, NULL, '2026-12-05 21:07:16.740127', 7, 4, 12, NULL, NULL, '{\"bienvenida\": true, \"dashboard_inicio\": true, \"seguimiento_list\": true, \"tubo_compromisos\": true, \"reportes_bitacora\": true, \"seguimiento_detalle\": true, \"bandeja_verificacion\": true}', 1, NULL, NULL, '2026-12-05 20:01:14.466487', 0),
(6, '18.111.201-8', 'Camila', 'Rojas Muñoz', 'camila.rojas@muni-demo.cl', '+56 9 5550 0201', 'ACTIVO', 0, 0, NULL, NULL, 3, 1, 13, NULL, NULL, '{}', 1, NULL, NULL, '2026-12-05 20:01:15.640602', 0),
(7, '15.882.302-0', 'Rodrigo', 'Silva Contreras', 'rodrigo.silva@muni-demo.cl', '+56 9 5550 0202', 'ACTIVO', 0, 0, NULL, NULL, 2, 1, 14, NULL, NULL, '{}', 1, NULL, NULL, '2026-12-05 20:01:16.819194', 0),
(8, '19.223.403-4', 'Matías', 'Fuentes Araya', 'matias.fuentes@muni-demo.cl', '+56 9 5550 0203', 'ACTIVO', 0, 0, NULL, NULL, 4, 2, 15, NULL, NULL, '{}', 1, NULL, NULL, '2026-12-05 20:01:18.651432', 0),
(9, '18.774.504-7', 'Valentina', 'Paredes Cortés', 'valentina.paredes@muni-demo.cl', '+56 9 5550 0204', 'ACTIVO', 0, 0, NULL, NULL, 3, 2, 16, NULL, NULL, '{}', 1, NULL, NULL, '2026-12-05 20:01:20.407559', 0),
(10, '16.445.605-6', 'Sebastián', 'Morales Herrera', 'sebastian.morales@muni-demo.cl', '+56 9 5550 0205', 'ACTIVO', 0, 0, NULL, NULL, 2, 3, 17, NULL, NULL, '{}', 1, NULL, NULL, '2026-12-05 20:01:22.001327', 0),
(11, '19.556.706-9', 'Javiera', 'Pizarro Vega', 'javiera.pizarro@muni-demo.cl', '+56 9 5550 0206', 'ACTIVO', 0, 0, NULL, NULL, 5, 3, 18, NULL, NULL, '{}', 1, NULL, NULL, '2026-12-05 20:01:23.826709', 0),
(12, '15.997.807-9', 'Felipe', 'Castillo Núñez', 'felipe.castillo@muni-demo.cl', '+56 9 5550 0207', 'ACTIVO', 0, 0, NULL, NULL, 2, 4, 19, NULL, NULL, '{}', 1, NULL, NULL, '2026-12-05 20:01:25.725004', 0),
(13, '18.338.908-4', 'Constanza', 'Tapia Olivares', 'constanza.tapia@muni-demo.cl', '+56 9 5550 0208', 'ACTIVO', 0, 0, NULL, NULL, 3, 4, 20, NULL, NULL, '{}', 1, NULL, NULL, '2026-12-05 20:01:27.526323', 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sgr_funcionario_roles`
--

DROP TABLE IF EXISTS `sgr_funcionario_roles`;
CREATE TABLE IF NOT EXISTS `sgr_funcionario_roles` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `funcionario_id` bigint NOT NULL,
  `rol_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `sgr_funcionario_roles_funcionario_id_rol_id_5ca6939d_uniq` (`funcionario_id`,`rol_id`),
  KEY `sgr_funcionario_roles_rol_id_c722402e_fk_sgr_rol_id` (`rol_id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `sgr_funcionario_roles`
--

INSERT INTO `sgr_funcionario_roles` (`id`, `funcionario_id`, `rol_id`) VALUES
(1, 1, 1),
(2, 2, 1),
(3, 3, 2),
(4, 4, 3),
(5, 5, 4),
(6, 6, 3),
(7, 7, 2),
(8, 8, 3),
(9, 9, 3),
(10, 10, 2),
(11, 11, 3),
(12, 12, 2),
(13, 13, 3);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sgr_gestionsocial`
--

DROP TABLE IF EXISTS `sgr_gestionsocial`;
CREATE TABLE IF NOT EXISTS `sgr_gestionsocial` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `codigo` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha_ingreso` date NOT NULL,
  `requerimiento` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha_visita` date DEFAULT NULL,
  `fecha_informe` date DEFAULT NULL,
  `fecha_beneficio` date DEFAULT NULL,
  `estado` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `observaciones` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `asistente_social_id` bigint NOT NULL,
  `territorio_id` bigint NOT NULL,
  `vecino_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo` (`codigo`),
  KEY `sgr_gestionsocial_asistente_social_id_9ad4f2bb_fk_sgr_funci` (`asistente_social_id`),
  KEY `sgr_gestionsocial_territorio_id_74addfb0_fk_sgr_territorio_id` (`territorio_id`),
  KEY `sgr_gestionsocial_vecino_id_a2e1c658_fk_sgr_vecino_id` (`vecino_id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `sgr_gestionsocial`
--

INSERT INTO `sgr_gestionsocial` (`id`, `codigo`, `fecha_ingreso`, `requerimiento`, `fecha_visita`, `fecha_informe`, `fecha_beneficio`, `estado`, `observaciones`, `asistente_social_id`, `territorio_id`, `vecino_id`) VALUES
(1, 'GS-0001', '2026-10-10', 'Solicitud de subsidio de agua potable y orientación adulto mayor.', '2026-10-13', '2026-10-17', '2026-10-22', 'BENEFICIO_ENTREGADO', 'Subsidio tramitado y beneficio activo.', 6, 1, 1),
(2, 'GS-0002', '2026-11-22', 'Apoyo alimentario temporal por cesantía jefe de hogar.', '2026-11-25', '2026-11-29', NULL, 'INFORME_EMITIDO', 'Informe remitido a bodega DIDECO para entrega.', 6, 1, 3),
(3, 'GS-0003', '2026-10-18', 'Evaluación socioeconómica para beca municipal de educación superior.', '2026-10-21', '2026-10-25', '2026-11-02', 'BENEFICIO_ENTREGADO', 'Beca adjudicada y notificada.', 6, 2, 6),
(4, 'GS-0004', '2026-11-29', 'Orientación por actualización de Registro Social de Hogares.', '2026-12-02', NULL, NULL, 'VISITA_REALIZADA', 'Pendiente emisión de informe social.', 6, 2, 9),
(5, 'GS-0005', '2026-10-15', 'Solicitud de ayuda técnica (bastón ortopédico) para adulto mayor.', '2026-10-18', '2026-10-23', '2026-10-29', 'BENEFICIO_ENTREGADO', 'Ayuda técnica entregada en domicilio.', 9, 3, 11),
(6, 'GS-0006', '2026-12-01', 'Solicitud de apoyo habitacional por filtración de techumbre.', NULL, NULL, NULL, 'INGRESADA', 'Visita domiciliaria agendada para próxima semana.', 9, 3, 14),
(7, 'GS-0007', '2026-10-26', 'Evaluación social por catre clínico y pañales adulto mayor.', '2026-10-29', '2026-11-03', '2026-11-10', 'BENEFICIO_ENTREGADO', 'Beneficio entregado con acta de conformidad.', 9, 4, 18),
(8, 'GS-0008', '2026-11-18', 'Postulación a bono de apoyo escolar extraordinario.', '2026-11-21', '2026-11-26', NULL, 'RECHAZADA', 'No califica por tramo vigente en Registro Social de Hogares.', 9, 4, 20),
(9, 'GS-0009', '2026-10-20', 'Orientación de subsidio de arriendo para adulto mayor residente.', '2026-10-24', '2026-10-29', '2026-11-05', 'BENEFICIO_ENTREGADO', 'Derivación exitosa a SERVIU con informe municipal.', 4, 5, 22),
(10, 'GS-0010', '2026-11-25', 'Solicitud de evaluación social por gasto médico catastrófico.', '2026-11-28', NULL, NULL, 'VISITA_REALIZADA', 'Recopilando boletas médicas para informe.', 4, 5, 23),
(11, 'GS-0011', '2026-11-02', 'Apoyo de canasta familiar de emergencia por enfermedad laboral.', '2026-11-05', '2026-11-09', '2026-11-14', 'BENEFICIO_ENTREGADO', 'Entrega confirmada en delegación.', 11, 6, 27),
(12, 'GS-0012', '2026-12-02', 'Solicitud de orientación para programa habitacional familiar.', NULL, NULL, NULL, 'INGRESADA', 'Caso ingresado, pendiente coordinación de visita.', 4, 6, 30),
(13, 'GS-0013', '2026-10-29', 'Asistencia de emergencia tras amago de incendio domiciliario.', '2026-10-30', '2026-11-01', '2026-11-04', 'BENEFICIO_ENTREGADO', 'Entrega de enseres básicos y mercadería completada.', 13, 7, 33),
(14, 'GS-0014', '2026-11-20', 'Evaluación para entrega de silla de ruedas estándar.', '2026-11-24', '2026-11-28', NULL, 'INFORME_EMITIDO', 'A la espera de despacho desde bodega central.', 13, 7, 35),
(15, 'GS-0015', '2026-11-07', 'Orientación de Pensión Garantizada Universal y ayudas técnicas.', '2026-11-10', '2026-11-14', '2026-11-19', 'BENEFICIO_ENTREGADO', 'Gestión concluida satisfactoriamente.', 13, 8, 37),
(16, 'GS-0016', '2026-11-30', 'Solicitud de apoyo social por gastos de calefacción y salud.', '2026-12-03', NULL, NULL, 'VISITA_REALIZADA', 'Visita domiciliaria efectuada, preparando informe.', 13, 8, 39);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sgr_historialtubo`
--

DROP TABLE IF EXISTS `sgr_historialtubo`;
CREATE TABLE IF NOT EXISTS `sgr_historialtubo` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `estado_anterior` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `estado_nuevo` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `motivo_observacion` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha` datetime(6) NOT NULL,
  `actividad_id` bigint DEFAULT NULL,
  `autor_id` bigint NOT NULL,
  `responsable_anterior_id` bigint DEFAULT NULL,
  `responsable_nuevo_id` bigint DEFAULT NULL,
  `carta_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `sgr_historialtubo_actividad_id_54676b73_fk_sgr_actividad_id` (`actividad_id`),
  KEY `sgr_historialtubo_autor_id_9024a6f3_fk_sgr_funcionario_id` (`autor_id`),
  KEY `sgr_historialtubo_responsable_anterior_b587ef84_fk_sgr_funci` (`responsable_anterior_id`),
  KEY `sgr_historialtubo_responsable_nuevo_id_7787522f_fk_sgr_funci` (`responsable_nuevo_id`),
  KEY `sgr_historialtubo_carta_id_1b5f01ef_fk_sgr_tubocarta_id` (`carta_id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `sgr_historialtubo`
--

INSERT INTO `sgr_historialtubo` (`id`, `estado_anterior`, `estado_nuevo`, `motivo_observacion`, `fecha`, `actividad_id`, `autor_id`, `responsable_anterior_id`, `responsable_nuevo_id`, `carta_id`) VALUES
(1, 'PENDIENTE', 'EN_PROCESO', 'Se inicia tramitación con DIDECO.', '2026-12-05 20:01:30.971393', 1, 7, 6, 6, NULL),
(2, 'EN_PROCESO', 'CERRADO', 'Actividad aprobada y ponderada en Etapa 5.', '2026-12-05 20:01:30.973219', 1, 5, 6, 6, NULL),
(3, 'PENDIENTE', 'REALIZADO', 'Alumbrado Público informa luminarias operativas.', '2026-12-05 20:01:30.974353', 4, 7, 7, 7, NULL),
(4, 'PENDIENTE', 'EN_PROCESO', 'Reasignado a Apoyo Administrativo para seguimiento en terreno.', '2026-12-05 20:01:30.975484', 9, 3, 3, 8, NULL),
(5, 'EN_PROCESO', 'VENCIDO', 'Reasignado al Delegado para escalar gestión con Inspección Municipal.', '2026-12-05 20:01:30.976601', 10, 3, 8, 3, NULL),
(6, 'PENDIENTE', 'REALIZADO', 'Cuadrilla eléctrica concluyó reposición; listo para verificación.', '2026-12-05 20:01:30.977801', 14, 4, 4, 4, NULL),
(7, 'PENDIENTE', 'EN_PROCESO', 'Reasignado a funcionario de delegación para seguimiento de oficio en Tránsito.', '2026-12-05 20:01:30.978840', 16, 10, 10, 4, NULL),
(8, 'INGRESADA', 'FINALIZADA', 'Oficio respondido y luminarias instaladas.', '2026-12-05 20:01:30.979801', NULL, 7, 7, 7, 1),
(9, 'INGRESADA', 'FINALIZADA', 'Bacheo en Av. Monjitas ejecutado y comunicado a la JJVV.', '2026-12-05 20:01:30.980716', NULL, 3, 3, 3, 5),
(10, 'INGRESADA', 'DERIVADA', 'Carta derivada a Rentas y Patentes para autorización.', '2026-12-05 20:01:30.981843', NULL, 3, 3, 3, 7),
(11, 'INGRESADA', 'EN_PROCESO', 'Derivada a funcionario territorial para seguimiento con Tránsito.', '2026-12-05 20:01:30.982908', NULL, 10, 10, 4, 10),
(12, 'INGRESADA', 'FINALIZADA', 'Instalación de bancas concluida y notificada a la directiva.', '2026-12-05 20:01:30.983973', NULL, 12, 12, 12, 13);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sgr_hito`
--

DROP TABLE IF EXISTS `sgr_hito`;
CREATE TABLE IF NOT EXISTS `sgr_hito` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `codigo` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `periodicidad` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha_inicio` date NOT NULL,
  `fecha_termino` date NOT NULL,
  `estado` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `delegacion_id` bigint NOT NULL,
  `territorio_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo` (`codigo`),
  KEY `sgr_hito_territorio_id_7f156bae_fk_sgr_territorio_id` (`territorio_id`),
  KEY `sgr_hito_delegacion_id_4ec4639f_fk_sgr_delegacion_id` (`delegacion_id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `sgr_hito`
--

INSERT INTO `sgr_hito` (`id`, `codigo`, `nombre`, `descripcion`, `periodicidad`, `fecha_inicio`, `fecha_termino`, `estado`, `delegacion_id`, `territorio_id`) VALUES
(1, 'HT-0001', 'Feria de Servicios Municipales en Plaza de Armas', 'Atención en terreno de DIDECO, patentes y orientación vecinal.', 'Trimestral', '2026-10-15', '2026-10-17', 'FINALIZADO', 1, 1),
(2, 'HT-0002', 'Plan de Seguridad y Comercio Navideño Centro', 'Rondas preventivas, ordenamiento peatonal y apoyo a locatarios.', 'Anual', '2026-12-01', '2026-12-24', 'EN_EJECUCION', 1, 1),
(3, 'HT-0003', 'Operativo de Limpieza y Poda Colina El Pino', 'Despeje de luminarias y retiro de ramas en senderos peatonales.', 'Semestral', '2026-11-10', '2026-11-14', 'FINALIZADO', 1, 2),
(4, 'HT-0004', 'Jornada de Tenencia Responsable y Vacunación', 'Atención veterinaria gratuita para mascotas del sector.', 'Trimestral', '2026-12-18', '2026-12-19', 'PROXIMO', 1, 2),
(5, 'HT-0005', 'Operativo Integral Plaza Espejo del Sol', 'Reparación de juegos infantiles, luminarias y operativo social.', 'Mensual', '2026-11-05', '2026-11-20', 'FINALIZADO', 2, 3),
(6, 'HT-0006', 'Entrega de Juguetes y Fiesta Comunitaria de Navidad', 'Coordinación con 14 JJVV para celebración infantil comunal.', 'Anual', '2026-12-10', '2026-12-22', 'PLANIFICADO', 2, 3),
(7, 'HT-0007', 'Fiscalización de Microbasurales y Retiro de Enseres', 'Camiones tolva en cuadrantes críticos de Monjitas Oriente.', 'Mensual', '2026-11-18', '2026-11-28', 'VENCIDO', 2, 4),
(8, 'HT-0008', 'Mesa Territorial de Salud y Adulto Mayor', 'Catastro de ayudas técnicas y derivaciones a CESFAM.', 'Trimestral', '2026-12-02', '2026-12-16', 'EN_EJECUCION', 2, 4),
(9, 'HT-0009', 'Plan Verano Seguro Borde Costero 2026-2027', 'Mantención de accesos inclusivos, duchas y señalética en playa.', 'Anual', '2026-11-25', '2026-12-20', 'EN_EJECUCION', 3, 5),
(10, 'HT-0010', 'Limpieza Comunitaria de Playa El Faro', 'Voluntariado junto a vecinos y organizaciones ambientales.', 'Trimestral', '2026-10-22', '2026-10-23', 'FINALIZADO', 3, 5),
(11, 'HT-0011', 'Demarcación Vial Entorno Colegios La Pampa', 'Pintado de pasos cebra y lomos de toro en Huanhualí.', 'Semestral', '2026-11-01', '2026-11-15', 'FINALIZADO', 3, 6),
(12, 'HT-0012', 'Escuela de Dirigentes Vecinales La Pampa', 'Capacitación en rendición de fondos y postulación de proyectos.', 'Anual', '2026-12-12', '2026-12-14', 'PROXIMO', 3, 6),
(13, 'HT-0013', 'Operativo de Bacheo y Veredas Av. Colo Colo', 'Intervención conjunta con Dirección de Obras en puntos críticos.', 'Trimestral', '2026-10-28', '2026-11-12', 'FINALIZADO', 4, 7),
(14, 'HT-0014', 'Gobierno en Terreno Población 17 de Septiembre', 'Módulos de subsidio de agua potable y Registro Social.', 'Mensual', '2026-12-11', '2026-12-12', 'PROXIMO', 4, 7),
(15, 'HT-0015', 'Mejoramiento de Iluminación Peatonal Ruta 41', 'Catastro y reposición de postes apagados en paraderos.', 'Trimestral', '2026-11-15', '2026-11-30', 'VENCIDO', 4, 8),
(16, 'HT-0016', 'Encuentro Deportivo y Cultural Villas de La Florida', 'Actividad familiar en multicancha comunitaria.', 'Anual', '2026-12-19', '2026-12-20', 'PLANIFICADO', 4, 8);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sgr_hito_responsables`
--

DROP TABLE IF EXISTS `sgr_hito_responsables`;
CREATE TABLE IF NOT EXISTS `sgr_hito_responsables` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `hito_id` bigint NOT NULL,
  `funcionario_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `sgr_hito_responsables_hito_id_funcionario_id_fc12ef5a_uniq` (`hito_id`,`funcionario_id`),
  KEY `sgr_hito_responsable_funcionario_id_7a775d0e_fk_sgr_funci` (`funcionario_id`)
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `sgr_hito_responsables`
--

INSERT INTO `sgr_hito_responsables` (`id`, `hito_id`, `funcionario_id`) VALUES
(2, 1, 6),
(1, 1, 7),
(4, 2, 2),
(3, 2, 7),
(5, 3, 7),
(6, 4, 6),
(7, 4, 7),
(8, 5, 3),
(9, 5, 8),
(10, 6, 3),
(11, 6, 9),
(12, 7, 3),
(13, 7, 8),
(15, 8, 3),
(14, 8, 9),
(17, 9, 4),
(16, 9, 10),
(18, 10, 4),
(19, 10, 11),
(21, 11, 4),
(20, 11, 10),
(23, 12, 10),
(22, 12, 11),
(24, 13, 12),
(26, 14, 12),
(25, 14, 13),
(27, 15, 12),
(28, 16, 12),
(29, 16, 13);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sgr_juntavecinos`
--

DROP TABLE IF EXISTS `sgr_juntavecinos`;
CREATE TABLE IF NOT EXISTS `sgr_juntavecinos` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `codigo` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `direccion` varchar(250) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha_constitucion` date NOT NULL,
  `activa` tinyint(1) NOT NULL,
  `delegacion_id` bigint NOT NULL,
  `territorio_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo` (`codigo`),
  KEY `sgr_juntavecinos_delegacion_id_b617335f_fk_sgr_delegacion_id` (`delegacion_id`),
  KEY `sgr_juntavecinos_territorio_id_d769439a_fk_sgr_territorio_id` (`territorio_id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `sgr_juntavecinos`
--

INSERT INTO `sgr_juntavecinos` (`id`, `codigo`, `nombre`, `direccion`, `fecha_constitucion`, `activa`, `delegacion_id`, `territorio_id`) VALUES
(1, 'JJVV-001', 'JJVV Plaza de Armas y Centro', 'Calle Prat 510, Sede Social', '1998-05-14', 1, 1, 1),
(2, 'JJVV-002', 'JJVV Barrio Patrimonial Santa Lucía', 'Calle Almagro 680', '2005-08-22', 1, 1, 1),
(3, 'JJVV-003', 'JJVV Colina El Pino', 'Pasaje Los Estudiantes 310', '2003-03-19', 1, 1, 2),
(4, 'JJVV-004', 'JJVV Villa Cisternas Norte', 'Av. Cisternas 1710', '2011-11-08', 1, 1, 2),
(5, 'JJVV-005', 'JJVV Espejo del Sol', 'Av. Viña del Mar 2910', '2001-04-10', 1, 2, 3),
(6, 'JJVV-006', 'JJVV Villa La Pradera', 'Av. Islón 3340', '2008-09-15', 1, 2, 3),
(7, 'JJVV-007', 'JJVV Avenida Monjitas Oriente', 'Calle Monjitas Oriente 3510', '2004-06-25', 1, 2, 4),
(8, 'JJVV-008', 'JJVV Población Juan XXIII', 'Pasaje Juan XXIII 500', '1996-10-03', 1, 2, 4),
(9, 'JJVV-009', 'JJVV Borde Costero El Faro', 'Av. Francisco de Aguirre 240', '2007-01-20', 1, 3, 5),
(10, 'JJVV-010', 'JJVV Residentes Av. Pacífico', 'Av. Pacífico 3280', '2014-07-11', 1, 3, 5),
(11, 'JJVV-011', 'JJVV Cuatro Esquinas Sur', 'Av. Cuatro Esquinas 1920', '2002-12-04', 1, 3, 6),
(12, 'JJVV-012', 'JJVV Jardines de La Pampa', 'Calle Huanhualí 1380', '2010-05-29', 1, 3, 6),
(13, 'JJVV-013', 'JJVV Población 17 de Septiembre', 'Av. Colo Colo 2250', '1995-09-17', 1, 4, 7),
(14, 'JJVV-014', 'JJVV Villa Coll Oriente', 'Calle Arauco 890', '2006-02-14', 1, 4, 7),
(15, 'JJVV-015', 'JJVV Altos de La Florida', 'Av. Panorámica 4250', '2012-08-30', 1, 4, 8),
(16, 'JJVV-016', 'JJVV Valle del Elqui Oriente', 'Pasaje Valle del Elqui 810', '2017-04-18', 1, 4, 8);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sgr_meta`
--

DROP TABLE IF EXISTS `sgr_meta`;
CREATE TABLE IF NOT EXISTS `sgr_meta` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `codigo` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `unidad_medida` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `requiere_evidencia` tinyint(1) NOT NULL,
  `activa` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo` (`codigo`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `sgr_meta`
--

INSERT INTO `sgr_meta` (`id`, `codigo`, `nombre`, `descripcion`, `tipo`, `unidad_medida`, `requiere_evidencia`, `activa`) VALUES
(1, 'MT-001', 'Realizar atenciones telefónicas y presenciales durante el trimestre', 'Registro y resolución oportuna de consultas ciudadanas en oficina y línea telefónica.', 'Operativa', 'Atenciones', 1, 1),
(2, 'MT-002', 'Resolver requerimientos territoriales y mantención de espacios públicos', 'Levantamiento, derivación y verificación en terreno de alumbrado, baches y áreas verdes.', 'Territorial', 'Operativos', 1, 1),
(3, 'MT-003', 'Ejecutar visitas domiciliarias y seguimiento de gestiones sociales', 'Atención integral a familias vulnerables con informe social y entrega de beneficios.', 'Social', 'Casos Sociales', 1, 1),
(4, 'MT-004', 'Coordinar acciones con Juntas de Vecinos y organizaciones comunitarias', 'Reuniones territoriales, asesoría a directivas y ejecución de hitos comunitarios.', 'Comunitaria', 'Gestiones JJVV', 1, 1),
(5, 'MT-005', 'Tramitar y responder cartas y oficios ciudadanos dentro de plazo', 'Recepción, derivación a unidades técnicas y pronunciamiento formal de oficios.', 'Documental', 'Oficios', 1, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sgr_participacionjunta`
--

DROP TABLE IF EXISTS `sgr_participacionjunta`;
CREATE TABLE IF NOT EXISTS `sgr_participacionjunta` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `es_dirigente` tinyint(1) NOT NULL,
  `cargo_directiva` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha_incorporacion` date NOT NULL,
  `activo` tinyint(1) NOT NULL,
  `junta_id` bigint NOT NULL,
  `vecino_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `sgr_participacionjunta_vecino_id_junta_id_83124998_uniq` (`vecino_id`,`junta_id`),
  KEY `sgr_participacionjunta_junta_id_2d4e8451_fk_sgr_juntavecinos_id` (`junta_id`)
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `sgr_participacionjunta`
--

INSERT INTO `sgr_participacionjunta` (`id`, `es_dirigente`, `cargo_directiva`, `fecha_incorporacion`, `activo`, `junta_id`, `vecino_id`) VALUES
(1, 1, 'Presidente/a', '2023-04-10', 1, 1, 1),
(2, 1, 'Secretario/a', '2024-03-15', 1, 1, 2),
(3, 1, 'Presidente/a', '2023-04-10', 1, 2, 3),
(4, 1, 'Secretario/a', '2024-03-15', 1, 2, 4),
(5, 1, 'Presidente/a', '2023-04-10', 1, 3, 6),
(6, 1, 'Secretario/a', '2024-03-15', 1, 3, 7),
(7, 1, 'Presidente/a', '2023-04-10', 1, 4, 8),
(8, 1, 'Secretario/a', '2024-03-15', 1, 4, 9),
(9, 1, 'Presidente/a', '2023-04-10', 1, 5, 11),
(10, 1, 'Secretario/a', '2024-03-15', 1, 5, 12),
(11, 1, 'Presidente/a', '2023-04-10', 1, 6, 13),
(12, 1, 'Secretario/a', '2024-03-15', 1, 6, 14),
(13, 1, 'Presidente/a', '2023-04-10', 1, 7, 16),
(14, 1, 'Secretario/a', '2024-03-15', 1, 7, 17),
(15, 1, 'Presidente/a', '2023-04-10', 1, 8, 18),
(16, 1, 'Secretario/a', '2024-03-15', 1, 8, 19),
(17, 1, 'Presidente/a', '2023-04-10', 1, 9, 21),
(18, 1, 'Secretario/a', '2024-03-15', 1, 9, 22),
(19, 1, 'Presidente/a', '2023-04-10', 1, 10, 23),
(20, 1, 'Secretario/a', '2024-03-15', 1, 10, 24),
(21, 1, 'Presidente/a', '2023-04-10', 1, 11, 26),
(22, 1, 'Secretario/a', '2024-03-15', 1, 11, 27),
(23, 1, 'Presidente/a', '2023-04-10', 1, 12, 28),
(24, 1, 'Secretario/a', '2024-03-15', 1, 12, 29),
(25, 1, 'Presidente/a', '2023-04-10', 1, 13, 31),
(26, 1, 'Secretario/a', '2024-03-15', 1, 13, 32),
(27, 1, 'Presidente/a', '2023-04-10', 1, 14, 33),
(28, 1, 'Secretario/a', '2024-03-15', 1, 14, 34),
(29, 1, 'Presidente/a', '2023-04-10', 1, 15, 36),
(30, 1, 'Secretario/a', '2024-03-15', 1, 15, 37),
(31, 1, 'Presidente/a', '2023-04-10', 1, 16, 38),
(32, 1, 'Secretario/a', '2024-03-15', 1, 16, 39);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sgr_rol`
--

DROP TABLE IF EXISTS `sgr_rol`;
CREATE TABLE IF NOT EXISTS `sgr_rol` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `codigo` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `permisos` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `activo` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo` (`codigo`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `sgr_rol`
--

INSERT INTO `sgr_rol` (`id`, `codigo`, `nombre`, `permisos`, `activo`) VALUES
(1, 'ROL-01', 'ADMIN', 'Control total de configuración, usuarios, ARCOPB y monitoreo ANCI.', 1),
(2, 'ROL-02', 'DELEGADO', 'Gestión de delegación, asignación de metas, Tubo e hitos.', 1),
(3, 'ROL-03', 'FUNCIONARIO', 'Registro de actividades, evidencias, seguimiento y gestiones sociales.', 1),
(4, 'ROL-04', 'VERIFICADOR', 'Auditoría de evidencias, verificación SHA-256 y aprobación de metas.', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sgr_subtipoatencion`
--

DROP TABLE IF EXISTS `sgr_subtipoatencion`;
CREATE TABLE IF NOT EXISTS `sgr_subtipoatencion` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `codigo` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `activo` tinyint(1) NOT NULL,
  `tipo_atencion_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo` (`codigo`),
  KEY `sgr_subtipoatencion_tipo_atencion_id_24dd2cf2_fk_sgr_tipoa` (`tipo_atencion_id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `sgr_subtipoatencion`
--

INSERT INTO `sgr_subtipoatencion` (`id`, `codigo`, `nombre`, `activo`, `tipo_atencion_id`) VALUES
(1, 'SUB-001', 'Reposición de luminarias LED', 1, 1),
(2, 'SUB-002', 'Bacheo y reparación de veredas', 1, 1),
(3, 'SUB-003', 'Mantención de plazas y áreas verdes', 1, 1),
(4, 'SUB-004', 'Evaluación de Registro Social de Hogares', 1, 2),
(5, 'SUB-005', 'Entrega de canasta o ayuda paliativa', 1, 2),
(6, 'SUB-006', 'Orientación a adultos mayores', 1, 2),
(7, 'SUB-007', 'Demarcación de pasos peatonales', 1, 3),
(8, 'SUB-008', 'Retiro de microbasurales', 1, 3),
(9, 'SUB-009', 'Instalación de señalética vial', 1, 3),
(10, 'SUB-010', 'Asesoría a directiva de JJVV', 1, 4),
(11, 'SUB-011', 'Postulación a subvención municipal', 1, 4),
(12, 'SUB-012', 'Coordinación de operativo vecinal', 1, 4);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sgr_territorio`
--

DROP TABLE IF EXISTS `sgr_territorio`;
CREATE TABLE IF NOT EXISTS `sgr_territorio` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `codigo` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `activo` tinyint(1) NOT NULL,
  `delegacion_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo` (`codigo`),
  KEY `sgr_territorio_delegacion_id_c02118d8_fk_sgr_delegacion_id` (`delegacion_id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `sgr_territorio`
--

INSERT INTO `sgr_territorio` (`id`, `codigo`, `nombre`, `descripcion`, `activo`, `delegacion_id`) VALUES
(1, 'TER-001', 'Casco Histórico', 'Sector céntrico, Plaza de Armas, comercio y edificios patrimoniales.', 1, 1),
(2, 'TER-002', 'Sector Universitario', 'Entorno Campus Andrés Bello, Colina El Pino y barrios residenciales aledaños.', 1, 1),
(3, 'TER-003', 'Las Compañías Centro', 'Eje Av. Islón, Av. Viña del Mar, parque Espejo del Sol y centro cívico.', 1, 2),
(4, 'TER-004', 'Compañía Alta', 'Sector alto de Las Compañías, poblaciones Juan XXIII y Villa Lambert.', 1, 2),
(5, 'TER-005', 'Avenida del Mar', 'Borde costero, Av. Pacífico, Faro Monumental y balneario comunal.', 1, 3),
(6, 'TER-006', 'La Pampa', 'Sector residencial entre Av. Cuatro Esquinas, Balmaceda y Huanhualí.', 1, 3),
(7, 'TER-007', 'La Antena', 'Sector tradicional La Antena, poblaciones 17 de Septiembre y Coll.', 1, 4),
(8, 'TER-008', 'La Florida', 'Sector oriente hacia Ruta 41, aeródromo La Florida y villas nuevas.', 1, 4);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sgr_tipoatencion`
--

DROP TABLE IF EXISTS `sgr_tipoatencion`;
CREATE TABLE IF NOT EXISTS `sgr_tipoatencion` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `codigo` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `activo` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo` (`codigo`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `sgr_tipoatencion`
--

INSERT INTO `sgr_tipoatencion` (`id`, `codigo`, `nombre`, `descripcion`, `activo`) VALUES
(1, 'TAT-001', 'Infraestructura y Espacios Públicos', 'Categoría municipal: Infraestructura y Espacios Públicos', 1),
(2, 'TAT-002', 'Asistencia Social (DIDECO)', 'Categoría municipal: Asistencia Social (DIDECO)', 1),
(3, 'TAT-003', 'Seguridad y Tránsito Vecinal', 'Categoría municipal: Seguridad y Tránsito Vecinal', 1),
(4, 'TAT-004', 'Organizaciones Comunitarias', 'Categoría municipal: Organizaciones Comunitarias', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sgr_trimestre`
--

DROP TABLE IF EXISTS `sgr_trimestre`;
CREATE TABLE IF NOT EXISTS `sgr_trimestre` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `codigo` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `anio` int UNSIGNED NOT NULL,
  `numero` smallint UNSIGNED NOT NULL,
  `fecha_inicio` date NOT NULL,
  `fecha_termino` date NOT NULL,
  `estado` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo` (`codigo`),
  UNIQUE KEY `sgr_trimestre_anio_numero_64ad3a83_uniq` (`anio`,`numero`)
) ;

--
-- Volcado de datos para la tabla `sgr_trimestre`
--

INSERT INTO `sgr_trimestre` (`id`, `codigo`, `nombre`, `anio`, `numero`, `fecha_inicio`, `fecha_termino`, `estado`) VALUES
(1, 'TRI-2026-T3', 'Trimestre 3 - 2026', 2026, 3, '2026-07-01', '2026-09-30', 'CERRADO'),
(2, 'TRI-2026-T4', 'Trimestre 4 - 2026', 2026, 4, '2026-10-01', '2026-12-31', 'ABIERTO');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sgr_tubocarta`
--

DROP TABLE IF EXISTS `sgr_tubocarta`;
CREATE TABLE IF NOT EXISTS `sgr_tubocarta` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `codigo` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `numero_carta` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha_ingreso` date NOT NULL,
  `remitente` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `destinatario` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `telefono` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `materia` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `area_derivada` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha_respuesta_compromiso` date DEFAULT NULL,
  `estado` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pronunciamiento` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `observaciones` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha_cierre` date DEFAULT NULL,
  `delegacion_id` bigint NOT NULL,
  `responsable_seguimiento_id` bigint NOT NULL,
  `archivo_pdf` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `asunto` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo_documento` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `hash_sha256` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo` (`codigo`),
  UNIQUE KEY `numero_carta` (`numero_carta`),
  KEY `sgr_tubocarta_delegacion_id_3e83f977_fk_sgr_delegacion_id` (`delegacion_id`),
  KEY `sgr_tubocarta_responsable_seguimie_adec4d5f_fk_sgr_funci` (`responsable_seguimiento_id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `sgr_tubocarta`
--

INSERT INTO `sgr_tubocarta` (`id`, `codigo`, `numero_carta`, `fecha_ingreso`, `remitente`, `destinatario`, `telefono`, `materia`, `area_derivada`, `fecha_respuesta_compromiso`, `estado`, `pronunciamiento`, `observaciones`, `fecha_cierre`, `delegacion_id`, `responsable_seguimiento_id`, `archivo_pdf`, `asunto`, `tipo_documento`, `hash_sha256`) VALUES
(1, 'CA-0001', 'OF-2026-101', '2026-10-14', 'JJVV Plaza de Armas y Centro', 'Delegación Centro', '+56 9 5552 1001', 'Por medio del presente oficio solicitamos evaluar la reposición de luminarias ornamentales en tramo Cordovez entre Cienfuegos y Balmaceda para mejorar la seguridad nocturna de residentes y locatarios.', 'Alumbrado Público', '2026-10-30', 'FINALIZADA', 'Luminarias repuestas y verificadas el 28/10/2026.', 'Registro ingresado bajo protocolo documental del SGR.', '2026-10-28', 1, 7, 'cartas_pdf/2026/12/carta_64b70b965a6f41b3b593d5e637a1593e.pdf', 'Solicitud de reforzamiento de iluminación peatonal en calle Cordovez', 'PDF', '36ec3a8f8bf383618afb1a6d2b73a351624104712532e468cfb73c72d4956179'),
(2, 'CA-0002', 'OF-2026-102', '2026-11-05', 'Agrupación de Comerciantes Casco Histórico', 'Coordinación de Delegaciones', '+56 9 5552 1002', 'Solicitamos coordinar franja horaria matutina de abastecimiento comercial durante el plan navideño para evitar congestión peatonal en calle Arturo Prat.', 'Dirección de Tránsito', '2026-12-08', 'APROBADA', 'Aprobada franja horaria entre 07:00 y 09:30 hrs.', 'Registro ingresado bajo protocolo documental del SGR.', NULL, 1, 2, '', 'Propuesta de horarios de carga y descarga durante diciembre', 'ESCRITA', ''),
(3, 'CA-0003', 'OF-2026-103', '2026-11-21', 'JJVV Colina El Pino', 'Delegación Centro', '+56 9 5552 1003', 'Solicitamos programación de cuadrilla de Parques y Jardines para despeje de vegetación seca colindante al acceso peatonal universitario previo a la temporada estival.', 'Parques y Jardines', '2026-12-14', 'EN_PROCESO', 'En calendario de cuadrilla para segunda semana de diciembre.', 'Registro ingresado bajo protocolo documental del SGR.', NULL, 1, 7, 'cartas_pdf/2026/12/carta_707a6bd2d6a84d698b700450ce599254.pdf', 'Petición de poda preventiva y limpieza de quebrada universitaria', 'PDF', '7b08f562378a45459c4398494630e18cd7120ccb318292fc3bfd9d8af8956d56'),
(4, 'CA-0004', 'OF-2026-104', '2026-12-02', 'Comité de Adelanto Barrio Santa Lucía', 'Delegación Centro', '+56 9 5552 1004', 'Pedimos evaluar demarcación y señalización vertical preventiva frente al jardín infantil ubicado en calle Almagro.', 'Dirección de Tránsito', '2026-12-19', 'INGRESADA', '', 'Registro ingresado bajo protocolo documental del SGR.', NULL, 1, 6, '', 'Solicitud de instalación de señalética de zona escolar', 'ESCRITA', ''),
(5, 'CA-0005', 'OF-2026-201', '2026-10-18', 'JJVV Avenida Monjitas Oriente', 'Delegación Las Compañías', '+56 9 5552 2001', 'En representación de los vecinos de Avenida Monjitas Oriente solicitamos intervención vial para reparar baches que afectan el tránsito de locomoción colectiva y vehículos particulares.', 'Dirección de Obras', '2026-11-15', 'FINALIZADA', 'Bacheo ejecutado y recepcionado conforme.', 'Registro ingresado bajo protocolo documental del SGR.', '2026-11-01', 2, 3, 'cartas_pdf/2026/12/carta_39dd9a3f31ef4ed4826d19595d459757.pdf', 'Solicitud de bacheo urgente y resaltos en Av. Monjitas Oriente', 'PDF', '4fb227c0942565f6dad8d55a91d8b8cf2fc1f5803803a1c2510df5c17edefae2'),
(6, 'CA-0006', 'OF-2026-202', '2026-11-09', 'Club de Adulto Mayor Renacer de Las Compañías', 'Delegación Las Compañías', '+56 9 5552 2002', 'Solicitamos disponibilidad de traslado municipal para 38 socios del club de adulto mayor con destino a encuentro comunal en el Parque Pedro de Valdivia.', 'Movilización Municipal', '2026-12-10', 'APROBADA', 'Traslado confirmado para el 15 de diciembre a las 09:00 hrs.', 'Registro ingresado bajo protocolo documental del SGR.', NULL, 2, 9, '', 'Solicitud de bus municipal para jornada recreativa', 'ESCRITA', ''),
(7, 'CA-0007', 'OF-2026-203', '2026-11-24', 'JJVV Espejo del Sol', 'Delegación Las Compañías', '+56 9 5552 2003', 'Adjuntamos listado de 25 emprendedores locales residentes en Las Compañías Centro solicitando permiso temporal para feria navideña comunitaria entre el 15 y 23 de diciembre.', 'Rentas y Patentes', '2026-12-11', 'DERIVADA', 'Derivado a Rentas y Patentes para visación de puestos.', 'Registro ingresado bajo protocolo documental del SGR.', NULL, 2, 3, 'cartas_pdf/2026/12/carta_1799794c86a744edbde88b6b215cd52c.pdf', 'Autorización de uso de plaza para feria navideña vecinal', 'PDF', '998c714b233709d86342eeb6fcd2a7bd51fd94c16409a825b1c51daca7ce9d76'),
(8, 'CA-0008', 'OF-2026-204', '2026-12-01', 'JJVV Población Juan XXIII', 'Delegación Las Compañías', '+56 9 5552 2004', 'Requerimos apoyo con camión tolva para retiro de restos de poda y enseres voluminosos acumulados tras limpieza comunitaria.', 'Dirección de Aseo', '2026-12-16', 'INGRESADA', '', 'Registro ingresado bajo protocolo documental del SGR.', NULL, 2, 8, '', 'Solicitud de retiro de escombros en pasaje interior', 'ESCRITA', ''),
(9, 'CA-0009', 'OF-2026-301', '2026-10-22', 'JJVV Borde Costero El Faro', 'Delegación Av. del Mar y La Pampa', '+56 9 5552 3001', 'Remitimos observaciones vecinales respecto a los puntos de mayor afluencia turística entre El Faro y Cuatro Esquinas para el Plan Verano Seguro 2026-2027.', 'Delegación Borde Costero', '2026-11-20', 'FINALIZADA', 'Observaciones incorporadas en plan oficial de verano.', 'Registro ingresado bajo protocolo documental del SGR.', '2026-11-05', 3, 10, 'cartas_pdf/2026/12/carta_8aa80bf7d10244ea9a4fb39bf1e66adc.pdf', 'Propuesta de reforzamiento de salvavidas y señalética estival', 'PDF', 'd86bcb064c68c08c85fbc86fb9a022228b07c33c66ad4d6e48d9bfc860211cb8'),
(10, 'CA-0010', 'OF-2026-302', '2026-11-12', 'JJVV Jardines de La Pampa', 'Delegación Av. del Mar y La Pampa', '+56 9 5552 3002', 'Solicitamos priorizar el repintado de cruces peatonales y señalética de velocidad reducida en entorno de establecimientos educacionales de La Pampa.', 'Dirección de Tránsito', '2026-12-12', 'EN_PROCESO', 'Cuadrilla de Tránsito programada para ejecución esta semana.', 'Registro ingresado bajo protocolo documental del SGR.', NULL, 3, 4, 'cartas_pdf/2026/12/carta_dda325663b324ea3b8cdbb67dcbc1487.pdf', 'Solicitud de demarcación de pasos peatonales en calle Huanhualí', 'PDF', 'e330ca2ec086999ea6c442b8f60a02f07cdb6e23812e37ed9b73aa1e9d14a289'),
(11, 'CA-0011', 'OF-2026-303', '2026-11-26', 'Comunidad Edificio Pacífico Sur', 'Delegación Av. del Mar y La Pampa', '+56 9 5552 3003', 'Solicitamos fiscalización coordinada con Seguridad Ciudadana durante los fines de semana por música a alto volumen en estacionamientos costeros.', 'Seguridad Ciudadana', '2026-12-14', 'DERIVADA', 'Incluido en ruta de patrullaje preventivo nocturno.', 'Registro ingresado bajo protocolo documental del SGR.', NULL, 3, 4, '', 'Reclamo por ruidos molestos nocturnos en Av. Pacífico', 'ESCRITA', ''),
(12, 'CA-0012', 'OF-2026-304', '2026-12-03', 'JJVV Cuatro Esquinas Sur', 'Delegación Av. del Mar y La Pampa', '+56 9 5552 3004', 'Extendemos formal invitación a la Delegación para participar en la ceremonia de reapertura de nuestra sede social este 18 de diciembre.', 'OOCC', '2026-12-15', 'INGRESADA', '', 'Registro ingresado bajo protocolo documental del SGR.', NULL, 3, 11, '', 'Invitación a inauguración de sede vecinal remodelada', 'ESCRITA', ''),
(13, 'CA-0013', 'OF-2026-401', '2026-10-25', 'JJVV Población 17 de Septiembre', 'Delegación La Antena y La Florida', '+56 9 5552 4001', 'Acompañamos catastro fotográfico de la plaza vecinal solicitando recambio de cuatro bancas y mantención de máquinas de ejercicios biosaludables.', 'Operaciones Municipales', '2026-11-25', 'FINALIZADA', 'Bancas instaladas y máquinas lubricadas el 22/11/2026.', 'Registro ingresado bajo protocolo documental del SGR.', '2026-11-08', 4, 12, 'cartas_pdf/2026/12/carta_0a53d9124b524a709b9135c0d5a5cea7.pdf', 'Solicitud de reposición de bancas y máquinas de ejercicio', 'PDF', 'e530ade1d3a1ac1315b0c035f67174eae5639138bfb5cb5de5e1f53d2b1684f5'),
(14, 'CA-0014', 'OF-2026-402', '2026-11-14', 'JJVV Altos de La Florida', 'Delegación La Antena y La Florida', '+56 9 5552 4002', 'Debido al crecimiento habitacional de villas nuevas de La Florida solicitamos reforzar el recorrido de aseo domiciliario los días miércoles y sábado.', 'Dirección de Aseo', '2026-12-13', 'EN_PROCESO', 'En evaluación de ruta con empresa concesionaria.', 'Registro ingresado bajo protocolo documental del SGR.', NULL, 4, 12, 'cartas_pdf/2026/12/carta_aa545376532b4d468ddc9cfb842be590.pdf', 'Petición de aumento de frecuencia de camión recolector en sector oriente', 'PDF', '7f4de023673bbe297db02bb8cb0b912f26ecc72425d353fb10ccba383b2b7042'),
(15, 'CA-0015', 'OF-2026-403', '2026-11-27', 'Club Deportivo La Antena Unido', 'Delegación La Antena y La Florida', '+56 9 5552 4003', 'Consultamos bases 2026-2027 para postular a fondos de mejoramiento de torres de iluminación deportiva para entrenamientos juveniles.', 'SECPLAN / Deportes', '2026-12-18', 'DERIVADA', 'Derivado a Deportes para entrega de bases técnicas.', 'Registro ingresado bajo protocolo documental del SGR.', NULL, 4, 13, '', 'Solicitud de subvención para iluminación de cancha barrial', 'ESCRITA', ''),
(16, 'CA-0016', 'OF-2026-404', '2026-12-02', 'JJVV Valle del Elqui Oriente', 'Delegación La Antena y La Florida', '+56 9 5552 4004', 'Solicitamos agendar visita del equipo veterinario municipal para el mes de diciembre en nuestra sede vecinal.', 'Centro Veterinario', '2026-12-20', 'INGRESADA', '', 'Registro ingresado bajo protocolo documental del SGR.', NULL, 4, 13, '', 'Solicitud de operativo de vacunación y microchip para mascotas', 'ESCRITA', '');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sgr_vecino`
--

DROP TABLE IF EXISTS `sgr_vecino`;
CREATE TABLE IF NOT EXISTS `sgr_vecino` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `rut` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombres` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `apellidos` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `telefono` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `correo` varchar(254) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `direccion` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `activo` tinyint(1) NOT NULL,
  `territorio_id` bigint NOT NULL,
  `anonimizado` tinyint(1) NOT NULL,
  `bloqueo_datos` tinyint(1) NOT NULL,
  `consentimiento_datos` tinyint(1) NOT NULL,
  `fecha_anonimizacion` datetime(6) DEFAULT NULL,
  `fecha_consentimiento` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `rut` (`rut`),
  KEY `sgr_vecino_territorio_id_8f62e27c_fk_sgr_territorio_id` (`territorio_id`)
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `sgr_vecino`
--

INSERT INTO `sgr_vecino` (`id`, `rut`, `nombres`, `apellidos`, `telefono`, `correo`, `direccion`, `activo`, `territorio_id`, `anonimizado`, `bloqueo_datos`, `consentimiento_datos`, `fecha_anonimizacion`, `fecha_consentimiento`) VALUES
(1, '12.340.237-5', 'Elena', 'Vargas Morales', '+56 9 5551 1001', 'elena.vargas.1001@vecino-demo.cl', 'Calle Arturo Prat 612, Depto. 204', 1, 1, 0, 0, 1, NULL, '2026-12-05 20:01:27.835756'),
(2, '12.340.374-6', 'Patricio', 'Gutiérrez Soto', '+56 9 5551 1002', 'patricio.gutierrez.1002@vecino-demo.cl', 'Av. Balmaceda 485', 1, 1, 0, 0, 1, NULL, '2026-12-05 20:01:27.838385'),
(3, '12.340.511-0', 'María José', 'Araya Pizarro', '+56 9 5551 1003', 'maria.araya.1003@vecino-demo.cl', 'Calle Gregorio Cordovez 320', 1, 1, 0, 0, 1, NULL, '2026-12-05 20:01:27.839924'),
(4, '12.340.648-6', 'Héctor', 'Molina Castillo', '+56 9 5551 1004', 'hector.molina.1004@vecino-demo.cl', 'Calle Los Carrera 540', 1, 1, 0, 0, 1, NULL, '2026-12-05 20:01:27.841139'),
(5, '12.340.785-7', 'Claudia', 'Riquelme Díaz', '+56 9 5551 1005', 'claudia.riquelme.1005@vecino-demo.cl', 'Calle O\'Higgins 415', 1, 1, 0, 1, 1, NULL, '2026-12-05 20:01:27.842504'),
(6, '12.340.922-1', 'Tomás', 'Espinoza Rojas', '+56 9 5551 1006', 'tomas.espinoza.1006@vecino-demo.cl', 'Av. Raúl Bitrán 1320', 1, 2, 0, 0, 1, NULL, '2026-12-05 20:01:27.844071'),
(7, '12.341.059-9', 'Francisca', 'Salazar Núñez', '+56 9 5551 1007', 'francisca.salazar.1007@vecino-demo.cl', 'Pasaje Colina El Pino 445', 1, 2, 0, 0, 1, NULL, '2026-12-05 20:01:27.845807'),
(8, '12.341.196-K', 'Cristián', 'Paredes Vega', '+56 9 5551 1008', 'cristian.paredes.1008@vecino-demo.cl', 'Calle Benavente 1180', 1, 2, 0, 0, 1, NULL, '2026-12-05 20:01:27.847192'),
(9, '12.341.333-4', 'Daniela', 'Cortés Fuentes', '+56 9 5551 1009', 'daniela.cortes.1009@vecino-demo.cl', 'Av. Cisternas 1640', 1, 2, 0, 0, 1, NULL, '2026-12-05 20:01:27.848540'),
(10, '12.341.470-5', 'Ignacio', 'Valenzuela Tapia', '+56 9 5551 1010', 'ignacio.valenzuela.1010@vecino-demo.cl', 'Pasaje Los Lúcumos 218', 1, 2, 0, 0, 1, NULL, '2026-12-05 20:01:27.849948'),
(11, '12.341.607-4', 'Rosa', 'Campos Herrera', '+56 9 5551 1011', 'rosa.campos.1011@vecino-demo.cl', 'Av. Viña del Mar 2840', 1, 3, 0, 0, 1, NULL, '2026-12-05 20:01:27.851332'),
(12, '12.341.744-5', 'Luis', 'Alvarado Muñoz', '+56 9 5551 1012', 'luis.alvarado.1012@vecino-demo.cl', 'Av. Islón 3120', 1, 3, 0, 0, 1, NULL, '2026-12-05 20:01:27.852841'),
(13, '12.341.881-6', 'Carolina', 'Bustos Olivares', '+56 9 5551 1013', 'carolina.bustos.1013@vecino-demo.cl', 'Calle Gaspar Marín 1945', 1, 3, 0, 0, 1, NULL, '2026-12-05 20:01:27.854404'),
(14, '12.342.018-7', 'Mauricio', 'Leiva Carvajal', '+56 9 5551 1014', 'mauricio.leiva.1014@vecino-demo.cl', 'Pasaje Las Rosas 612', 1, 3, 0, 0, 1, NULL, '2026-12-05 20:01:27.855939'),
(15, '12.342.155-8', 'Andrea', 'Navarro Gallardo', '+56 9 5551 1015', 'andrea.navarro.1015@vecino-demo.cl', 'Calle Alejandro Flores 2210', 1, 3, 0, 0, 1, NULL, '2026-12-05 20:01:27.857504'),
(16, '12.342.292-9', 'Jorge', 'Peña Santander', '+56 9 5551 1016', 'jorge.pena.1016@vecino-demo.cl', 'Calle Monjitas Oriente 3450', 1, 4, 0, 0, 1, NULL, '2026-12-05 20:01:27.858959'),
(17, '12.342.429-8', 'Marcela', 'Toro Sepúlveda', '+56 9 5551 1017', 'marcela.toro.1017@vecino-demo.cl', 'Pasaje Los Aromos 1125', 1, 4, 0, 0, 1, NULL, '2026-12-05 20:01:27.860460'),
(18, '12.342.566-9', 'Raúl', 'Zúñiga Barraza', '+56 9 5551 1018', 'raul.zuniga.1018@vecino-demo.cl', 'Calle México 2980', 1, 4, 0, 0, 1, NULL, '2026-12-05 20:01:27.861892'),
(19, '12.342.703-3', 'Verónica', 'Pinto Echeverría', '+56 9 5551 1019', 'veronica.pinto.1019@vecino-demo.cl', 'Pasaje Juan XXIII 418', 1, 4, 0, 0, 1, NULL, '2026-12-05 20:01:27.863310'),
(20, '12.342.840-4', 'Esteban', 'Lagos Cárdenas', '+56 9 5551 1020', 'esteban.lagos.1020@vecino-demo.cl', 'Av. La Paz 3610', 1, 4, 0, 0, 1, NULL, '2026-12-05 20:01:27.864946'),
(21, '12.342.977-K', 'Sofía', 'Méndez Aguilera', '+56 9 5551 1021', 'sofia.mendez.1021@vecino-demo.cl', 'Av. del Mar 2400, Torre B', 1, 5, 0, 0, 1, NULL, '2026-12-05 20:01:27.866101'),
(22, '12.343.114-6', 'Andrés', 'Reyes Figueroa', '+56 9 5551 1022', 'andres.reyes.1022@vecino-demo.cl', 'Av. Pacífico 3150', 1, 5, 0, 0, 1, NULL, '2026-12-05 20:01:27.867097'),
(23, '12.343.251-7', 'Paula', 'Cifuentes Bravo', '+56 9 5551 1023', 'paula.cifuentes.1023@vecino-demo.cl', 'Calle Los Nísperos 780', 1, 5, 0, 0, 1, NULL, '2026-12-05 20:01:27.868797'),
(24, '12.343.388-2', 'Gabriel', 'Herrera Donoso', '+56 9 5551 1024', 'gabriel.herrera.1024@vecino-demo.cl', 'Av. Francisco de Aguirre 195', 1, 5, 0, 0, 1, NULL, '2026-12-05 20:01:27.870380'),
(25, '12.343.525-7', 'Natalia', 'Urrutia Gómez', '+56 9 5551 1025', 'natalia.urrutia.1025@vecino-demo.cl', 'Pasaje Peñuelas Norte 410', 1, 5, 0, 0, 1, NULL, '2026-12-05 20:01:27.871858'),
(26, '12.343.662-8', 'Carlos', 'Miranda Astudillo', '+56 9 5551 1026', 'carlos.miranda.1026@vecino-demo.cl', 'Av. Cuatro Esquinas 1850', 1, 6, 0, 0, 1, NULL, '2026-12-05 20:01:27.873233'),
(27, '12.343.799-3', 'Patricia', 'Oyarzún Flores', '+56 9 5551 1027', 'patricia.oyarzun.1027@vecino-demo.cl', 'Calle Huanhualí 1245', 1, 6, 0, 0, 1, NULL, '2026-12-05 20:01:27.874605'),
(28, '12.343.936-8', 'Ricardo', 'Sánchez Jara', '+56 9 5551 1028', 'ricardo.sanchez.1028@vecino-demo.cl', 'Av. Gabriel González Videla 2630', 1, 6, 0, 0, 1, NULL, '2026-12-05 20:01:27.875960'),
(29, '12.344.073-0', 'Lorena', 'Cáceres Rivera', '+56 9 5551 1029', 'lorena.caceres.1029@vecino-demo.cl', 'Pasaje Los Perales 532', 1, 6, 0, 0, 1, NULL, '2026-12-05 20:01:27.877646'),
(30, '12.344.210-5', 'Víctor', 'Palma Quezada', '+56 9 5551 1030', 'victor.palma.1030@vecino-demo.cl', 'Calle Larraín Alcalde 2190', 1, 6, 0, 0, 1, NULL, '2026-12-05 20:01:27.879100'),
(31, '12.344.347-0', 'Mónica', 'Cordero Castillo', '+56 9 5551 1031', 'monica.cordero.1031@vecino-demo.cl', 'Av. Colo Colo 2140', 1, 7, 0, 0, 1, NULL, '2026-12-05 20:01:27.880500'),
(32, '12.344.484-1', 'Fernando', 'Acuña Vergara', '+56 9 5551 1032', 'fernando.acuna.1032@vecino-demo.cl', 'Calle 18 de Septiembre 1420', 1, 7, 0, 0, 1, NULL, '2026-12-05 20:01:27.881872'),
(33, '12.344.621-6', 'Isabel', 'Guerra Morales', '+56 9 5551 1033', 'isabel.guerra.1033@vecino-demo.cl', 'Pasaje Arauco 685', 1, 7, 0, 0, 1, NULL, '2026-12-05 20:01:27.883278'),
(34, '12.344.758-1', 'Sergio', 'Carrasco Ibáñez', '+56 9 5551 1034', 'sergio.carrasco.1034@vecino-demo.cl', 'Calle Pedro Pablo Muñoz 2315', 1, 7, 0, 0, 1, NULL, '2026-12-05 20:01:27.884624'),
(35, '12.344.895-2', 'Yolanda', 'Poblete Ramos', '+56 9 5551 1035', 'yolanda.poblete.1035@vecino-demo.cl', 'Pasaje El Arrayán 390', 1, 7, 0, 0, 1, NULL, '2026-12-05 20:01:27.886104'),
(36, '12.345.032-9', 'Alejandro', 'Vidal Montecinos', '+56 9 5551 1036', 'alejandro.vidal.1036@vecino-demo.cl', 'Av. Panorámica 4120', 1, 8, 0, 0, 1, NULL, '2026-12-05 20:01:27.887538'),
(37, '12.345.169-4', 'Beatriz', 'Ortiz Henríquez', '+56 9 5551 1037', 'beatriz.ortiz.1037@vecino-demo.cl', 'Calle Las Lilas 1580', 1, 8, 0, 0, 1, NULL, '2026-12-05 20:01:27.888898'),
(38, '12.345.306-9', 'Eduardo', 'Romero Bustamante', '+56 9 5551 1038', 'eduardo.romero.1038@vecino-demo.cl', 'Pasaje Valle del Elqui 745', 1, 8, 0, 0, 1, NULL, '2026-12-05 20:01:27.890336'),
(39, '12.345.443-K', 'Karina', 'Medina Sandoval', '+56 9 5551 1039', 'karina.medina.1039@vecino-demo.cl', 'Calle Araucaria 3290', 1, 8, 0, 0, 1, NULL, '2026-12-05 20:01:27.891718'),
(40, '12.345.580-0', 'Óscar', 'Yáñez Cabrera', '+56 9 5551 1040', 'oscar.yanez.1040@vecino-demo.cl', 'Av. Arauco Oriente 4410', 1, 8, 0, 0, 1, NULL, '2026-12-05 20:01:27.893151');

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`);

--
-- Filtros para la tabla `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`);

--
-- Filtros para la tabla `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  ADD CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Filtros para la tabla `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Filtros para la tabla `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Filtros para la tabla `sgr_actividad`
--
ALTER TABLE `sgr_actividad`
  ADD CONSTRAINT `sgr_actividad_funcionario_autor_id_20a7106e_fk_sgr_funci` FOREIGN KEY (`funcionario_autor_id`) REFERENCES `sgr_funcionario` (`id`),
  ADD CONSTRAINT `sgr_actividad_hito_id_37cb9844_fk_sgr_hito_id` FOREIGN KEY (`hito_id`) REFERENCES `sgr_hito` (`id`),
  ADD CONSTRAINT `sgr_actividad_junta_solicitante_id_60122913_fk_sgr_junta` FOREIGN KEY (`junta_solicitante_id`) REFERENCES `sgr_juntavecinos` (`id`),
  ADD CONSTRAINT `sgr_actividad_meta_asignada_id_7c42c822_fk_sgr_asignacionmeta_id` FOREIGN KEY (`meta_asignada_id`) REFERENCES `sgr_asignacionmeta` (`id`),
  ADD CONSTRAINT `sgr_actividad_responsable_tubo_id_d7ec4855_fk_sgr_funcionario_id` FOREIGN KEY (`responsable_tubo_id`) REFERENCES `sgr_funcionario` (`id`),
  ADD CONSTRAINT `sgr_actividad_territorio_id_2f93cfcc_fk_sgr_territorio_id` FOREIGN KEY (`territorio_id`) REFERENCES `sgr_territorio` (`id`),
  ADD CONSTRAINT `sgr_actividad_vecino_solicitante_id_0f641294_fk_sgr_vecino_id` FOREIGN KEY (`vecino_solicitante_id`) REFERENCES `sgr_vecino` (`id`),
  ADD CONSTRAINT `sgr_actividad_verificado_por_id_97b52e9c_fk_sgr_funcionario_id` FOREIGN KEY (`verificado_por_id`) REFERENCES `sgr_funcionario` (`id`);

--
-- Filtros para la tabla `sgr_asignacionmeta`
--
ALTER TABLE `sgr_asignacionmeta`
  ADD CONSTRAINT `sgr_asignacionmeta_funcionario_id_3b71df34_fk_sgr_funcionario_id` FOREIGN KEY (`funcionario_id`) REFERENCES `sgr_funcionario` (`id`),
  ADD CONSTRAINT `sgr_asignacionmeta_meta_id_c1c54843_fk_sgr_meta_id` FOREIGN KEY (`meta_id`) REFERENCES `sgr_meta` (`id`),
  ADD CONSTRAINT `sgr_asignacionmeta_trimestre_id_d90b48c6_fk_sgr_trimestre_id` FOREIGN KEY (`trimestre_id`) REFERENCES `sgr_trimestre` (`id`);

--
-- Filtros para la tabla `sgr_bitacoraauditoria`
--
ALTER TABLE `sgr_bitacoraauditoria`
  ADD CONSTRAINT `sgr_bitacoraauditoria_usuario_id_9ef3991c_fk_sgr_funcionario_id` FOREIGN KEY (`usuario_id`) REFERENCES `sgr_funcionario` (`id`);

--
-- Filtros para la tabla `sgr_evidencia`
--
ALTER TABLE `sgr_evidencia`
  ADD CONSTRAINT `sgr_evidencia_actividad_id_567d1af1_fk_sgr_actividad_id` FOREIGN KEY (`actividad_id`) REFERENCES `sgr_actividad` (`id`),
  ADD CONSTRAINT `sgr_evidencia_autor_id_ca9f0657_fk_sgr_funcionario_id` FOREIGN KEY (`autor_id`) REFERENCES `sgr_funcionario` (`id`);

--
-- Filtros para la tabla `sgr_funcionario`
--
ALTER TABLE `sgr_funcionario`
  ADD CONSTRAINT `sgr_funcionario_cargo_id_b28525e9_fk_sgr_cargo_id` FOREIGN KEY (`cargo_id`) REFERENCES `sgr_cargo` (`id`),
  ADD CONSTRAINT `sgr_funcionario_delegacion_id_27871d4a_fk_sgr_delegacion_id` FOREIGN KEY (`delegacion_id`) REFERENCES `sgr_delegacion` (`id`),
  ADD CONSTRAINT `sgr_funcionario_user_id_3f7966bb_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Filtros para la tabla `sgr_funcionario_roles`
--
ALTER TABLE `sgr_funcionario_roles`
  ADD CONSTRAINT `sgr_funcionario_role_funcionario_id_1ec4476d_fk_sgr_funci` FOREIGN KEY (`funcionario_id`) REFERENCES `sgr_funcionario` (`id`),
  ADD CONSTRAINT `sgr_funcionario_roles_rol_id_c722402e_fk_sgr_rol_id` FOREIGN KEY (`rol_id`) REFERENCES `sgr_rol` (`id`);

--
-- Filtros para la tabla `sgr_gestionsocial`
--
ALTER TABLE `sgr_gestionsocial`
  ADD CONSTRAINT `sgr_gestionsocial_asistente_social_id_9ad4f2bb_fk_sgr_funci` FOREIGN KEY (`asistente_social_id`) REFERENCES `sgr_funcionario` (`id`),
  ADD CONSTRAINT `sgr_gestionsocial_territorio_id_74addfb0_fk_sgr_territorio_id` FOREIGN KEY (`territorio_id`) REFERENCES `sgr_territorio` (`id`),
  ADD CONSTRAINT `sgr_gestionsocial_vecino_id_a2e1c658_fk_sgr_vecino_id` FOREIGN KEY (`vecino_id`) REFERENCES `sgr_vecino` (`id`);

--
-- Filtros para la tabla `sgr_historialtubo`
--
ALTER TABLE `sgr_historialtubo`
  ADD CONSTRAINT `sgr_historialtubo_actividad_id_54676b73_fk_sgr_actividad_id` FOREIGN KEY (`actividad_id`) REFERENCES `sgr_actividad` (`id`),
  ADD CONSTRAINT `sgr_historialtubo_autor_id_9024a6f3_fk_sgr_funcionario_id` FOREIGN KEY (`autor_id`) REFERENCES `sgr_funcionario` (`id`),
  ADD CONSTRAINT `sgr_historialtubo_carta_id_1b5f01ef_fk_sgr_tubocarta_id` FOREIGN KEY (`carta_id`) REFERENCES `sgr_tubocarta` (`id`),
  ADD CONSTRAINT `sgr_historialtubo_responsable_anterior_b587ef84_fk_sgr_funci` FOREIGN KEY (`responsable_anterior_id`) REFERENCES `sgr_funcionario` (`id`),
  ADD CONSTRAINT `sgr_historialtubo_responsable_nuevo_id_7787522f_fk_sgr_funci` FOREIGN KEY (`responsable_nuevo_id`) REFERENCES `sgr_funcionario` (`id`);

--
-- Filtros para la tabla `sgr_hito`
--
ALTER TABLE `sgr_hito`
  ADD CONSTRAINT `sgr_hito_delegacion_id_4ec4639f_fk_sgr_delegacion_id` FOREIGN KEY (`delegacion_id`) REFERENCES `sgr_delegacion` (`id`),
  ADD CONSTRAINT `sgr_hito_territorio_id_7f156bae_fk_sgr_territorio_id` FOREIGN KEY (`territorio_id`) REFERENCES `sgr_territorio` (`id`);

--
-- Filtros para la tabla `sgr_hito_responsables`
--
ALTER TABLE `sgr_hito_responsables`
  ADD CONSTRAINT `sgr_hito_responsable_funcionario_id_7a775d0e_fk_sgr_funci` FOREIGN KEY (`funcionario_id`) REFERENCES `sgr_funcionario` (`id`),
  ADD CONSTRAINT `sgr_hito_responsables_hito_id_9db4dd81_fk_sgr_hito_id` FOREIGN KEY (`hito_id`) REFERENCES `sgr_hito` (`id`);

--
-- Filtros para la tabla `sgr_juntavecinos`
--
ALTER TABLE `sgr_juntavecinos`
  ADD CONSTRAINT `sgr_juntavecinos_delegacion_id_b617335f_fk_sgr_delegacion_id` FOREIGN KEY (`delegacion_id`) REFERENCES `sgr_delegacion` (`id`),
  ADD CONSTRAINT `sgr_juntavecinos_territorio_id_d769439a_fk_sgr_territorio_id` FOREIGN KEY (`territorio_id`) REFERENCES `sgr_territorio` (`id`);

--
-- Filtros para la tabla `sgr_participacionjunta`
--
ALTER TABLE `sgr_participacionjunta`
  ADD CONSTRAINT `sgr_participacionjunta_junta_id_2d4e8451_fk_sgr_juntavecinos_id` FOREIGN KEY (`junta_id`) REFERENCES `sgr_juntavecinos` (`id`),
  ADD CONSTRAINT `sgr_participacionjunta_vecino_id_a941a534_fk_sgr_vecino_id` FOREIGN KEY (`vecino_id`) REFERENCES `sgr_vecino` (`id`);

--
-- Filtros para la tabla `sgr_subtipoatencion`
--
ALTER TABLE `sgr_subtipoatencion`
  ADD CONSTRAINT `sgr_subtipoatencion_tipo_atencion_id_24dd2cf2_fk_sgr_tipoa` FOREIGN KEY (`tipo_atencion_id`) REFERENCES `sgr_tipoatencion` (`id`);

--
-- Filtros para la tabla `sgr_territorio`
--
ALTER TABLE `sgr_territorio`
  ADD CONSTRAINT `sgr_territorio_delegacion_id_c02118d8_fk_sgr_delegacion_id` FOREIGN KEY (`delegacion_id`) REFERENCES `sgr_delegacion` (`id`);

--
-- Filtros para la tabla `sgr_tubocarta`
--
ALTER TABLE `sgr_tubocarta`
  ADD CONSTRAINT `sgr_tubocarta_delegacion_id_3e83f977_fk_sgr_delegacion_id` FOREIGN KEY (`delegacion_id`) REFERENCES `sgr_delegacion` (`id`),
  ADD CONSTRAINT `sgr_tubocarta_responsable_seguimie_adec4d5f_fk_sgr_funci` FOREIGN KEY (`responsable_seguimiento_id`) REFERENCES `sgr_funcionario` (`id`);

--
-- Filtros para la tabla `sgr_vecino`
--
ALTER TABLE `sgr_vecino`
  ADD CONSTRAINT `sgr_vecino_territorio_id_8f62e27c_fk_sgr_territorio_id` FOREIGN KEY (`territorio_id`) REFERENCES `sgr_territorio` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
