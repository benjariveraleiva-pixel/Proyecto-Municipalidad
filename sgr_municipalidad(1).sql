-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1:3306
-- Tiempo de generación: 28-11-2026 a las 15:10:13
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
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `auth_user`
--

INSERT INTO `auth_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`) VALUES
(1, 'pbkdf2_sha256$1500000$11arbgGT9mpKetsiowJR16$r/8RRA58gbs72ufbN21O+baWAe10j7h92yIXK1+dv08=', '2026-11-21 03:41:06.447196', 1, 'admin_sgr', 'Administrador', 'SGR', 'admin@laserena.cl', 1, 1, '2026-11-13 00:20:00.550703'),
(2, 'pbkdf2_sha256$1500000$54mt9DvoJxuKf5IXbn0ZLq$Z3TzymzHFn+oX1MRwsfRKrWehzSDCJkpv5UtBrvj7W0=', '2026-11-25 19:04:12.608282', 0, 'Said', 'Said', 'Slaibe', 'saidslaibe27@gmail.com', 0, 1, '2026-11-13 00:27:52.893507'),
(3, 'pbkdf2_sha256$1500000$sdNPejKAfOF4fHhdjMoaVj$y5szhCuZ9VesvS/uFafsOqEiHChCFKEXwRjN4gjLVpk=', '2026-11-16 14:53:52.611005', 0, 'Benjamin', 'Benjamin', 'Plaza', 'benjariveraleiva@gmail.com', 0, 0, '2026-11-16 14:52:54.235551'),
(5, 'pbkdf2_sha256$1500000$g6zOVOM2NX6sEYfqPFvykB$gctcnWVCJ7Uuw4+LGast0onDokca2ylD/Z60KjNR6wE=', '2026-11-28 15:03:51.802251', 0, 'Lucia', 'Lucia', 'Leiva', 'sipo75577@gmail.com', 0, 1, '2026-11-23 15:44:21.343913'),
(6, 'pbkdf2_sha256$1500000$FnXPLvntJW042ARaz6sqWg$9bu8/gAmI+hcVVV/z+v/l3fESFhKQqrGw8wlf/YCE4Y=', '2026-11-28 15:06:20.027762', 0, 'Marc', 'Marc', 'Marquez', 'ruso11332@gmail.com', 0, 1, '2026-11-23 15:49:12.700415'),
(7, 'pbkdf2_sha256$1500000$0COmCAviH4nk4eHsE2IR1R$61owpO6LGa6kTXlJen6es981ejcm4sYZJvMueLHGQMg=', '2026-11-28 14:57:07.908976', 0, 'Thedoctor', 'Valentino', 'Rossi', 'saidslaibe1425@gmail.com', 0, 1, '2026-11-28 14:56:08.364360');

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

--
-- Volcado de datos para la tabla `django_admin_log`
--

INSERT INTO `django_admin_log` (`id`, `action_time`, `object_id`, `object_repr`, `action_flag`, `change_message`, `content_type_id`, `user_id`) VALUES
(1, '2026-11-16 15:07:13.243118', '1', 'MT-001 · Atwncion Telefonica', 1, '[{\"added\": {}}]', 18, 1);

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
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
(23, 'sgr', '0005_actividad_entidad_reparacion_and_more', '2026-11-26 18:30:45.020596');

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
(1, 'AC-0001', '2026-11-16 15:13:30.290183', '2026-11-16', 'Gestion de Calles', 'Solicitud de beca', 'EXTERNO', 'Jorge Cortés', '20004658-7', '+56912345678', 1, 'Transito', '2026-11-30', 'CERRADO', 'listo', '2026-11-16', 'APROBADA_PONDERA', 'Aprobado', '2026-11-16 15:14:38.813661', 1, 2, 2, 2, 1, 1, NULL, '', 1, NULL, NULL, NULL, NULL, NULL, '', '', '', '', 'VECINO'),
(2, 'AC-0002', '2026-11-21 03:22:49.450168', '2026-11-23', 'Gestion de Calles 2', 'qwedsad', 'INTERNO', 'Norambuena', '13276670-3', '+56912345621', 1, 'Transito', '2026-11-27', 'CERRADO', '', '2026-11-21', 'APROBADA_PONDERA', 'listo', '2026-11-21 03:24:30.296977', 1, 2, 2, 2, NULL, 11, NULL, '', 1, NULL, NULL, NULL, NULL, NULL, '', '', '', '', 'VECINO'),
(3, 'AC-0003', '2026-11-21 03:25:49.078307', '2026-11-24', 'Gestion de Calles', 'adfsdafa', 'INTERNO', 'Norambuena', '13487367-1', '+56912345625', 0, 'Transito', '2026-11-26', 'CERRADO', '', '2026-11-21', 'APROBADA_PONDERA', '', '2026-11-21 03:26:42.764497', 1, 2, 2, 2, 1, 14, NULL, '', 1, NULL, NULL, NULL, NULL, NULL, '', '', '', '', 'VECINO'),
(4, 'AC-0004', '2026-11-23 14:56:23.429423', '2026-11-23', 'plaza la serena', 'decorar plaza de armas', 'EXTERNO', 'Norambuena', '13981506-8', '+56912345345', 1, 'actividades', '2026-11-27', 'VENCIDO', '', NULL, 'PENDIENTE', '', NULL, 1, 1, 3, NULL, 1, 28, NULL, '', 1, NULL, NULL, NULL, NULL, NULL, '', '', '', '', 'VECINO'),
(5, 'AC-0005', '2026-11-23 15:59:08.932446', '2026-11-23', 'Llamada a Jorge Cortés', 'Prueba de asignación y recalculo de avance de meta', 'EXTERNO', 'Jorge Cortés', '10014136-1', '+56990395968', 0, '', NULL, 'CERRADO', '', '2026-11-23', 'APROBADA_PONDERA', '', '2026-11-23 16:01:00.517323', 2, 5, 5, 2, NULL, 10, NULL, '', 1, NULL, NULL, NULL, NULL, NULL, '', '', '', '', 'VECINO'),
(6, 'AC-0006', '2026-11-25 19:09:34.308116', '2026-11-25', 'arreglo de calles', 'arreglar las calles', 'EXTERNO', 'Alex Diaz', '7314055-2', '+56981238123', 1, 'Transito', '2026-11-27', 'VENCIDO', '', NULL, 'PENDIENTE', '', NULL, 2, 2, 2, NULL, NULL, 15, 2, '', 1, NULL, NULL, NULL, NULL, NULL, '', '', '', '', 'VECINO');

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
(1, 30, 25.00, '2026-11-16 15:07:39.958712', '', 1, 2, 1, 1),
(2, 45, 24.50, '2026-11-23 15:56:39.818737', '', 1, 5, 2, 1);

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
  PRIMARY KEY (`id`),
  KEY `sgr_bitacoraauditoria_usuario_id_9ef3991c_fk_sgr_funcionario_id` (`usuario_id`)
) ENGINE=InnoDB AUTO_INCREMENT=53 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `sgr_bitacoraauditoria`
--

INSERT INTO `sgr_bitacoraauditoria` (`id`, `modulo`, `accion`, `detalle`, `fecha_hora`, `usuario_id`) VALUES
(1, 'Seguridad', 'Inicio de Sesión', 'Ingreso exitoso al SGR', '2026-11-13 00:25:47.763646', 1),
(2, 'Seguridad / Usuarios', 'Creación de Funcionario', 'Se registró al funcionario Said Slaibe (22.222.222-2) en estado PENDIENTE.', '2026-11-13 00:27:59.413292', 1),
(3, 'Seguridad', 'Envío Código Recuperación', 'Se envió código de verificación al correo saidslaibe27@gmail.com.', '2026-11-16 14:49:48.000138', 2),
(4, 'Seguridad', 'Contraseña Restablecida por Código', 'El usuario restableció su contraseña exitosamente mediante código de correo.', '2026-11-16 14:51:06.268905', 2),
(5, 'Seguridad', 'Inicio de Sesión', 'Ingreso exitoso al SGR', '2026-11-16 14:51:18.118188', 2),
(6, 'Seguridad / Usuarios', 'Creación de Funcionario', 'Se registró al funcionario Benjamin Plaza (33.333.333-3) en estado PENDIENTE.', '2026-11-16 14:52:58.866013', 2),
(7, 'Seguridad', 'Inicio de Sesión', 'Ingreso exitoso al SGR', '2026-11-16 14:53:52.602520', 3),
(8, 'Seguridad', 'Activación de Cuenta / Cambio de Clave', 'El funcionario estableció su contraseña definitiva y activó su cuenta.', '2026-11-16 14:54:21.478937', 3),
(9, 'Metas e Indicadores', 'Asignación de Meta', 'Meta MT-001 asignada a Said Slaibe (Obj: 30, Pond: 25%).', '2026-11-16 15:07:39.962506', 1),
(10, 'Seguridad', 'Inicio de Sesión', 'Ingreso exitoso al SGR', '2026-11-16 15:09:12.276194', 2),
(11, 'Actividades', 'Registro de Actividad', 'Se registró la actividad AC-0001 asociada a la meta MT-001', '2026-11-16 15:13:30.325753', 2),
(12, 'Verificación', 'Dictamen: Aprobada y Pondera', 'Actividad AC-0001 pasó de \'Pendiente de Revisión\' a \'Aprobada y Pondera\'. Obs: Aprobado', '2026-11-16 15:14:38.819592', 2),
(13, 'Seguridad', 'Inicio de Sesión', 'Ingreso exitoso al SGR', '2026-11-16 21:32:56.393313', 1),
(14, 'Seguridad', 'Inicio de Sesión', 'Ingreso exitoso al SGR', '2026-11-21 03:16:52.134565', 2),
(15, 'Tubo de Compromisos', 'Ingreso al Tubo', 'Se ingresó compromiso AC-0002 al tubo.', '2026-11-21 03:22:49.458613', 2),
(16, 'Verificación', 'Dictamen: Aprobada y Pondera', 'Actividad AC-0002 pasó de \'Pendiente de Revisión\' a \'Aprobada y Pondera\'. Actividad cerrada automáticamente. Obs: listo', '2026-11-21 03:24:30.327657', 2),
(17, 'Actividades', 'Registro de Actividad', 'Se registró la actividad AC-0003 asociada a la meta MT-001', '2026-11-21 03:25:49.093849', 2),
(18, 'Verificación', 'Dictamen: Aprobada y Pondera', 'Actividad AC-0003 pasó de \'Pendiente de Revisión\' a \'Aprobada y Pondera\'. Actividad cerrada automáticamente. Obs: Sin observaciones', '2026-11-21 03:26:42.768474', 2),
(19, 'Seguridad', 'Inicio de Sesión', 'Ingreso exitoso al SGR', '2026-11-21 03:41:06.441025', 1),
(20, 'Actividades', 'Registro de Actividad', 'Se registró la actividad AC-0004 asociada a la meta MT-001', '2026-11-23 14:56:23.480178', 1),
(21, 'Seguridad / Usuarios', 'Creación de Funcionario', 'Se registró al funcionario Lucia Leiva (11787147-9) en estado PENDIENTE.', '2026-11-23 15:41:33.134194', 1),
(22, 'Admin SGR / Usuarios del Sistema', 'Editar Usuario', 'Se actualizó el registro #4: Lucia', '2026-11-23 15:42:18.245324', 1),
(23, 'Admin SGR / Usuarios del Sistema', 'Eliminar Usuario', 'Se eliminó el registro #4: Lucia', '2026-11-23 15:43:26.185701', 1),
(24, 'Seguridad / Usuarios', 'Creación de Funcionario', 'Se registró al funcionario Lucia Leiva (9.276.892-9) en estado PENDIENTE.', '2026-11-23 15:44:27.085492', 1),
(25, 'Seguridad', 'Inicio de Sesión', 'Ingreso exitoso al SGR', '2026-11-23 15:45:34.313666', 5),
(26, 'Seguridad', 'Activación de Cuenta / Cambio de Clave', 'El funcionario estableció su contraseña definitiva y activó su cuenta.', '2026-11-23 15:45:56.987460', 5),
(27, 'Seguridad', 'Inicio de Sesión', 'Ingreso exitoso al SGR', '2026-11-23 15:47:10.397231', 2),
(28, 'Seguridad / Usuarios', 'Creación de Funcionario', 'Se registró al funcionario Marc Marquez (19630769-9) en estado PENDIENTE.', '2026-11-23 15:49:18.377885', 2),
(29, 'Seguridad', 'Inicio de Sesión', 'Ingreso exitoso al SGR', '2026-11-23 15:50:40.751393', 6),
(30, 'Seguridad', 'Activación de Cuenta / Cambio de Clave', 'El funcionario estableció su contraseña definitiva y activó su cuenta.', '2026-11-23 15:50:58.636652', 6),
(31, 'Seguridad', 'Inicio de Sesión', 'Ingreso exitoso al SGR', '2026-11-23 15:51:36.059300', 2),
(32, 'Admin SGR / Funcionarios', 'Editar Funcionario', 'Se actualizó el registro #3: Benjamin Plaza - Delegado Municipal (Compañías)', '2026-11-23 15:52:44.355109', 2),
(33, 'Admin SGR / Catálogo de Metas', 'Crear Meta', 'Se creó el registro: MT-002 · Atención Telefónica y presencial', '2026-11-23 15:55:54.832252', 2),
(34, 'Metas e Indicadores', 'Asignación de Meta', 'Meta MT-002 asignada a Lucia Leiva (Obj: 45, Pond: 24.5%).', '2026-11-23 15:56:39.895660', 2),
(35, 'Seguridad', 'Inicio de Sesión', 'Ingreso exitoso al SGR', '2026-11-23 15:57:24.537555', 5),
(36, 'Actividades', 'Registro de Actividad', 'Se registró la actividad AC-0005 asociada a la meta MT-002', '2026-11-23 15:59:08.939949', 5),
(37, 'Seguridad', 'Inicio de Sesión', 'Ingreso exitoso al SGR', '2026-11-23 16:00:32.505718', 2),
(38, 'Verificación', 'Dictamen: Aprobada y Pondera', 'Actividad AC-0005 pasó de \'Pendiente de Revisión\' a \'Aprobada y Pondera\'. Actividad cerrada automáticamente. Obs: Sin observaciones', '2026-11-23 16:01:00.522294', 2),
(39, 'Seguridad', 'Inicio de Sesión', 'Ingreso exitoso al SGR', '2026-11-23 16:01:20.329508', 5),
(40, 'Seguridad', 'Inicio de Sesión', 'Ingreso exitoso al SGR', '2026-11-23 16:07:10.488416', 2),
(41, 'Seguridad', 'Envío Código Recuperación', 'Se envió código de verificación al correo saidslaibe27@gmail.com.', '2026-11-23 20:59:38.337118', 2),
(42, 'Seguridad', 'Contraseña Restablecida por Código', 'El usuario restableció su contraseña exitosamente mediante código de correo.', '2026-11-23 21:00:33.371263', 2),
(43, 'Seguridad', 'Inicio de Sesión', 'Ingreso exitoso al SGR', '2026-11-23 21:24:59.001788', 2),
(44, 'Seguridad', 'Inicio de Sesión', 'Ingreso exitoso al SGR', '2026-11-25 19:04:12.585993', 2),
(45, 'Vecinos', 'Registro Rápido de Vecino', 'Se registró al vecino Alex Diaz (RUT: 7314055-2) desde el formulario de actividades.', '2026-11-25 19:07:54.752429', 2),
(46, 'Actividades', 'Registro de Actividad', 'Se registró la actividad AC-0006 asociada a la meta MT-002', '2026-11-25 19:09:34.374099', 2),
(47, 'Seguridad / Usuarios', 'Edición de Funcionario', 'Se actualizaron datos/roles de Benjamin Plaza (33.333.333-3). Estado: Inactivo.', '2026-11-28 14:53:32.821440', 2),
(48, 'Seguridad / Usuarios', 'Creación de Funcionario', 'Se registró al funcionario Valentino Rossi (11236121-9) en estado PENDIENTE.', '2026-11-28 14:56:15.244841', 2),
(49, 'Seguridad', 'Inicio de Sesión', 'Ingreso exitoso al SGR', '2026-11-28 14:57:07.901122', 7),
(50, 'Seguridad', 'Activación de Cuenta / Cambio de Clave', 'El funcionario estableció su contraseña definitiva y activó su cuenta.', '2026-11-28 14:57:20.667666', 7),
(51, 'Seguridad', 'Inicio de Sesión', 'Ingreso exitoso al SGR', '2026-11-28 15:03:51.793594', 5),
(52, 'Seguridad', 'Inicio de Sesión', 'Ingreso exitoso al SGR', '2026-11-28 15:06:20.018737', 6);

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
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `sgr_cargo`
--

INSERT INTO `sgr_cargo` (`id`, `codigo`, `nombre`, `descripcion`, `activo`) VALUES
(1, 'CAR-001', 'Administrador Municipal SGR', 'Administración general de parámetros, usuarios, periodos trimestrales y supervisión global del sistema.', 1),
(2, 'CAR-002', 'Delegado Municipal', 'Representante directo de la alcaldía en el territorio, puente con la comunidad y supervisor de la gestión de la delegación.', 1),
(3, 'CAR-003', 'Gestor Social', 'Trabajador(a) Social responsable de atención de casos, visitas domiciliarias, informes sociales y acciones comunitarias.', 1),
(4, 'CAR-004', 'Apoyo Administrativo', 'Gestión documental, atención ciudadana, agenda del delegado, registro de atenciones SGR y logística de la delegación.', 1),
(5, 'CAR-005', 'Encargado de Organizaciones Comunitarias', 'Responsable del registro OROC, asesoría y articulación con Juntas de Vecinos y organizaciones bajo leyes 19.418 y 20.500.', 1),
(6, 'CAR-006', 'Gestor de Compras y Proyectos', 'Tramitación de requerimientos de adquisiciones de bienes y servicios y control del Plan Anual de Compras.', 1),
(7, 'CAR-007', 'Encargado de Gestión y Planificación', 'Monitoreo de rendimiento mediante indicadores SGR, coordinación interna y apoyo en informes estratégicos para jefatura.', 1),
(8, 'CAR-008', 'Coordinador de Servicios Comunitarios', 'Coordinación de operativos de limpieza, desmalezado, aseo y ornato, educación ambiental y cuadrillas operativas.', 1),
(9, 'CAR-009', 'Verificador de Gestión SGR', 'Revisión de actividades y evidencias, solicitud de antecedentes y dictamen de ponderación de metas.', 1);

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
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `sgr_delegacion`
--

INSERT INTO `sgr_delegacion` (`id`, `codigo`, `nombre`, `direccion`, `activa`, `fecha_creacion`) VALUES
(1, 'DEL-001', 'Compañías', 'Av. Argentina 2050, Las Compañías', 1, '2026-11-13 00:20:01.549703'),
(2, 'DEL-002', 'La Antena', 'Av. 18 de Septiembre 2345, La Antena', 1, '2026-11-13 00:37:42.695199'),
(3, 'DEL-003', 'La Pampa', 'Av. Balmaceda 4150, La Pampa', 1, '2026-11-13 00:37:42.719437'),
(4, 'DEL-004', 'Avenida del Mar', 'Av. del Mar 2500, Sector Costero', 1, '2026-11-13 00:37:42.745334'),
(5, 'DEL-005', 'Rural', 'Ruta D-41 Km 12, Sector Rural', 1, '2026-11-13 00:37:42.773370'),
(6, 'DEL-006', 'Centro', 'Arturo Prat 451, Casco Histórico', 1, '2026-11-13 00:37:42.811269');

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
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo` (`codigo`),
  KEY `sgr_evidencia_actividad_id_567d1af1_fk_sgr_actividad_id` (`actividad_id`),
  KEY `sgr_evidencia_autor_id_ca9f0657_fk_sgr_funcionario_id` (`autor_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `sgr_evidencia`
--

INSERT INTO `sgr_evidencia` (`id`, `codigo`, `archivo`, `tipo_archivo`, `fecha_carga`, `observacion`, `actividad_id`, `autor_id`, `etapa`) VALUES
(1, 'EV-AC-0001-01', 'evidencias/2026/11/Captura_de_pantalla_2026-11-12_212829.png', 'Fotografía / Documento', '2026-11-16 15:13:30.320884', 'Evidencia inicial', 1, 2, 'PROBLEMA'),
(2, 'EV-AC-0003-01', 'evidencias/2026/11/U.jpg', 'Fotografía / Documento', '2026-11-21 03:25:49.088326', 'foto', 3, 2, 'PROBLEMA'),
(3, 'EV-AC-0004-01', 'evidencias/2026/11/Eva_Sumativa_2.pdf', 'Fotografía / Documento', '2026-11-23 14:56:23.474910', 'evaluacion', 4, 1, 'PROBLEMA'),
(4, 'EV-AC-0006-01', 'evidencias/2026/11/Carta-1-60-vert.docx', 'Fotografía / Documento', '2026-11-25 19:09:34.366691', 'foto de la calle', 6, 2, 'PROBLEMA');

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

INSERT INTO `sgr_funcionario` (`id`, `rut`, `nombres`, `apellidos`, `correo`, `telefono`, `estado`, `debe_cambiar_clave`, `intentos_fallidos`, `bloqueado_hasta`, `ultimo_acceso`, `cargo_id`, `delegacion_id`, `user_id`, `codigo_expiracion`, `codigo_recuperacion`) VALUES
(1, '11.111.111-1', 'Administrador', 'General SGR', 'admin@laserena.cl', '', 'ACTIVO', 0, 0, NULL, '2026-11-21 03:41:06.438290', 1, 1, 1, NULL, NULL),
(2, '22.222.222-2', 'Said', 'Slaibe', 'saidslaibe27@gmail.com', '+56 9 12345678', 'ACTIVO', 0, 0, NULL, '2026-11-25 19:04:12.581316', 1, 1, 2, NULL, NULL),
(3, '33.333.333-3', 'Benjamin', 'Plaza', 'benjariveraleiva@gmail.com', '12324234', 'INACTIVO', 0, 2, NULL, '2026-11-16 14:53:00.000000', 2, 1, 3, NULL, NULL),
(5, '9.276.892-9', 'Lucia', 'Leiva', 'sipo75577@gmail.com', '+56940314802', 'ACTIVO', 0, 0, NULL, '2026-11-28 15:03:51.785631', 3, 6, 5, NULL, NULL),
(6, '19630769-9', 'Marc', 'Marquez', 'ruso11332@gmail.com', '+56973530668', 'ACTIVO', 0, 0, NULL, '2026-11-28 15:06:20.013452', 8, 4, 6, NULL, NULL),
(7, '11236121-9', 'Valentino', 'Rossi', 'saidslaibe1425@gmail.com', '+56957738321', 'ACTIVO', 0, 0, NULL, '2026-11-28 14:57:07.896392', 4, 6, 7, NULL, NULL);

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
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `sgr_funcionario_roles`
--

INSERT INTO `sgr_funcionario_roles` (`id`, `funcionario_id`, `rol_id`) VALUES
(1, 1, 1),
(2, 2, 1),
(3, 3, 2),
(5, 5, 3),
(6, 6, 4),
(7, 7, 2);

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `sgr_historialtubo`
--

INSERT INTO `sgr_historialtubo` (`id`, `estado_anterior`, `estado_nuevo`, `motivo_observacion`, `fecha`, `actividad_id`, `autor_id`, `responsable_anterior_id`, `responsable_nuevo_id`, `carta_id`) VALUES
(1, 'PENDIENTE', 'EN_PROCESO', 'Se deriva a área', '2026-11-16 15:13:57.533315', 1, 2, 2, 2, NULL),
(2, 'EN_PROCESO', 'REALIZADO', 'listo', '2026-11-16 15:15:38.747667', 1, 2, 2, 2, NULL),
(3, 'REALIZADO', 'CERRADO', 'listo', '2026-11-16 15:15:46.371362', 1, 2, 2, 2, NULL),
(4, 'PENDIENTE', 'CERRADO', 'Cierre automático al aprobar y ponderar actividad. listo', '2026-11-21 03:24:30.303681', 2, 2, 2, 2, NULL);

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
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `sgr_hito`
--

INSERT INTO `sgr_hito` (`id`, `codigo`, `nombre`, `descripcion`, `periodicidad`, `fecha_inicio`, `fecha_termino`, `estado`, `delegacion_id`, `territorio_id`) VALUES
(1, 'HT-0001', 'Reparto Regalos', '', 'Anual', '2026-10-01', '2026-12-24', 'PLANIFICADO', 1, 1);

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
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `sgr_hito_responsables`
--

INSERT INTO `sgr_hito_responsables` (`id`, `hito_id`, `funcionario_id`) VALUES
(1, 1, 2);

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `sgr_meta`
--

INSERT INTO `sgr_meta` (`id`, `codigo`, `nombre`, `descripcion`, `tipo`, `unidad_medida`, `requiere_evidencia`, `activa`) VALUES
(1, 'MT-001', 'Atwncion Telefonica', '', 'Operativa', 'Atenciones / Gestiones', 1, 1),
(2, 'MT-002', 'Atención Telefónica y presencial', 'Todas aquellas atenciones al público realizadas de manera presencial o virtual', 'Operativa', 'Atenciones / Gestiones', 0, 1);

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
(1, 'ROL-01', 'ADMIN', 'Acceso total', 1),
(2, 'ROL-02', 'DELEGADO', 'Acceso al tubo de su delegación, asignación de responsables y supervisión.', 1),
(3, 'ROL-03', 'FUNCIONARIO', 'Registro de actividades propias y consulta del tubo de su delegación.', 1),
(4, 'ROL-04', 'VERIFICADOR', 'Revisión de actividades, validación de evidencias y ponderación.', 1);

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `sgr_territorio`
--

INSERT INTO `sgr_territorio` (`id`, `codigo`, `nombre`, `descripcion`, `activo`, `delegacion_id`) VALUES
(1, 'TER-001', 'Las Compañías Centro', '', 1, 1),
(2, 'TER-002', 'Compañía Baja', 'Sector territorial perteneciente a la Delegación Compañías', 1, 1),
(3, 'TER-003', 'Compañía Alta', 'Sector territorial perteneciente a la Delegación Compañías', 1, 1),
(4, 'TER-004', 'El Olivar', 'Sector territorial perteneciente a la Delegación Compañías', 1, 1),
(5, 'TER-005', 'Villa Lambert', 'Sector territorial perteneciente a la Delegación Compañías', 1, 1),
(6, 'TER-006', 'La Antena', 'Sector territorial perteneciente a la Delegación La Antena', 1, 2),
(7, 'TER-007', 'La Florida', 'Sector territorial perteneciente a la Delegación La Antena', 1, 2),
(8, 'TER-008', 'Coll', 'Sector territorial perteneciente a la Delegación La Antena', 1, 2),
(9, 'TER-009', 'Juan XXIII', 'Sector territorial perteneciente a la Delegación La Antena', 1, 2),
(10, 'TER-010', 'La Pampa', 'Sector territorial perteneciente a la Delegación La Pampa', 1, 3),
(11, 'TER-011', 'Vista Hermosa', 'Sector territorial perteneciente a la Delegación La Pampa', 1, 3),
(12, 'TER-012', 'San Joaquín', 'Sector territorial perteneciente a la Delegación La Pampa', 1, 3),
(13, 'TER-013', 'Colinas del Pino', 'Sector territorial perteneciente a la Delegación La Pampa', 1, 3),
(14, 'TER-014', 'Universitario', 'Sector territorial perteneciente a la Delegación La Pampa', 1, 3),
(15, 'TER-015', 'Avenida del Mar', 'Sector territorial perteneciente a la Delegación Avenida del Mar', 1, 4),
(16, 'TER-016', 'El Faro', 'Sector territorial perteneciente a la Delegación Avenida del Mar', 1, 4),
(17, 'TER-017', 'Peñuelas Norte', 'Sector territorial perteneciente a la Delegación Avenida del Mar', 1, 4),
(18, 'TER-018', 'Caleta San Pedro', 'Sector territorial perteneciente a la Delegación Avenida del Mar', 1, 4),
(19, 'TER-019', 'Puertas del Mar', 'Sector territorial perteneciente a la Delegación Avenida del Mar', 1, 4),
(20, 'TER-020', 'Algarrobito', 'Sector territorial perteneciente a la Delegación Rural', 1, 5),
(21, 'TER-021', 'Altovalsol', 'Sector territorial perteneciente a la Delegación Rural', 1, 5),
(22, 'TER-022', 'El Romero', 'Sector territorial perteneciente a la Delegación Rural', 1, 5),
(23, 'TER-023', 'Lambert', 'Sector territorial perteneciente a la Delegación Rural', 1, 5),
(24, 'TER-024', 'Cajón del Romero', 'Sector territorial perteneciente a la Delegación Rural', 1, 5),
(25, 'TER-025', 'Islón', 'Sector territorial perteneciente a la Delegación Rural', 1, 5),
(26, 'TER-026', 'Las Rojas', 'Sector territorial perteneciente a la Delegación Rural', 1, 5),
(27, 'TER-027', 'Quebrada de Talca', 'Sector territorial perteneciente a la Delegación Rural', 1, 5),
(28, 'TER-028', 'Casco Histórico', 'Sector territorial perteneciente a la Delegación Centro', 1, 6),
(29, 'TER-029', 'Centro Norte', 'Sector territorial perteneciente a la Delegación Centro', 1, 6),
(30, 'TER-030', 'Centro Sur', 'Sector territorial perteneciente a la Delegación Centro', 1, 6),
(31, 'TER-031', 'Santa Lucía', 'Sector territorial perteneciente a la Delegación Centro', 1, 6);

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
(1, 'TRI-2026-T4', 'Trimestre 4', 2026, 4, '2026-10-01', '2026-12-31', 'ABIERTO');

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
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo` (`codigo`),
  UNIQUE KEY `numero_carta` (`numero_carta`),
  KEY `sgr_tubocarta_delegacion_id_3e83f977_fk_sgr_delegacion_id` (`delegacion_id`),
  KEY `sgr_tubocarta_responsable_seguimie_adec4d5f_fk_sgr_funci` (`responsable_seguimiento_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
  PRIMARY KEY (`id`),
  UNIQUE KEY `rut` (`rut`),
  KEY `sgr_vecino_territorio_id_8f62e27c_fk_sgr_territorio_id` (`territorio_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `sgr_vecino`
--

INSERT INTO `sgr_vecino` (`id`, `rut`, `nombres`, `apellidos`, `telefono`, `correo`, `direccion`, `activo`, `territorio_id`) VALUES
(1, '10014136-1', 'Jorge', 'Cortés', '+56990395968', 'correo@mail.com', 'Jose Santiago Aldunate 1069', 1, 16),
(2, '7314055-2', 'Alex', 'Diaz', '+56981238123', '', '', 1, 15);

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
