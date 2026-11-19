-- Al finalizar el regreso de la validación taxonomica se deben modificar las referencias de TransformaTablaNombreCOL_#### a TransformaTablaNombreCOL en los siguientes procedimeintos:de la base de datos catalogocentralizado.
-- 01_ActualizaCambiosEnCatalogocentralizado
-- 02_ActualizaInfoAdicional

create table snibdtap.cortevalidacion20251103
select * from ValidacionesSCAT.cortevalidacion;

-- Se corre para ver si se tienen que modificar los campos de homonimos

select  max(char_length(nombreoriginallimpio)), max(char_length(homonimosfamilia)),max(char_length(homonimosgenero)),max(char_length(homonimosespecie)),max(char_length(homonimosinfraespecie)),
max(char_length(homonimosfamiliacatvalido)),max(char_length(homonimosgenerocatvalido)),max(char_length(homonimosespeciecatvalido)),max(char_length(homonimosinfraespeciecatvalido)) from ValidacionesSCAT.cortevalidacion

select max(char_length(catdiccespecieoriginal)) from ValidacionesSCAT.nombre2;

select distinct grupo from ValidacionesSCAT.cortevalidacion;


select distinct distribucionnom2010 from ValidacionesSCAT.nombre2;

select distinct taxonextinto from ValidacionesSCAT.cortevalidacion;

select distinct nivelprioridad from ValidacionesSCAT.nombre2;


-- generamos la tabla nombre de los registros validados
CREATE TABLE nombre_integracion2026.`nombre` (
  `llavenombre` varchar(32) NOT NULL DEFAULT '' COMMENT 'Clave generada por la CONABIO que identifica de manera única al nombre. Se asigna en el momento en que la taxonomía original se integra al SNIB.',
  `grupo` ENUM('','Anfibios','Aves','Bacterias','Chromistas','Hongos','Invertebrados','Mamíferos','NO DISPONIBLE','Peces','Plantas','Protozoos','Reptiles','Virus','Cromistas','Protozoarios','Lampreas','Cefalocordados') NOT NULL DEFAULT '' COMMENT 'Nombre utilizado para agrupar taxones con características biológicas generales similares asignado por la CONABIO.',
  `subgrupo` varchar(250) NOT NULL DEFAULT '' COMMENT 'Nombre utilizado para agrupar taxones con características biológicas similares asignado por la CONABIO; pueden incluir nombres genéricos o el nombre común de la especie.',
  `reinocat` varchar(50) NOT NULL DEFAULT '',
  `sistemaclasificacionreinocat` tinytext CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `divisionphylumcat` varchar(50) NOT NULL DEFAULT '',
  `sistemaclasificaciondivisionphylumcat` tinytext CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `clasecat` varchar(50) NOT NULL DEFAULT '',
  `sistemaclasificacionclasecat` tinytext CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `ordencat` varchar(50) NOT NULL DEFAULT '',
  `sistemaclasificacionordencat` tinytext CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `subordencat` varchar(50) NOT NULL DEFAULT '',
  `sistemaclasificacionsubordencat` tinytext CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `familiacat` varchar(50) NOT NULL DEFAULT '',
  `sistemaclasificacionfamiliacat` tinytext CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `estatusfamiliacat` varchar(20) NOT NULL DEFAULT '',
  `subfamiliacat` varchar(50) NOT NULL DEFAULT '',
  `sistemaclasificacionsubfamiliacat` tinytext CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `estatussubfamiliacat` varchar(20) NOT NULL DEFAULT '',
  `tribucat` varchar(50) NOT NULL DEFAULT '',
  `sistemaclasificaciontribucat` tinytext CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `estatustribucat` varchar(20) NOT NULL DEFAULT '',
  `generocat` varchar(50) NOT NULL DEFAULT '',
  `sistemaclasificaciongenerocat` tinytext CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `estatusgenerocat` varchar(20) NOT NULL DEFAULT '',
  `autoraniogenerocat` tinytext CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `subgenerocat` varchar(50) NOT NULL DEFAULT '',
  `sistemaclasificacionsubgenerocat` tinytext CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `autoraniosubgenerocat` tinytext CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `estatussubgenerocat` varchar(20) NOT NULL DEFAULT '',
  `epitetoespecificocat` varchar(50) NOT NULL DEFAULT '',
  `catdiccespeciecat` tinytext CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `estatusespeciecat` varchar(15) NOT NULL DEFAULT '',
  `autoranioespeciecat` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '',
  `categoriainfraespeciecat` varchar(50) NOT NULL DEFAULT '',
  `epitetoinfraespecificocat` varchar(50) NOT NULL DEFAULT '',
  `catdiccinfraespeciecat` tinytext CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `estatusinfraespeciecat` varchar(15) NOT NULL DEFAULT '',
  `autoranioinfraespeciecat` tinytext CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `categoriainfraespecie2cat` varchar(50) NOT NULL DEFAULT '',
  `epitetoinfraespecifico2cat` varchar(50) NOT NULL DEFAULT '',
  `catdiccinfraespecie2cat` tinytext CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `estatusinfraespecie2cat` varchar(15) NOT NULL DEFAULT '',
  `autoranioinfraespecie2cat` tinytext CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `idnombrecat` varchar(50) NOT NULL DEFAULT '',
  `cattaxcat` varchar(50) NOT NULL DEFAULT '',
  `catalogocat` varchar(50) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '',
  `comentarioscat` varchar(1024) NOT NULL COMMENT 'Indica detalle de la validación del nombre en el catalogo de nombres de la CONABIO.',
  `fuentecat` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '',
  `reinooriginal` varchar(100) NOT NULL COMMENT 'Nombre científico del reino en el que se ubica el ejemplar en este campo se presenta el dato proporcionado en las bases de datos originales.',
  `divisionphylumoriginal` varchar(100) NOT NULL COMMENT 'Nombre científico del phylum o división en el que se ubica el ejemplar en este campo se presenta el dato proporcionado en las bases de datos originales.',
  `claseoriginal` varchar(35) NOT NULL COMMENT 'Nombre científico de la clase en el que se ubica el ejemplar en este campo se presenta el dato proporcionado en las bases de datos originales.',
  `ordenoriginal` varchar(100) NOT NULL COMMENT 'Nombre científico del orden en el que se ubica el ejemplar en este campo se presenta el dato proporcionado en las bases de datos originales.',
  `autoranioordenoriginal` varchar(200) NOT NULL COMMENT 'Autor(es) y año de publicación del sistema de clasificación que respalda el nombre del orden proporcionado en las bases de datos originales.',
  `subordenoriginal` varchar(100) NOT NULL COMMENT 'Nombre científico del suborden en el que se ubica el ejemplar en este campo se presenta el dato proporcionado en las bases de datos originales.',
  `familiaoriginal` varchar(100) NOT NULL COMMENT 'Nombre científico de la familia en el que se ubica el ejemplar en este campo se presenta el dato proporcionado en las bases de datos originales.',
  `sistemaclasificacionfamiliaoriginal` varchar(255) NOT NULL COMMENT 'Autor(es) y año de publicación del catálogo de autoridad, listado o referencia del nombre de la familia proporcionada en las bases de datos originales.',
  `autoraniofamiliaoriginal` varchar(200) NOT NULL COMMENT 'Autor(es) y año de publicación del sistema de clasificación que respalda el nombre de la familia proporcionado en las bases de datos originales.',
  `subfamiliaoriginal` varchar(100) NOT NULL COMMENT 'Nombre científico de la subfamilia en la que se ubica el ejemplar en este campo se presenta el dato proporcionado en las bases de datos originales.',
  `tribuoriginal` varchar(100) NOT NULL COMMENT 'Nombre científico de la tribu en la que se ubica el ejemplar en este campo se presenta el dato proporcionado en las bases de datos originales.',
  `generooriginal` varchar(100) NOT NULL COMMENT 'Nombre científico del género en el que se ubica el ejemplar, en este campo se presenta el dato proporcionado en las bases de datos originales.',
  `catdiccgenerooriginal` varchar(150) NOT NULL COMMENT 'Autor(es) y año de publicación del catálogo de autoridad, listado o referencia del nombre del género proporcionado en las bases de datos originales.',
  `autoraniogenerooriginal` varchar(200) NOT NULL COMMENT 'Autor(es) y año de publicación del sistema de clasificación que respalda el nombre del género proporcionado en las bases de datos originales.',
  `estatusgenerooriginal` enum('','aceptado','NO APLICA','NO DISPONIBLE','no resuelto','sinónimo','válido') NOT NULL COMMENT 'Indica el estatus taxonómico del género proporcionado en las bases de datos originales.',
  `subgenerooriginal` varchar(50) NOT NULL COMMENT 'Nombre científico del subgénero en el que se ubica el ejemplar, en este campo se presenta el dato proporcionado en las bases de datos originales.',
  `epitetoespecificooriginal` varchar(100) NOT NULL COMMENT 'Nombre científico del epíteto específico en el que se ubica el ejemplar en este campo se presenta el dato proporcionado en las bases de datos originales.',
  `autoranioespecieoriginal` varchar(200) NOT NULL COMMENT 'Autor(es) y año de publicación del sistema de clasificación que respalda el nombre del epíteto específico proporcionado en las bases de datos originales.',
  `catdiccespecieoriginal` varchar(820) NOT NULL COMMENT 'Autor(es) y año de publicación del catálogo de autoridad, listado o referencia del nombre de la especie proporcionada en las bases de datos originales.',
  `estatusespecieoriginal` enum('','aceptado','NO APLICA','NO DISPONIBLE','no resuelto','sinónimo','válido') NOT NULL COMMENT 'Indica el estatus taxonómico del epíteto específico proporcionado en las bases de datos originales.',
  `categoriainfraespecieoriginal` varchar(20) NOT NULL COMMENT 'Nombre de la categoría taxonómica del epíteto infraespecífico proporcionado en las bases de datos originales.',
  `epitetoinfraespecificooriginal` varchar(100) NOT NULL COMMENT 'Nombre científico del epíteto infraespecífico en el que se ubica el ejemplar en este campo se presenta el dato proporcionado en las bases de datos originales.',
  `autoranioinfraespecieoriginal` varchar(200) NOT NULL COMMENT 'Autor(es) y año de publicación del sistema de clasificación que respalda el nombre del epíteto infraespecífico proporcionado en las bases de datos originales.',
  `catdiccinfraespecieoriginal` varchar(700) NOT NULL COMMENT 'Autor(es) y año de publicación del catálogo de autoridad, listado o referencia del nombre de la infraespecie proporcionada en las bases de datos originales.',
  `estatusinfraespecieoriginal` enum('','aceptado','NO APLICA','NO DISPONIBLE','no resuelto','sinónimo','válido') NOT NULL COMMENT 'Indica el estatus taxonómico del epíteto infraespecífico proporcionado en las bases de datos originales.',
  `categoriainfraespecieoriginal2` varchar(20) NOT NULL COMMENT 'Nombre de la categoría taxonómica del epíteto subinfraespecífico proporcionado en las bases de datos originales.',
  `epitetoinfraespecificooriginal2` varchar(100) NOT NULL DEFAULT '' COMMENT 'Nombre científico del epíteto subinfraespecífico en el que se ubica el ejemplar en este campo se presenta el dato proporcionado en las bases de datos originales.',
  `autoranioinfraespecieoriginal2` varchar(200) NOT NULL COMMENT 'Autor(es) y año de publicación del sistema de clasificación que respalda el nombre del epíteto subinfraespecífico proporcionado en las bases de datos originales.',
  `catdiccinfraespecieoriginal2` varchar(150) NOT NULL COMMENT 'Autor(es) y año de publicación del catálogo de autoridad, listado o referencia del nombre de la subinfraespecie proporcionada en las bases de datos originales.',
  `estatusinfraespecieoriginal2` enum('','aceptado','NO APLICA','NO DISPONIBLE','no resuelto','sinónimo','válido') NOT NULL COMMENT 'Indica el estatus taxonómico del epíteto subinfraespecífico proporcionado en las bases de datos originales.',
  `citanomenclaturaloriginal` varchar(255) NOT NULL COMMENT 'Referencia bibliográfica corta de la publicación original del taxón.',
  `anotaciontaxonoriginal` varchar(2000) NOT NULL COMMENT 'Comentario adicional sobre el taxón.',
  `idnombrebdmigrada` int(11) DEFAULT NULL COMMENT 'Identificador del nombre en la base de datos migrada al modelo SNIB. Clave que identifica de manera única al taxón, se asigna en el momento en que se captura en la base de datos.',
  `proyecto` varchar(50) NOT NULL COMMENT 'Referencia que identifica al proyecto.',
  `clavebasedatos` varchar(150) NOT NULL COMMENT 'Referencia que identifica la versión final de la base de datos que se integra al SNIB.',
  `identificacionarchivo` varchar(60) NOT NULL DEFAULT '' COMMENT 'Identifica las diferentes bases de datos finales de un mismo proyecto.',
  `rutabd` varchar(255) NOT NULL COMMENT 'Ruta de la base de datos migrada al modelo de datos del SNIB.',
  `difvalidaciontax` varchar(512) NOT NULL DEFAULT '' COMMENT 'Se utiliza para hacer la diferencia en una validación taxonómica.',
  `distribucionnom2010` enum('','endémica','no endémica') NOT NULL COMMENT 'Distribución del taxón reportada por la NOM-059-SEMARNAT.',
  `taxonextinto` enum('','SI','NO') NOT NULL DEFAULT '' COMMENT 'Indica si corresponde a un taxón (especie o grupo taxonómico superior como familia, orden, etc) cuya desaparición se ha confirmado.',
  `reinocatvalido` varchar(50) DEFAULT NULL,
  `sistemaclasificacionreinocatvalido` tinytext CHARACTER SET utf8 COLLATE utf8_bin,
  `divisionphylumcatvalido` varchar(50) DEFAULT NULL,
  `sistemaclasificaciondivisionphylumcatvalido` tinytext CHARACTER SET utf8 COLLATE utf8_bin,
  `clasecatvalido` varchar(50) DEFAULT NULL,
  `sistemaclasificacionclasecatvalido` tinytext CHARACTER SET utf8 COLLATE utf8_bin,
  `ordencatvalido` varchar(50) DEFAULT NULL,
  `sistemaclasificacionordencatvalido` tinytext CHARACTER SET utf8 COLLATE utf8_bin,
  `subordencatvalido` varchar(50) DEFAULT NULL,
  `sistemaclasificacionsubordencatvalido` tinytext CHARACTER SET utf8 COLLATE utf8_bin,
  `familiacatvalido` varchar(50) DEFAULT NULL,
  `sistemaclasificacionfamiliacatvalido` tinytext CHARACTER SET utf8 COLLATE utf8_bin,
  `estatusfamiliacatvalido` varchar(20) DEFAULT NULL,
  `subfamiliacatvalido` varchar(50) DEFAULT NULL,
  `sistemaclasificacionsubfamiliacatvalido` tinytext CHARACTER SET utf8 COLLATE utf8_bin,
  `estatussubfamiliacatvalido` varchar(20) DEFAULT NULL,
  `tribucatvalido` varchar(50) DEFAULT NULL,
  `sistemaclasificaciontribucatvalido` tinytext CHARACTER SET utf8 COLLATE utf8_bin,
  `estatustribucatvalido` varchar(20) DEFAULT NULL,
  `generocatvalido` varchar(50) DEFAULT NULL,
  `sistemaclasificaciongenerocatvalido` tinytext CHARACTER SET utf8 COLLATE utf8_bin,
  `estatusgenerocatvalido` varchar(20) DEFAULT NULL,
  `autoraniogenerocatvalido` tinytext CHARACTER SET utf8 COLLATE utf8_bin,
  `subgenerocatvalido` varchar(50) DEFAULT NULL,
  `sistemaclasificacionsubgenerocatvalido` tinytext CHARACTER SET utf8 COLLATE utf8_bin,
  `autoraniosubgenerocatvalido` tinytext CHARACTER SET utf8 COLLATE utf8_bin,
  `estatussubgenerocatvalido` varchar(20) DEFAULT NULL,
  `epitetoespecificocatvalido` varchar(50) DEFAULT NULL,
  `catdiccespeciecatvalido` tinytext CHARACTER SET utf8 COLLATE utf8_bin,
  `estatusespeciecatvalido` varchar(15) DEFAULT NULL,
  `autoranioespeciecatvalido` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin DEFAULT NULL,
  `categoriainfraespeciecatvalido` varchar(50) DEFAULT NULL,
  `epitetoinfraespecificocatvalido` varchar(50) DEFAULT NULL,
  `catdiccinfraespeciecatvalido` tinytext CHARACTER SET utf8 COLLATE utf8_bin,
  `estatusinfraespeciecatvalido` varchar(15) DEFAULT NULL,
  `autoranioinfraespeciecatvalido` tinytext CHARACTER SET utf8 COLLATE utf8_bin,
  `categoriainfraespecie2catvalido` varchar(50) DEFAULT NULL,
  `epitetoinfraespecifico2catvalido` varchar(50) DEFAULT NULL,
  `catdiccinfraespecie2catvalido` tinytext CHARACTER SET utf8 COLLATE utf8_bin,
  `estatusinfraespecie2catvalido` varchar(15) DEFAULT NULL,
  `autoranioinfraespecie2catvalido` tinytext CHARACTER SET utf8 COLLATE utf8_bin,
  `idnombrecatvalido` varchar(50) DEFAULT NULL,
  `cattaxcatvalido` varchar(50) DEFAULT NULL,
  `catalogocatvalido` varchar(50) CHARACTER SET utf8 COLLATE utf8_bin DEFAULT NULL,
  `comentarioscatvalido` varchar(1024) NOT NULL COMMENT 'Indica detalle de la validación del nombre válido en el catalogo de nombres de la CONABIO.',
  `fuentecatvalido` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin DEFAULT NULL,
  `homonimosfamilia` tinytext NOT NULL COMMENT 'Indica los homónimos a nivel familia del nombre válidado con los catálogos de autoridades taxonómicas de la CONABIO.',
  `homonimosgenero` varchar(2048) NOT NULL DEFAULT '' COMMENT 'Indica los homónimos a nivel género del nombre válidado con los catálogos de autoridades taxonómicas de la CONABIO.',
  `homonimosespecie` text NOT NULL COMMENT 'Indica los homónimos a nivel especie del nombre válidado con los catálogos de autoridades taxonómicas de la CONABIO.',
  `homonimosinfraespecie` text NOT NULL COMMENT 'Indica los homónimos a nivel infraespecie del nombre válidado con los catálogos de autoridades taxonómicas de la CONABIO.',
  `homonimosfamiliacatvalido` tinytext NOT NULL COMMENT 'Indica los homónimos a nivel familia del taxón válido en el que se ubica el ejemplar.',
  `homonimosgenerocatvalido` text NOT NULL COMMENT 'Indica los homónimos a nivel género del taxón válido en el que se ubica el ejemplar.',
  `homonimosespeciecatvalido` text NOT NULL COMMENT 'Indica los homónimos a nivel especie del taxón válido en el que se ubica el ejemplar.',
  `homonimosinfraespeciecatvalido` text NOT NULL COMMENT 'Indica los homónimos a nivel infraespecie del taxón válido en el que se ubica el ejemplar.',
  `estatusinvasora` varchar(150) NOT NULL COMMENT 'Indica el estatus de las especies invasoras',
  `ambientenombre` varchar(100) NOT NULL COMMENT 'Indica el ambiente del taxón.',
  `origenambientenombre` varchar(100) NOT NULL COMMENT 'Indica la referencia mediante la cual se asignó el ambiente al nombre.',
  `categoriaresidenciaaves` varchar(100) NOT NULL COMMENT 'Indica el tipo de residencia de las aves respecto al sitio y a la temporada del año en la que fue colectado, observado o reportado el ejemplar.',
  `prioritarias` varchar(100) NOT NULL COMMENT 'Especies utilizadas para representar a otras especies o aspectos significativos del ambiente para conseguir un objetivo determinado de conservación.',
  `observacionesprioritarias` text NOT NULL COMMENT 'Observaciones o información adicional referente a la publicación de las especies conforme a la lista de especies prioritarias de la CONABIO, 2012 y el DOF, 2014.',
  `nivelprioridad` enum('','Alta','Media','Menor') NOT NULL COMMENT 'Nivel de prioridad asignado a la especie para su protección y conservación.',
  `formadecrecimiento` varchar(100) NOT NULL COMMENT 'Forma o aspecto que presenta una planta en su etapa madura: hierba, árbol, arbusto, y bejuco entre otros.',
  `gruposcat` varchar(50) NOT NULL DEFAULT '' COMMENT 'Nombre utilizado para agrupar taxones con características biológicas generales similares asignado por la CONABIO.',
  `hibrido` varchar(50) NOT NULL COMMENT 'Indica la categoría taxonómica en la que el nombre es híbrido.',
  `categoriaoriginalscat` varchar(50) NOT NULL COMMENT 'Última categoria original del registro según la SCAT',
  `nombreoriginallimpioscat` varchar(150) NOT NULL COMMENT 'Nombre original limpio según la SCAT',
  `categoriacatscat` varchar(20) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '',
  `nombrecatscat` varchar(100) NOT NULL DEFAULT '',
  `estatuscatscat` varchar(15) NOT NULL DEFAULT '',
  `autoridadcatscat` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '',
  `categoriavalidocatscat` varchar(20) CHARACTER SET utf8 COLLATE utf8_bin DEFAULT NULL,
  `nombrevalidocatscat` varchar(100) DEFAULT NULL,
  `estatusvalidocatscat` varchar(15) DEFAULT NULL,
  `autoridadvalidocatscat` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin DEFAULT NULL,
  `endemismo` enum('','Cuasiendémica','Endémica','Semiendémica') NOT NULL COMMENT 'Indica si el taxón tiene una distribución en México considerada como endémica, cuasiendémica o semiendémica, es decir, es originaria de un área geográfica limitada y solo está presente de manera natural en dicha área.',
  `revisadoenconsultas` varchar(1) NOT NULL COMMENT 'Indica que el taxon la fue revisado en las consultas de calidad de la SCAT',
  `ultimafechaactualizacion` date DEFAULT NULL COMMENT 'Fecha de última actualización de los datos.',
  `fechaactualizacion` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00' COMMENT 'Ultima fecha de actualización del registro.',
  `version` varchar(20) NOT NULL COMMENT 'Versión que corresponde a las decisiones de los procesos de revisión aplicados a los datos en la CONABIO, así como, la información de referencia (mapas, catálogos, etc.) que se utiliza para realizar dicha revisión al integrar al SNIB. Cada vez que se cambien estás decisiones afectando la revisión de los datos, se cambiará la versión y se publicará el documento que describe los nuevos procesos y referencias correspondientes a la versión citada en este campo.',
  `estadoregistro` ENUM('','Eliminado por actualización','Eliminado por duplicidad','Eliminado por el proveedor','Eliminado por información insuficiente','Eliminado por no estar en el alcance de SNIB sin fronteras','Eliminado por no tener grado de investigación','Eliminado porque no se utilizó para el modelado del mapa de distribución','Eliminado por errores en la información geográfica','Eliminado por duplicidad 2017','Eliminado por actualización total','Eliminado por no estar en el alcance de SNIB sin fronteras. Eliminado por actualización total','Eliminado por errores en la información geográfica. Eliminado por actualización total','Eliminado por información insuficiente. Eliminado por actualización total','Eliminado por duplicidad 2017. Eliminado por actualización total','Eliminado por duplicidad. Eliminado por actualización total','Eliminado por sustitución de base de datos','En proceso de integración','Eliminado por error de migración. Eliminado por información insuficiente','Eliminado por error de migración','Eliminado por sustitución del ejemplar, ver observacionesejemplar') NOT NULL DEFAULT '',
  `corte` varchar(20) NOT NULL,
  `idnombre` integer NOT NULL,
  `idnombrevalido` integer NOT NULL,
  `idcol` varchar(30) NOT NULL,
  `idcolvalido` varchar(30) NOT NULL,
  PRIMARY KEY(llavenombre),
  KEY idx_idnombrecat(idnombrecat),
  KEY idx_idnombrecatvalido(idnombrecatvalido)
) ENGINE=Aria DEFAULT CHARSET=utf8 PAGE_CHECKSUM=1;

CALL snib.18_NullAVacioyTrimTabla('ValidacionesSCAT','cortevalidacion');

-- agregamos los registros validados, corregir para que no se vaya vacio clavebasedatos,identificacionarchivo,idnombrebdmigrada o considerar cruzar con nombre2
insert into nombre_integracion2026.nombre(llavenombre,grupo,subgrupo,reinocat,sistemaclasificacionreinocat,divisionphylumcat,sistemaclasificaciondivisionphylumcat,clasecat,sistemaclasificacionclasecat,ordencat,sistemaclasificacionordencat,subordencat,sistemaclasificacionsubordencat,familiacat,sistemaclasificacionfamiliacat,estatusfamiliacat,subfamiliacat,sistemaclasificacionsubfamiliacat,estatussubfamiliacat,tribucat,sistemaclasificaciontribucat,estatustribucat,generocat,sistemaclasificaciongenerocat,estatusgenerocat,autoraniogenerocat,subgenerocat,sistemaclasificacionsubgenerocat,autoraniosubgenerocat,estatussubgenerocat,epitetoespecificocat,catdiccespeciecat,estatusespeciecat,autoranioespeciecat,categoriainfraespeciecat,epitetoinfraespecificocat,catdiccinfraespeciecat,estatusinfraespeciecat,autoranioinfraespeciecat,categoriainfraespecie2cat,epitetoinfraespecifico2cat,catdiccinfraespecie2cat,estatusinfraespecie2cat,autoranioinfraespecie2cat,idnombrecat,cattaxcat,catalogocat,comentarioscat,fuentecat,reinooriginal,divisionphylumoriginal,claseoriginal,ordenoriginal,autoranioordenoriginal,subordenoriginal,familiaoriginal,sistemaclasificacionfamiliaoriginal,autoraniofamiliaoriginal,subfamiliaoriginal,tribuoriginal,generooriginal,catdiccgenerooriginal,autoraniogenerooriginal,estatusgenerooriginal,subgenerooriginal,epitetoespecificooriginal,autoranioespecieoriginal,catdiccespecieoriginal,estatusespecieoriginal,categoriainfraespecieoriginal,epitetoinfraespecificooriginal,autoranioinfraespecieoriginal,catdiccinfraespecieoriginal,estatusinfraespecieoriginal,categoriainfraespecieoriginal2,epitetoinfraespecificooriginal2,autoranioinfraespecieoriginal2,catdiccinfraespecieoriginal2,estatusinfraespecieoriginal2,citanomenclaturaloriginal,anotaciontaxonoriginal,idnombrebdmigrada,proyecto,clavebasedatos,identificacionarchivo,rutabd,difvalidaciontax,distribucionnom2010,taxonextinto,reinocatvalido,sistemaclasificacionreinocatvalido,divisionphylumcatvalido,sistemaclasificaciondivisionphylumcatvalido,clasecatvalido,sistemaclasificacionclasecatvalido,ordencatvalido,sistemaclasificacionordencatvalido,subordencatvalido,sistemaclasificacionsubordencatvalido,familiacatvalido,sistemaclasificacionfamiliacatvalido,estatusfamiliacatvalido,subfamiliacatvalido,sistemaclasificacionsubfamiliacatvalido,Estatussubfamiliacatvalido,tribucatvalido,sistemaclasificaciontribucatvalido,estatustribucatvalido,generocatvalido,sistemaclasificaciongenerocatvalido,estatusgenerocatvalido,autoraniogenerocatvalido,subgenerocatvalido,sistemaclasificacionsubgenerocatvalido,autoraniosubgenerocatvalido,estatussubgenerocatvalido,epitetoespecificocatvalido,catdiccespeciecatvalido,estatusespeciecatvalido,autoranioespeciecatvalido,categoriainfraespeciecatvalido,epitetoinfraespecificocatvalido,catdiccinfraespeciecatvalido,estatusinfraespeciecatvalido,autoranioinfraespeciecatvalido,categoriainfraespecie2catvalido,epitetoinfraespecifico2catvalido,catdiccinfraespecie2catvalido,estatusinfraespecie2catvalido,autoranioinfraespecie2catvalido,idnombrecatvalido,cattaxcatvalido,catalogocatvalido,comentarioscatvalido,fuentecatvalido,homonimosfamilia,homonimosgenero,homonimosespecie,homonimosinfraespecie,homonimosfamiliacatvalido,homonimosgenerocatvalido,homonimosespeciecatvalido,homonimosinfraespeciecatvalido,estatusinvasora,ambientenombre,origenambientenombre,categoriaresidenciaaves,prioritarias,observacionesprioritarias,nivelprioridad,formadecrecimiento,gruposcat,hibrido,categoriaoriginalscat,nombreoriginallimpioscat,categoriacatscat,nombrecatscat,estatuscatscat,autoridadcatscat,categoriavalidocatscat,nombrevalidocatscat,estatusvalidocatscat,autoridadvalidocatscat,endemismo,revisadoenconsultas,ultimafechaactualizacion,version,estadoregistro,corte,idnombre,idnombrevalido,idcol,idcolvalido)
select n.llavenombre,c.grupo,n.subgrupo,c.reinocat,c.sistemaclasificacionreinocat,c.divisionphylumcat,c.sistemaclasificaciondivisionphylumcat,c.clasecat,c.sistemaclasificacionclasecat,c.ordencat,c.sistemaclasificacionordencat,c.subordencat,c.sistemaclasificacionsubordencat,c.familiacat,c.sistemaclasificacionfamiliacat,c.estatusfamiliacat,c.subfamiliacat,c.sistemaclasificacionsubfamiliacat,c.estatussubfamiliacat,c.tribucat,c.sistemaclasificaciontribucat,c.estatustribucat,c.generocat,c.sistemaclasificaciongenerocat,c.estatusgenerocat,c.autoraniogenerocat,c.subgenerocat,c.sistemaclasificacionsubgenerocat,c.autoraniosubgenerocat,c.estatussubgenerocat,c.epitetoespecificocat,c.catdiccespeciecat,c.estatusespeciecat,c.autoranioespeciecat,c.categoriainfraespeciecat,c.epitetoinfraespecificocat,c.catdiccinfraespeciecat,c.estatusinfraespeciecat,c.autoranioinfraespeciecat,c.categoriainfraespecie2cat,c.epitetoinfraespecifico2cat,c.catdiccinfraespecie2cat,c.estatusinfraespecie2cat,c.autoranioinfraespecie2cat,c.idnombrecat,c.cattaxcat,c.catalogocat,c.comentarioscat,c.fuentecat,n.reinooriginal,n.divisionphylumoriginal,n.claseoriginal,n.ordenoriginal,n.autoranioordenoriginal,n.subordenoriginal,n.familiaoriginal,n.sistemaclasificacionfamiliaoriginal,n.autoraniofamiliaoriginal,n.subfamiliaoriginal,n.tribuoriginal,n.generooriginal,n.catdiccgenerooriginal,n.autoraniogenerooriginal,n.estatusgenerooriginal,n.subgenerooriginal,n.epitetoespecificooriginal,n.autoranioespecieoriginal,n.catdiccespecieoriginal,n.estatusespecieoriginal,n.categoriainfraespecieoriginal,n.epitetoinfraespecificooriginal,c.autoranioinfraespecieoriginal,c.catdiccinfraespecieoriginal,c.estatusinfraespecieoriginal,c.categoriainfraespecieoriginal2,n.epitetoinfraespecificooriginal2,c.autoranioinfraespecieoriginal2,c.catdiccinfraespecieoriginal2,n.estatusinfraespecieoriginal2,n.citanomenclaturaloriginal,n.anotaciontaxonoriginal,n.idnombrebdmigrada,n.proyecto,n.clavebasedatos,n.identificacionarchivo,n.rutabd,n.difvalidaciontax,n.distribucionnom2010,n.taxonextinto,c.reinocatvalido,c.sistemaclasificacionreinocatvalido,c.divisionphylumcatvalido,c.sistemaclasificaciondivisionphylumcatvalido,c.clasecatvalido,c.sistemaclasificacionclasecatvalido,c.ordencatvalido,c.sistemaclasificacionordencatvalido,c.subordencatvalido,c.sistemaclasificacionsubordencatvalido,c.familiacatvalido,c.sistemaclasificacionfamiliacatvalido,c.estatusfamiliacatvalido,c.subfamiliacatvalido,c.sistemaclasificacionsubfamiliacatvalido,c.Estatussubfamiliacatvalido,c.tribucatvalido,c.sistemaclasificaciontribucatvalido,c.estatustribucatvalido,c.generocatvalido,c.sistemaclasificaciongenerocatvalido,c.estatusgenerocatvalido,c.autoraniogenerocatvalido,c.subgenerocatvalido,c.sistemaclasificacionsubgenerocatvalido,c.autoraniosubgenerocatvalido,c.estatussubgenerocatvalido,c.epitetoespecificocatvalido,c.catdiccespeciecatvalido,c.estatusespeciecatvalido,c.autoranioespeciecatvalido,c.categoriainfraespeciecatvalido,c.epitetoinfraespecificocatvalido,c.catdiccinfraespeciecatvalido,c.estatusinfraespeciecatvalido,c.autoranioinfraespeciecatvalido,c.categoriainfraespecie2catvalido,c.epitetoinfraespecifico2catvalido,c.catdiccinfraespecie2catvalido,c.estatusinfraespecie2catvalido,c.autoranioinfraespecie2catvalido,c.idnombrecatvalido,c.cattaxcatvalido,c.catalogocatvalido,c.comentarioscatvalido,c.fuentecatvalido,c.homonimosfamilia,c.homonimosgenero,c.homonimosespecie,c.homonimosinfraespecie,c.homonimosfamiliacatvalido,c.homonimosgenerocatvalido,c.homonimosespeciecatvalido,c.homonimosinfraespeciecatvalido,c.estatusinvasora,c.ambientenombre,c.origenambientenombre,'' as categoriaresidenciaaves,c.prioritarias,'' as observacionesprioritarias,c.nivelprioridad,'' as formadecrecimiento,c.gruposcat,c.hibrido,c.categoriaoriginallimpia,c.nombreoriginallimpio,c.categoriacatscat,c.nombrecatscat,c.estatuscatscat,c.autoridadcatscat,c.categoriavalidocatscat,c.nombrevalidocatscat,c.estatusvalidocatscat,c.autoridadvalidocatscat,'' as endemismo,'' as revisadoenconsultas,'2026-11-15' as ultimafechaactualizacion,'2026-12'as version,'En proceso de integración' as estadoregistro,'validado' as corte,0 as idnombre,0 as idnombrevalido,c.idcol,c.idcol_valido
from ValidacionesSCAT.cortevalidacion c inner join ValidacionesSCAT.nombreintermedia ni on c.llaveagrupado=ni.llaveagrupado
inner join ValidacionesSCAT.nombre2 n on ni.llavenombre=n.llavenombre;

/* con este qry se llenan los campos clavebasedatos,identificacionarchivo,sistemaclasificacionfamiliaoriginal,catdiccgenerooriginal,estatusgenerooriginal,estatusinfraespecieoriginal2,citanomenclaturaloriginal,anotaciontaxonoriginal,idnombrebdmigrada que no estan en nombreintermedia
update nombre_integracion2026.nombre n inner join integracion2021.nombre_validartodo nv on n.llavenombre=nv.llavenombre
set n.clavebasedatos=nv.clavebasedatos,
n.identificacionarchivo=nv.identificacionarchivo,
n.sistemaclasificacionfamiliaoriginal=nv.sistemaclasificacionfamiliaoriginal,
n.catdiccgenerooriginal=nv.catdiccgenerooriginal,
n.estatusgenerooriginal=nv.estatusgenerooriginal,
n.estatusinfraespecieoriginal2=nv.estatusinfraespecieoriginal2,
n.citanomenclaturaloriginal=nv.citanomenclaturaloriginal,
n.anotaciontaxonoriginal=nv.anotaciontaxonoriginal,
n.idnombrebdmigrada=nv.idnombrebdmigrada; */

-- agregamos los registros del snib que no fueron validados
insert into nombre_integracion2026.nombre(llavenombre,grupo,subgrupo,reinocat,sistemaclasificacionreinocat,divisionphylumcat,sistemaclasificaciondivisionphylumcat,clasecat,sistemaclasificacionclasecat,ordencat,sistemaclasificacionordencat,subordencat,sistemaclasificacionsubordencat,familiacat,sistemaclasificacionfamiliacat,estatusfamiliacat,subfamiliacat,sistemaclasificacionsubfamiliacat,estatussubfamiliacat,tribucat,sistemaclasificaciontribucat,estatustribucat,generocat,sistemaclasificaciongenerocat,estatusgenerocat,autoraniogenerocat,subgenerocat,sistemaclasificacionsubgenerocat,autoraniosubgenerocat,estatussubgenerocat,epitetoespecificocat,catdiccespeciecat,estatusespeciecat,autoranioespeciecat,categoriainfraespeciecat,epitetoinfraespecificocat,catdiccinfraespeciecat,estatusinfraespeciecat,autoranioinfraespeciecat,categoriainfraespecie2cat,epitetoinfraespecifico2cat,catdiccinfraespecie2cat,estatusinfraespecie2cat,autoranioinfraespecie2cat,idnombrecat,cattaxcat,catalogocat,comentarioscat,fuentecat,reinooriginal,divisionphylumoriginal,claseoriginal,ordenoriginal,autoranioordenoriginal,subordenoriginal,familiaoriginal,sistemaclasificacionfamiliaoriginal,autoraniofamiliaoriginal,subfamiliaoriginal,tribuoriginal,generooriginal,catdiccgenerooriginal,autoraniogenerooriginal,estatusgenerooriginal,subgenerooriginal,epitetoespecificooriginal,autoranioespecieoriginal,catdiccespecieoriginal,estatusespecieoriginal,categoriainfraespecieoriginal,epitetoinfraespecificooriginal,autoranioinfraespecieoriginal,catdiccinfraespecieoriginal,estatusinfraespecieoriginal,categoriainfraespecieoriginal2,epitetoinfraespecificooriginal2,autoranioinfraespecieoriginal2,catdiccinfraespecieoriginal2,estatusinfraespecieoriginal2,citanomenclaturaloriginal,anotaciontaxonoriginal,idnombrebdmigrada,proyecto,clavebasedatos,identificacionarchivo,rutabd,difvalidaciontax,distribucionnom2010,taxonextinto,reinocatvalido,sistemaclasificacionreinocatvalido,divisionphylumcatvalido,sistemaclasificaciondivisionphylumcatvalido,clasecatvalido,sistemaclasificacionclasecatvalido,ordencatvalido,sistemaclasificacionordencatvalido,subordencatvalido,sistemaclasificacionsubordencatvalido,familiacatvalido,sistemaclasificacionfamiliacatvalido,estatusfamiliacatvalido,subfamiliacatvalido,sistemaclasificacionsubfamiliacatvalido,Estatussubfamiliacatvalido,tribucatvalido,sistemaclasificaciontribucatvalido,estatustribucatvalido,generocatvalido,sistemaclasificaciongenerocatvalido,estatusgenerocatvalido,autoraniogenerocatvalido,subgenerocatvalido,sistemaclasificacionsubgenerocatvalido,autoraniosubgenerocatvalido,estatussubgenerocatvalido,epitetoespecificocatvalido,catdiccespeciecatvalido,estatusespeciecatvalido,autoranioespeciecatvalido,categoriainfraespeciecatvalido,epitetoinfraespecificocatvalido,catdiccinfraespeciecatvalido,estatusinfraespeciecatvalido,autoranioinfraespeciecatvalido,categoriainfraespecie2catvalido,epitetoinfraespecifico2catvalido,catdiccinfraespecie2catvalido,estatusinfraespecie2catvalido,autoranioinfraespecie2catvalido,idnombrecatvalido,cattaxcatvalido,catalogocatvalido,comentarioscatvalido,fuentecatvalido,homonimosfamilia,homonimosgenero,homonimosespecie,homonimosinfraespecie,homonimosfamiliacatvalido,homonimosgenerocatvalido,homonimosespeciecatvalido,homonimosinfraespeciecatvalido,estatusinvasora,ambientenombre,origenambientenombre,categoriaresidenciaaves,prioritarias,observacionesprioritarias,nivelprioridad,formadecrecimiento,gruposcat,hibrido,categoriaoriginalscat,nombreoriginallimpioscat,categoriacatscat,nombrecatscat,estatuscatscat,autoridadcatscat,categoriavalidocatscat,nombrevalidocatscat,estatusvalidocatscat,autoridadvalidocatscat,endemismo,revisadoenconsultas,ultimafechaactualizacion,fechaactualizacion,version,estadoregistro,corte,idnombre,idnombrevalido,idcol,idcolvalido)
select n.llavenombre,n.grupo,n.subgrupo,n.reinocat,n.sistemaclasificacionreinocat,n.divisionphylumcat,n.sistemaclasificaciondivisionphylumcat,n.clasecat,n.sistemaclasificacionclasecat,n.ordencat,n.sistemaclasificacionordencat,n.subordencat,n.sistemaclasificacionsubordencat,n.familiacat,n.sistemaclasificacionfamiliacat,n.estatusfamiliacat,n.subfamiliacat,n.sistemaclasificacionsubfamiliacat,n.estatussubfamiliacat,n.tribucat,n.sistemaclasificaciontribucat,n.estatustribucat,n.generocat,n.sistemaclasificaciongenerocat,n.estatusgenerocat,n.autoraniogenerocat,n.subgenerocat,n.sistemaclasificacionsubgenerocat,n.autoraniosubgenerocat,n.estatussubgenerocat,n.epitetoespecificocat,n.catdiccespeciecat,n.estatusespeciecat,n.autoranioespeciecat,n.categoriainfraespeciecat,n.epitetoinfraespecificocat,n.catdiccinfraespeciecat,n.estatusinfraespeciecat,n.autoranioinfraespeciecat,n.categoriainfraespecie2cat,n.epitetoinfraespecifico2cat,n.catdiccinfraespecie2cat,n.estatusinfraespecie2cat,n.autoranioinfraespecie2cat,n.idnombrecat,n.cattaxcat,n.catalogocat,n.comentarioscat,n.fuentecat,n.reinooriginal,n.divisionphylumoriginal,n.claseoriginal,n.ordenoriginal,n.autoranioordenoriginal,n.subordenoriginal,n.familiaoriginal,n.sistemaclasificacionfamiliaoriginal,n.autoraniofamiliaoriginal,n.subfamiliaoriginal,n.tribuoriginal,n.generooriginal,n.catdiccgenerooriginal,n.autoraniogenerooriginal,n.estatusgenerooriginal,n.subgenerooriginal,n.epitetoespecificooriginal,n.autoranioespecieoriginal,n.catdiccespecieoriginal,n.estatusespecieoriginal,n.categoriainfraespecieoriginal,n.epitetoinfraespecificooriginal,n.autoranioinfraespecieoriginal,n.catdiccinfraespecieoriginal,n.estatusinfraespecieoriginal,n.categoriainfraespecieoriginal2,n.epitetoinfraespecificooriginal2,n.autoranioinfraespecieoriginal2,n.catdiccinfraespecieoriginal2,n.estatusinfraespecieoriginal2,n.citanomenclaturaloriginal,n.anotaciontaxonoriginal,n.idnombrebdmigrada,n.proyecto,n.clavebasedatos,n.identificacionarchivo,n.rutabd,n.difvalidaciontax,n.distribucionnom2010,n.taxonextinto,n.reinocatvalido,n.sistemaclasificacionreinocatvalido,n.divisionphylumcatvalido,n.sistemaclasificaciondivisionphylumcatvalido,n.clasecatvalido,n.sistemaclasificacionclasecatvalido,n.ordencatvalido,n.sistemaclasificacionordencatvalido,n.subordencatvalido,n.sistemaclasificacionsubordencatvalido,n.familiacatvalido,n.sistemaclasificacionfamiliacatvalido,n.estatusfamiliacatvalido,n.subfamiliacatvalido,n.sistemaclasificacionsubfamiliacatvalido,n.Estatussubfamiliacatvalido,n.tribucatvalido,n.sistemaclasificaciontribucatvalido,n.estatustribucatvalido,n.generocatvalido,n.sistemaclasificaciongenerocatvalido,n.estatusgenerocatvalido,n.autoraniogenerocatvalido,n.subgenerocatvalido,n.sistemaclasificacionsubgenerocatvalido,n.autoraniosubgenerocatvalido,n.estatussubgenerocatvalido,n.epitetoespecificocatvalido,n.catdiccespeciecatvalido,n.estatusespeciecatvalido,n.autoranioespeciecatvalido,n.categoriainfraespeciecatvalido,n.epitetoinfraespecificocatvalido,n.catdiccinfraespeciecatvalido,n.estatusinfraespeciecatvalido,n.autoranioinfraespeciecatvalido,n.categoriainfraespecie2catvalido,n.epitetoinfraespecifico2catvalido,n.catdiccinfraespecie2catvalido,n.estatusinfraespecie2catvalido,n.autoranioinfraespecie2catvalido,n.idnombrecatvalido,n.cattaxcatvalido,n.catalogocatvalido,n.comentarioscatvalido,n.fuentecatvalido,n.homonimosfamilia,n.homonimosgenero,n.homonimosespecie,n.homonimosinfraespecie,n.homonimosfamiliacatvalido,n.homonimosgenerocatvalido,n.homonimosespeciecatvalido,n.homonimosinfraespeciecatvalido,'' as estatusinvasora,n.ambientenombre,n.origenambientenombre,'' as categoriaresidenciaaves,'' as prioritarias,'' as observacionesprioritarias,'' as nivelprioridad,n.formadecrecimiento,n.gruposcat,n.hibrido,n.categoriaoriginalscat,n.nombreoriginallimpioscat,n.categoriacatscat,n.nombrecatscat,n.estatuscatscat,n.autoridadcatscat,n.categoriavalidocatscat,n.nombrevalidocatscat,n.estatusvalidocatscat,n.autoridadvalidocatscat,'' as endemismo,'' as revisadoenconsultas,n.ultimafechaactualizacion,n.fechaactualizacion,n.version,n.estadoregistro,'registros snib' as corte,0 as idnombre,0 as idnombrevalido,n.idcol,n.idcolvalido
from snib.v_nombre_full n left join nombre_integracion2026.nombre nv on n.llavenombre=nv.llavenombre
where nv.llavenombre is null;

-- con este qry vemos si hay registros eliminados que esten validados completamente por CAT y que el idnombre ya no existe en la tabla catalogocentralizado._TransformaTablaNombre
select nt.comentarioscat,nt.estadoregistro,count(1)
from snib.nombre_taxonomia nt left join nombre_integracion2026.nombre n using(llavenombre)
where n.llavenombre is null
group by 1,2;


-- Los actualizamos a idnombre=0, los dejamamos sin validación a los registros eliminados
update snib.nombre_taxonomia nt left join nombre_integracion2026.nombre n using(llavenombre)
set nt.idnombre=0
where n.llavenombre is null;

insert into nombre_integracion2026.nombre(llavenombre,grupo,subgrupo,reinocat,sistemaclasificacionreinocat,divisionphylumcat,sistemaclasificaciondivisionphylumcat,clasecat,sistemaclasificacionclasecat,ordencat,sistemaclasificacionordencat,subordencat,sistemaclasificacionsubordencat,familiacat,sistemaclasificacionfamiliacat,estatusfamiliacat,subfamiliacat,sistemaclasificacionsubfamiliacat,estatussubfamiliacat,tribucat,sistemaclasificaciontribucat,estatustribucat,generocat,sistemaclasificaciongenerocat,estatusgenerocat,autoraniogenerocat,subgenerocat,sistemaclasificacionsubgenerocat,autoraniosubgenerocat,estatussubgenerocat,epitetoespecificocat,catdiccespeciecat,estatusespeciecat,autoranioespeciecat,categoriainfraespeciecat,epitetoinfraespecificocat,catdiccinfraespeciecat,estatusinfraespeciecat,autoranioinfraespeciecat,categoriainfraespecie2cat,epitetoinfraespecifico2cat,catdiccinfraespecie2cat,estatusinfraespecie2cat,autoranioinfraespecie2cat,idnombrecat,cattaxcat,catalogocat,comentarioscat,fuentecat,reinooriginal,divisionphylumoriginal,claseoriginal,ordenoriginal,autoranioordenoriginal,subordenoriginal,familiaoriginal,sistemaclasificacionfamiliaoriginal,autoraniofamiliaoriginal,subfamiliaoriginal,tribuoriginal,generooriginal,catdiccgenerooriginal,autoraniogenerooriginal,estatusgenerooriginal,subgenerooriginal,epitetoespecificooriginal,autoranioespecieoriginal,catdiccespecieoriginal,estatusespecieoriginal,categoriainfraespecieoriginal,epitetoinfraespecificooriginal,autoranioinfraespecieoriginal,catdiccinfraespecieoriginal,estatusinfraespecieoriginal,categoriainfraespecieoriginal2,epitetoinfraespecificooriginal2,autoranioinfraespecieoriginal2,catdiccinfraespecieoriginal2,estatusinfraespecieoriginal2,citanomenclaturaloriginal,anotaciontaxonoriginal,idnombrebdmigrada,proyecto,clavebasedatos,identificacionarchivo,rutabd,difvalidaciontax,distribucionnom2010,taxonextinto,reinocatvalido,sistemaclasificacionreinocatvalido,divisionphylumcatvalido,sistemaclasificaciondivisionphylumcatvalido,clasecatvalido,sistemaclasificacionclasecatvalido,ordencatvalido,sistemaclasificacionordencatvalido,subordencatvalido,sistemaclasificacionsubordencatvalido,familiacatvalido,sistemaclasificacionfamiliacatvalido,estatusfamiliacatvalido,subfamiliacatvalido,sistemaclasificacionsubfamiliacatvalido,Estatussubfamiliacatvalido,tribucatvalido,sistemaclasificaciontribucatvalido,estatustribucatvalido,generocatvalido,sistemaclasificaciongenerocatvalido,estatusgenerocatvalido,autoraniogenerocatvalido,subgenerocatvalido,sistemaclasificacionsubgenerocatvalido,autoraniosubgenerocatvalido,estatussubgenerocatvalido,epitetoespecificocatvalido,catdiccespeciecatvalido,estatusespeciecatvalido,autoranioespeciecatvalido,categoriainfraespeciecatvalido,epitetoinfraespecificocatvalido,catdiccinfraespeciecatvalido,estatusinfraespeciecatvalido,autoranioinfraespeciecatvalido,categoriainfraespecie2catvalido,epitetoinfraespecifico2catvalido,catdiccinfraespecie2catvalido,estatusinfraespecie2catvalido,autoranioinfraespecie2catvalido,idnombrecatvalido,cattaxcatvalido,catalogocatvalido,comentarioscatvalido,fuentecatvalido,homonimosfamilia,homonimosgenero,homonimosespecie,homonimosinfraespecie,homonimosfamiliacatvalido,homonimosgenerocatvalido,homonimosespeciecatvalido,homonimosinfraespeciecatvalido,estatusinvasora,ambientenombre,origenambientenombre,categoriaresidenciaaves,prioritarias,observacionesprioritarias,nivelprioridad,formadecrecimiento,gruposcat,hibrido,categoriaoriginalscat,nombreoriginallimpioscat,categoriacatscat,nombrecatscat,estatuscatscat,autoridadcatscat,categoriavalidocatscat,nombrevalidocatscat,estatusvalidocatscat,autoridadvalidocatscat,endemismo,revisadoenconsultas,ultimafechaactualizacion,fechaactualizacion,version,estadoregistro,corte,idnombre,idnombrevalido,idcol,idcolvalido)
select n.llavenombre,n.grupo,n.subgrupo,n.reinocat,n.sistemaclasificacionreinocat,n.divisionphylumcat,n.sistemaclasificaciondivisionphylumcat,n.clasecat,n.sistemaclasificacionclasecat,n.ordencat,n.sistemaclasificacionordencat,n.subordencat,n.sistemaclasificacionsubordencat,n.familiacat,n.sistemaclasificacionfamiliacat,n.estatusfamiliacat,n.subfamiliacat,n.sistemaclasificacionsubfamiliacat,n.estatussubfamiliacat,n.tribucat,n.sistemaclasificaciontribucat,n.estatustribucat,n.generocat,n.sistemaclasificaciongenerocat,n.estatusgenerocat,n.autoraniogenerocat,n.subgenerocat,n.sistemaclasificacionsubgenerocat,n.autoraniosubgenerocat,n.estatussubgenerocat,n.epitetoespecificocat,n.catdiccespeciecat,n.estatusespeciecat,n.autoranioespeciecat,n.categoriainfraespeciecat,n.epitetoinfraespecificocat,n.catdiccinfraespeciecat,n.estatusinfraespeciecat,n.autoranioinfraespeciecat,n.categoriainfraespecie2cat,n.epitetoinfraespecifico2cat,n.catdiccinfraespecie2cat,n.estatusinfraespecie2cat,n.autoranioinfraespecie2cat,n.idnombrecat,n.cattaxcat,n.catalogocat,n.comentarioscat,n.fuentecat,n.reinooriginal,n.divisionphylumoriginal,n.claseoriginal,n.ordenoriginal,n.autoranioordenoriginal,n.subordenoriginal,n.familiaoriginal,n.sistemaclasificacionfamiliaoriginal,n.autoraniofamiliaoriginal,n.subfamiliaoriginal,n.tribuoriginal,n.generooriginal,n.catdiccgenerooriginal,n.autoraniogenerooriginal,n.estatusgenerooriginal,n.subgenerooriginal,n.epitetoespecificooriginal,n.autoranioespecieoriginal,n.catdiccespecieoriginal,n.estatusespecieoriginal,n.categoriainfraespecieoriginal,n.epitetoinfraespecificooriginal,n.autoranioinfraespecieoriginal,n.catdiccinfraespecieoriginal,n.estatusinfraespecieoriginal,n.categoriainfraespecieoriginal2,n.epitetoinfraespecificooriginal2,n.autoranioinfraespecieoriginal2,n.catdiccinfraespecieoriginal2,n.estatusinfraespecieoriginal2,n.citanomenclaturaloriginal,n.anotaciontaxonoriginal,n.idnombrebdmigrada,n.proyecto,n.clavebasedatos,n.identificacionarchivo,n.rutabd,n.difvalidaciontax,n.distribucionnom2010,n.taxonextinto,n.reinocatvalido,n.sistemaclasificacionreinocatvalido,n.divisionphylumcatvalido,n.sistemaclasificaciondivisionphylumcatvalido,n.clasecatvalido,n.sistemaclasificacionclasecatvalido,n.ordencatvalido,n.sistemaclasificacionordencatvalido,n.subordencatvalido,n.sistemaclasificacionsubordencatvalido,n.familiacatvalido,n.sistemaclasificacionfamiliacatvalido,n.estatusfamiliacatvalido,n.subfamiliacatvalido,n.sistemaclasificacionsubfamiliacatvalido,n.Estatussubfamiliacatvalido,n.tribucatvalido,n.sistemaclasificaciontribucatvalido,n.estatustribucatvalido,n.generocatvalido,n.sistemaclasificaciongenerocatvalido,n.estatusgenerocatvalido,n.autoraniogenerocatvalido,n.subgenerocatvalido,n.sistemaclasificacionsubgenerocatvalido,n.autoraniosubgenerocatvalido,n.estatussubgenerocatvalido,n.epitetoespecificocatvalido,n.catdiccespeciecatvalido,n.estatusespeciecatvalido,n.autoranioespeciecatvalido,n.categoriainfraespeciecatvalido,n.epitetoinfraespecificocatvalido,n.catdiccinfraespeciecatvalido,n.estatusinfraespeciecatvalido,n.autoranioinfraespeciecatvalido,n.categoriainfraespecie2catvalido,n.epitetoinfraespecifico2catvalido,n.catdiccinfraespecie2catvalido,n.estatusinfraespecie2catvalido,n.autoranioinfraespecie2catvalido,n.idnombrecatvalido,n.cattaxcatvalido,n.catalogocatvalido,n.comentarioscatvalido,n.fuentecatvalido,n.homonimosfamilia,n.homonimosgenero,n.homonimosespecie,n.homonimosinfraespecie,n.homonimosfamiliacatvalido,n.homonimosgenerocatvalido,n.homonimosespeciecatvalido,n.homonimosinfraespeciecatvalido,'' as estatusinvasora,n.ambientenombre,n.origenambientenombre,'' as categoriaresidenciaaves,'' as prioritarias,'' as observacionesprioritarias,'' as nivelprioridad,n.formadecrecimiento,n.gruposcat,n.hibrido,n.categoriaoriginalscat,n.nombreoriginallimpioscat,n.categoriacatscat,n.nombrecatscat,n.estatuscatscat,n.autoridadcatscat,n.categoriavalidocatscat,n.nombrevalidocatscat,n.estatusvalidocatscat,n.autoridadvalidocatscat,'' as endemismo,'' as revisadoenconsultas,n.ultimafechaactualizacion,n.fechaactualizacion,n.version,n.estadoregistro,'registros snib' as corte,0 as idnombre,0 as idnombrevalido,n.idcol,n.idcolvalido
from snib.v_nombre_full n left join nombre_integracion2026.nombre nv on n.llavenombre=nv.llavenombre
where nv.llavenombre is null;

/* Modificamos la tabla nombre */

DROP TABLE IF EXISTS nombre_integracion2026.si_ousp_nombrecopia;

create table nombre_integracion2026.si_ousp_nombrecopia
SELECT llavenombre,idnombre,idnombrevalido,reinocat,sistemaclasificacionreinocat,divisionphylumcat,sistemaclasificaciondivisionphylumcat,clasecat,sistemaclasificacionclasecat,ordencat,sistemaclasificacionordencat,
subordencat,sistemaclasificacionsubordencat,familiacat,sistemaclasificacionfamiliacat,estatusfamiliacat,subfamiliacat,sistemaclasificacionsubfamiliacat,estatussubfamiliacat,tribucat,sistemaclasificaciontribucat,
estatustribucat,generocat,sistemaclasificaciongenerocat,autoraniogenerocat,estatusgenerocat,subgenerocat,sistemaclasificacionsubgenerocat,autoraniosubgenerocat,estatussubgenerocat,epitetoespecificocat,catdiccespeciecat,
autoranioespeciecat,estatusespeciecat,categoriainfraespeciecat,epitetoinfraespecificocat,catdiccinfraespeciecat,autoranioinfraespeciecat,estatusinfraespeciecat,categoriainfraespecie2cat,epitetoinfraespecifico2cat,
catdiccinfraespecie2cat,autoranioinfraespecie2cat,estatusinfraespecie2cat,idnombrecat,comentarioscat,cattaxcat,catalogocat,fuentecat,categoriacatscat,nombrecatscat,estatuscatscat,autoridadcatscat,reinocatvalido,sistemaclasificacionreinocatvalido,divisionphylumcatvalido,sistemaclasificaciondivisionphylumcatvalido,clasecatvalido,sistemaclasificacionclasecatvalido,ordencatvalido,sistemaclasificacionordencatvalido,
subordencatvalido,sistemaclasificacionsubordencatvalido,familiacatvalido,sistemaclasificacionfamiliacatvalido,estatusfamiliacatvalido,subfamiliacatvalido,sistemaclasificacionsubfamiliacatvalido,estatussubfamiliacatvalido,tribucatvalido,sistemaclasificaciontribucatvalido,
estatustribucatvalido,generocatvalido,sistemaclasificaciongenerocatvalido,autoraniogenerocatvalido,estatusgenerocatvalido,subgenerocatvalido,sistemaclasificacionsubgenerocatvalido,autoraniosubgenerocatvalido,estatussubgenerocatvalido,epitetoespecificocatvalido,catdiccespeciecatvalido,
autoranioespeciecatvalido,estatusespeciecatvalido,categoriainfraespeciecatvalido,epitetoinfraespecificocatvalido,catdiccinfraespeciecatvalido,autoranioinfraespeciecatvalido,estatusinfraespeciecatvalido,categoriainfraespecie2catvalido,epitetoinfraespecifico2catvalido,
catdiccinfraespecie2catvalido,autoranioinfraespecie2catvalido,estatusinfraespecie2catvalido,idnombrecatvalido,comentarioscatvalido,cattaxcatvalido,catalogocatvalido,fuentecatvalido,categoriavalidocatscat,nombrevalidocatscat,estatusvalidocatscat,autoridadvalidocatscat
FROM nombre_integracion2026.nombre  
where comentarioscat not like "%Validado completamente con CAT%" or comentarioscatvalido not like "%Validado completamente con CAT%";

ALTER TABLE nombre_integracion2026.si_ousp_nombrecopia
ADD COLUMN llavetaxonomiacatvinculo varchar(32) NOT NULL,
ADD COLUMN llavetaxonomiacatvalidovinculo varchar(32) NOT NULL,
ADD PRIMARY KEY(`llavenombre`),
ADD INDEX `Index_1`(`idnombrecat`),
ADD INDEX `Index_2`(`idnombrecatvalido`),
ADD INDEX `Index_3`(`llavetaxonomiacatvalidovinculo`),
ADD INDEX `Index_4`(`llavetaxonomiacatvinculo`);

CALL snib.18_NullAVacioyTrimTabla('nombre_integracion2026','si_ousp_nombrecopia');


UPDATE nombre_integracion2026.si_ousp_nombrecopia
SET llavetaxonomiacatvinculo=MD5(CONCAT(reinocat,sistemaclasificacionreinocat,divisionphylumcat,sistemaclasificaciondivisionphylumcat,clasecat,sistemaclasificacionclasecat,ordencat,sistemaclasificacionordencat,
subordencat,sistemaclasificacionsubordencat,familiacat,sistemaclasificacionfamiliacat,estatusfamiliacat,subfamiliacat,sistemaclasificacionsubfamiliacat,estatussubfamiliacat,tribucat,sistemaclasificaciontribucat,
estatustribucat,generocat,sistemaclasificaciongenerocat,autoraniogenerocat,estatusgenerocat,subgenerocat,sistemaclasificacionsubgenerocat,autoraniosubgenerocat,estatussubgenerocat,epitetoespecificocat,catdiccespeciecat,
autoranioespeciecat,estatusespeciecat,categoriainfraespeciecat,epitetoinfraespecificocat,catdiccinfraespeciecat,autoranioinfraespeciecat,estatusinfraespeciecat,categoriainfraespecie2cat,epitetoinfraespecifico2cat,
catdiccinfraespecie2cat,autoranioinfraespecie2cat,estatusinfraespecie2cat,idnombrecat,cattaxcat,catalogocat,fuentecat,categoriacatscat,nombrecatscat,estatuscatscat,autoridadcatscat))
WHERE comentarioscat NOT LIKE "%Validado completamente con CAT%" and comentarioscat<>'';

UPDATE nombre_integracion2026.si_ousp_nombrecopia
SET llavetaxonomiacatvalidovinculo=MD5(CONCAT(reinocatvalido,sistemaclasificacionreinocatvalido,divisionphylumcatvalido,sistemaclasificaciondivisionphylumcatvalido,clasecatvalido,sistemaclasificacionclasecatvalido,ordencatvalido,sistemaclasificacionordencatvalido,
subordencatvalido,sistemaclasificacionsubordencatvalido,familiacatvalido,sistemaclasificacionfamiliacatvalido,estatusfamiliacatvalido,subfamiliacatvalido,sistemaclasificacionsubfamiliacatvalido,estatussubfamiliacatvalido,tribucatvalido,sistemaclasificaciontribucatvalido,
estatustribucatvalido,generocatvalido,sistemaclasificaciongenerocatvalido,autoraniogenerocatvalido,estatusgenerocatvalido,subgenerocatvalido,sistemaclasificacionsubgenerocatvalido,autoraniosubgenerocatvalido,estatussubgenerocatvalido,epitetoespecificocatvalido,catdiccespeciecatvalido,
autoranioespeciecatvalido,estatusespeciecatvalido,categoriainfraespeciecatvalido,epitetoinfraespecificocatvalido,catdiccinfraespeciecatvalido,autoranioinfraespeciecatvalido,estatusinfraespeciecatvalido,categoriainfraespecie2catvalido,epitetoinfraespecifico2catvalido,
catdiccinfraespecie2catvalido,autoranioinfraespecie2catvalido,estatusinfraespecie2catvalido,idnombrecatvalido,cattaxcatvalido,catalogocatvalido,fuentecatvalido,categoriavalidocatscat,nombrevalidocatscat,estatusvalidocatscat,autoridadvalidocatscat))
WHERE comentarioscatvalido NOT LIKE "%Validado completamente con CAT%" and comentarioscatvalido<>'';

TRUNCATE TABLE snibdtap.si_ousp_nombrevinculo_noborrar;

ALTER TABLE snibdtap.si_ousp_nombrevinculo_noborrar AUTO_INCREMENT=5000000;


/*Pasamos los datos de nombrecat por vinculo a la tabla nombrevinculo */
insert into snibdtap.si_ousp_nombrevinculo_noborrar(llavetaxonomiacat,reinocat,sistemaclasificacionreinocat,divisionphylumcat,sistemaclasificaciondivisionphylumcat,clasecat,sistemaclasificacionclasecat,ordencat,sistemaclasificacionordencat,subordencat,sistemaclasificacionsubordencat,familiacat,sistemaclasificacionfamiliacat,estatusfamiliacat,subfamiliacat,sistemaclasificacionsubfamiliacat,estatussubfamiliacat,tribucat,sistemaclasificaciontribucat,estatustribucat,generocat,sistemaclasificaciongenerocat,autoraniogenerocat,estatusgenerocat,subgenerocat,sistemaclasificacionsubgenerocat,autoraniosubgenerocat,estatussubgenerocat,epitetoespecificocat,catdiccespeciecat,autoranioespeciecat,estatusespeciecat,categoriainfraespeciecat,epitetoinfraespecificocat,catdiccinfraespeciecat,autoranioinfraespeciecat,estatusinfraespeciecat,categoriainfraespecie2cat,epitetoinfraespecifico2cat,autoranioinfraespecie2cat,estatusinfraespecie2cat,catdiccinfraespecie2cat,idnombrecat,cattaxcat,catalogocat,fuentecat,categoriacatscat,nombrecatscat,estatuscatscat,autoridadcatscat)
select llavetaxonomiacatvinculo,reinocat,sistemaclasificacionreinocat,divisionphylumcat,sistemaclasificaciondivisionphylumcat,clasecat,sistemaclasificacionclasecat,ordencat,sistemaclasificacionordencat,subordencat,sistemaclasificacionsubordencat,familiacat,sistemaclasificacionfamiliacat,estatusfamiliacat,subfamiliacat,sistemaclasificacionsubfamiliacat,estatussubfamiliacat,tribucat,sistemaclasificaciontribucat,estatustribucat,generocat,sistemaclasificaciongenerocat,autoraniogenerocat,estatusgenerocat,subgenerocat,sistemaclasificacionsubgenerocat,autoraniosubgenerocat,estatussubgenerocat,epitetoespecificocat,catdiccespeciecat,autoranioespeciecat,estatusespeciecat,categoriainfraespeciecat,epitetoinfraespecificocat,catdiccinfraespeciecat,autoranioinfraespeciecat,estatusinfraespeciecat,categoriainfraespecie2cat,epitetoinfraespecifico2cat,autoranioinfraespecie2cat,estatusinfraespecie2cat,catdiccinfraespecie2cat,idnombrecat,cattaxcat,catalogocat,fuentecat,categoriacatscat,nombrecatscat,estatuscatscat,autoridadcatscat
from nombre_integracion2026.si_ousp_nombrecopia
where llavetaxonomiacatvinculo<>''
group by llavetaxonomiacatvinculo;

/*Pasamos los datos de nombrecat por vinculo a la tabla nombrevinculo */
insert into snibdtap.si_ousp_nombrevinculo_noborrar(llavetaxonomiacat,reinocat,sistemaclasificacionreinocat,divisionphylumcat,sistemaclasificaciondivisionphylumcat,clasecat,sistemaclasificacionclasecat,ordencat,sistemaclasificacionordencat,subordencat,sistemaclasificacionsubordencat,familiacat,sistemaclasificacionfamiliacat,estatusfamiliacat,subfamiliacat,sistemaclasificacionsubfamiliacat,estatussubfamiliacat,tribucat,sistemaclasificaciontribucat,estatustribucat,generocat,sistemaclasificaciongenerocat,autoraniogenerocat,estatusgenerocat,subgenerocat,sistemaclasificacionsubgenerocat,autoraniosubgenerocat,estatussubgenerocat,epitetoespecificocat,catdiccespeciecat,autoranioespeciecat,estatusespeciecat,categoriainfraespeciecat,epitetoinfraespecificocat,catdiccinfraespeciecat,autoranioinfraespeciecat,estatusinfraespeciecat,categoriainfraespecie2cat,epitetoinfraespecifico2cat,autoranioinfraespecie2cat,estatusinfraespecie2cat,catdiccinfraespecie2cat,idnombrecat,cattaxcat,catalogocat,fuentecat,categoriacatscat,nombrecatscat,estatuscatscat,autoridadcatscat)
select llavetaxonomiacatvalidovinculo,reinocatvalido,sistemaclasificacionreinocatvalido,divisionphylumcatvalido,sistemaclasificaciondivisionphylumcatvalido,clasecatvalido,sistemaclasificacionclasecatvalido,ordencatvalido,sistemaclasificacionordencatvalido,subordencatvalido,sistemaclasificacionsubordencatvalido,familiacatvalido,sistemaclasificacionfamiliacatvalido,estatusfamiliacatvalido,subfamiliacatvalido,sistemaclasificacionsubfamiliacatvalido,estatussubfamiliacatvalido,tribucatvalido,sistemaclasificaciontribucatvalido,estatustribucatvalido,generocatvalido,sistemaclasificaciongenerocatvalido,autoraniogenerocatvalido,estatusgenerocatvalido,subgenerocatvalido,sistemaclasificacionsubgenerocatvalido,autoraniosubgenerocatvalido,estatussubgenerocatvalido,epitetoespecificocatvalido,catdiccespeciecatvalido,autoranioespeciecatvalido,estatusespeciecatvalido,categoriainfraespeciecatvalido,epitetoinfraespecificocatvalido,catdiccinfraespeciecatvalido,autoranioinfraespeciecatvalido,estatusinfraespeciecatvalido,categoriainfraespecie2catvalido,
epitetoinfraespecifico2catvalido,autoranioinfraespecie2catvalido,estatusinfraespecie2catvalido,catdiccinfraespecie2catvalido,idnombrecatvalido,cattaxcatvalido,catalogocatvalido,fuentecatvalido,categoriavalidocatscat,nombrevalidocatscat,estatusvalidocatscat,autoridadvalidocatscat
from nombre_integracion2026.si_ousp_nombrecopia
where llavetaxonomiacatvalidovinculo not in (select llavetaxonomiacat from snibdtap.si_ousp_nombrevinculo_noborrar) and llavetaxonomiacatvalidovinculo<>''
group by llavetaxonomiacatvalidovinculo;

/* Creamos la tabla TTN_snib que es en donde tendremos los registro de la TTN y nombrevinculo */
CREATE TABLE nombre_integracion2026._TransformaTablaNombre_snib (
  `IdNombre` int(11) NOT NULL DEFAULT 0,
  `IdNombreRel` int(11) DEFAULT NULL,
  `IdCAT` varchar(50) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `UltimaCategoriaTaxonomica` varchar(50) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `Taxon` varchar(100) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `TaxonConSubgenero` varchar(100) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `TaxonCompleto` varchar(100) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `EstatusTaxon` varchar(15) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `AutorTaxon` varchar(255) COLLATE utf8_bin NOT NULL DEFAULT '',
  `SistClasCatDiccTaxon` varchar(512) COLLATE utf8_bin NOT NULL DEFAULT '',
  `Fuente` varchar(255) COLLATE utf8_bin NOT NULL DEFAULT '',
  `GrupoSCAT` varchar(50) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `Homonimos` varchar(1024) CHARACTER SET utf8 NOT NULL,
  `Reino` varchar(50) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `SistClasCatDiccReino` varchar(512) COLLATE utf8_bin NOT NULL DEFAULT '',
  `AutoridadReino` tinytext COLLATE utf8_bin NOT NULL,
  `Divisionphylum` varchar(50) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `SistClasCatDiccDivisionphylum` varchar(512) COLLATE utf8_bin NOT NULL DEFAULT '',
  `AutoridadDivisionphylum` tinytext COLLATE utf8_bin NOT NULL,
  `Clase` varchar(50) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `SistClasCatDiccClase` varchar(512) COLLATE utf8_bin NOT NULL DEFAULT '',
  `AutoridadClase` tinytext COLLATE utf8_bin NOT NULL,
  `Orden` varchar(50) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `SistClasCatDiccOrden` varchar(512) COLLATE utf8_bin NOT NULL DEFAULT '',
  `AutoridadOrden` tinytext COLLATE utf8_bin NOT NULL,
  `Suborden` varchar(50) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `SistClasCatDiccSuborden` varchar(512) COLLATE utf8_bin NOT NULL DEFAULT '',
  `AutoridadSuborden` tinytext COLLATE utf8_bin NOT NULL,
  `Familia` varchar(50) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `SistClasCatDiccFamilia` varchar(512) COLLATE utf8_bin NOT NULL DEFAULT '',
  `AutoridadFamilia` tinytext COLLATE utf8_bin NOT NULL,
  `EstatusFamilia` varchar(20) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `Subfamilia` varchar(50) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `SistClasCatDiccSubfamilia` varchar(512) COLLATE utf8_bin NOT NULL DEFAULT '',
  `AutoridadSubfamilia` tinytext COLLATE utf8_bin NOT NULL,
  `EstatusSubfamilia` varchar(20) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `Tribu` varchar(50) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `SistClasCatDiccTribu` varchar(512) COLLATE utf8_bin NOT NULL DEFAULT '',
  `AutoridadTribu` tinytext COLLATE utf8_bin NOT NULL,
  `EstatusTribu` varchar(20) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `Genero` varchar(50) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `SistClasCatDiccGenero` varchar(512) COLLATE utf8_bin NOT NULL DEFAULT '',
  `AutoridadGenero` tinytext COLLATE utf8_bin NOT NULL,
  `EstatusGenero` varchar(20) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `Subgenero` varchar(50) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `SistClasCatDiccSubgenero` varchar(512) COLLATE utf8_bin NOT NULL DEFAULT '',
  `AutoridadSubgenero` tinytext COLLATE utf8_bin NOT NULL,
  `EstatusSubgenero` varchar(20) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `Especie_epiteto` varchar(50) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `SistClasCatDiccEspecie_epiteto` varchar(512) COLLATE utf8_bin NOT NULL DEFAULT '',
  `EstatusEspecie_epiteto` varchar(15) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `AutoridadEspecie_epiteto` varchar(255) COLLATE utf8_bin NOT NULL DEFAULT '',
  `Categinfra` varchar(50) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `Nombreinfra` varchar(50) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `SistClasCatDiccNombreinfra` varchar(512) COLLATE utf8_bin NOT NULL DEFAULT '',
  `EstatusCategInfra` varchar(15) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `AutoridadCategInfra` tinytext COLLATE utf8_bin NOT NULL,
  `CategSubInfra` varchar(50) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `NombreSubInfra` varchar(50) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `SistClasCatDiccNombreSubInfra` varchar(512) COLLATE utf8_bin NOT NULL DEFAULT '',
  `EstatusCategSubInfra` varchar(15) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `AutoridadCategSubInfra` tinytext COLLATE utf8_bin NOT NULL,
  `IdCATValido` varchar(50) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `Catalogo` varchar(50) COLLATE utf8_bin NOT NULL DEFAULT '',
  `CategoriaTaxon` varchar(20) COLLATE utf8_bin NOT NULL DEFAULT '',
  `llavetaxonomiacat` varchar(32) COLLATE utf8_bin NOT NULL DEFAULT '',
  `llavetaxonomiasubgrupo` varchar(32) COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT 'llave que se utiliza para revisar si hubo cambios en taxa que afectenalsubgrupo',
  PRIMARY KEY (`IdNombre`),
  KEY idx_idcat(IdCAT)
) ENGINE=Aria DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci PAGE_CHECKSUM=1;

insert into nombre_integracion2026._TransformaTablaNombre_snib(IdNombre,IdNombreRel,IdCAT,UltimaCategoriaTaxonomica,Taxon,TaxonConSubgenero,TaxonCompleto,EstatusTaxon,AutorTaxon,SistClasCatDiccTaxon,Fuente,GrupoSCAT,Homonimos,Reino,SistClasCatDiccReino,AutoridadReino,Divisionphylum,SistClasCatDiccDivisionphylum,AutoridadDivisionphylum,Clase,SistClasCatDiccClase,AutoridadClase,Orden,SistClasCatDiccOrden,AutoridadOrden,Suborden,SistClasCatDiccSuborden,AutoridadSuborden,Familia,SistClasCatDiccFamilia,AutoridadFamilia,EstatusFamilia,Subfamilia,SistClasCatDiccSubfamilia,AutoridadSubfamilia,EstatusSubfamilia,Tribu,SistClasCatDiccTribu,AutoridadTribu,EstatusTribu,Genero,SistClasCatDiccGenero,AutoridadGenero,EstatusGenero,Subgenero,SistClasCatDiccSubgenero,AutoridadSubgenero,EstatusSubgenero,Especie_epiteto,SistClasCatDiccEspecie_epiteto,EstatusEspecie_epiteto,AutoridadEspecie_epiteto,Categinfra,Nombreinfra,SistClasCatDiccNombreinfra,EstatusCategInfra,AutoridadCategInfra,CategSubInfra,NombreSubInfra,SistClasCatDiccNombreSubInfra,EstatusCategSubInfra,AutoridadCategSubInfra,IdCATValido,Catalogo,CategoriaTaxon)
select IdNombre,IdNombreRel,IdCAT,UltimaCategoriaTaxonomica,Taxon,TaxonConSubgenero,TaxonCompleto,EstatusTaxon,AutorTaxon,SistClasCatDiccTaxon,Fuente,GrupoSCAT,Homonimos,Reino,SistClasCatDiccReino,AutoridadReino,Divisionphylum,SistClasCatDiccDivisionphylum,AutoridadDivisionphylum,Clase,SistClasCatDiccClase,AutoridadClase,Orden,SistClasCatDiccOrden,AutoridadOrden,Suborden,SistClasCatDiccSuborden,AutoridadSuborden,Familia,SistClasCatDiccFamilia,AutoridadFamilia,EstatusFamilia,Subfamilia,SistClasCatDiccSubfamilia,AutoridadSubfamilia,EstatusSubfamilia,Tribu,SistClasCatDiccTribu,AutoridadTribu,EstatusTribu,Genero,SistClasCatDiccGenero,AutoridadGenero,EstatusGenero,Subgenero,SistClasCatDiccSubgenero,AutoridadSubgenero,EstatusSubgenero,Especie_epiteto,SistClasCatDiccEspecie_epiteto,EstatusEspecie_epiteto,AutoridadEspecie_epiteto,Categinfra,Nombreinfra,SistClasCatDiccNombreinfra,EstatusCategInfra,AutoridadCategInfra,CategSubInfra,NombreSubInfra,SistClasCatDiccNombreSubInfra,EstatusCategSubInfra,AutoridadCategSubInfra,IdCATValido,Fuente,UltimaCategoriaTaxonomica
from catalogocentralizado._TransformaTablaNombre;

/*Agregamos en la _TTN_snib recien creada los registros que no estan en el catalogo */
insert into nombre_integracion2026._TransformaTablaNombre_snib(idnombre,Reino,SistClasCatDiccTaxon,Homonimos,AutoridadReino,AutoridadDivisionphylum,AutoridadClase,AutoridadOrden,AutoridadSuborden,AutoridadFamilia,AutoridadSubfamilia,AutoridadTribu,SistClasCatDiccReino,DivisionPhylum,SistClasCatDiccDivisionPhylum,clase,SistClasCatDiccclase,orden,SistClasCatDiccorden,suborden,SistClasCatDiccsuborden,familia,SistClasCatDiccfamilia,Estatusfamilia,subfamilia,SistClasCatDiccsubfamilia,Estatussubfamilia,tribu,SistClasCatDicctribu,Estatustribu,genero,SistClasCatDiccGenero,AutoridadGenero,EstatusGenero,subgenero,SistClasCatDiccsubgenero,Autoridadsubgenero,Estatussubgenero,especie_epiteto,SistClasCatDiccEspecie_epiteto,AutoridadEspecie_epiteto,EstatusEspecie_epiteto,CategInfra,NombreInfra,SistClasCatDiccNombreInfra,AutoridadCategInfra,EstatusCategInfra,CategSubinfra,NombreSubinfra,SistClasCatDiccNombreSubinfra,AutoridadCategSubinfra,EstatusCategSubinfra,IdCAT,Catalogo,CategoriaTaxon,UltimaCategoriaTaxonomica,Fuente,TaxonConsubgenero,EstatusTaxon,AutorTaxon,llavetaxonomiacat)
select idnombrevinculo,reinocat,'' as SistClasCatDiccTaxon,'' as Homonimos,'' as AutoridadReino,'' as AutoridadDivisionphylum,'' as AutoridadClase,'' as AutoridadOrden,'' as AutoridadSuborden,'' as AutoridadFamilia,'' as AutoridadSubfamilia,'' as AutoridadTribu,sistemaclasificacionreinocat,divisionphylumcat,sistemaclasificaciondivisionphylumcat,clasecat,
sistemaclasificacionclasecat,ordencat,sistemaclasificacionordencat,subordencat,sistemaclasificacionsubordencat,familiacat,sistemaclasificacionfamiliacat,estatusfamiliacat,subfamiliacat,sistemaclasificacionsubfamiliacat,estatussubfamiliacat,tribucat,sistemaclasificaciontribucat,estatustribucat,generocat,sistemaclasificaciongenerocat,autoraniogenerocat,estatusgenerocat,subgenerocat,sistemaclasificacionsubgenerocat,autoraniosubgenerocat,estatussubgenerocat,epitetoespecificocat,catdiccespeciecat,autoranioespeciecat,estatusespeciecat,categoriainfraespeciecat,epitetoinfraespecificocat,catdiccinfraespeciecat,autoranioinfraespeciecat,estatusinfraespeciecat,categoriainfraespecie2cat,epitetoinfraespecifico2cat,catdiccinfraespecie2cat,autoranioinfraespecie2cat,estatusinfraespecie2cat,idnombrecat,catalogocat,categoriacatscat,cattaxcat,fuentecat,nombrecatscat,estatuscatscat,autoridadcatscat,llavetaxonomiacat
from snibdtap.si_ousp_nombrevinculo_noborrar;

/* Agregamos el valor 0 para poder realizar el inner join y no el left join, para aquellos registros que no tengan un nombre relacionado en la tabla _TransformaTablaNombre_snib */
insert into nombre_integracion2026._TransformaTablaNombre_snib(idnombre,Reino,SistClasCatDiccTaxon,Homonimos,AutoridadReino,AutoridadDivisionphylum,AutoridadClase,AutoridadOrden,AutoridadSuborden,AutoridadFamilia,AutoridadSubfamilia,AutoridadTribu,SistClasCatDiccReino,DivisionPhylum,SistClasCatDiccDivisionPhylum,clase,SistClasCatDiccclase,orden,SistClasCatDiccorden,suborden,SistClasCatDiccsuborden,familia,SistClasCatDiccfamilia,Estatusfamilia,subfamilia,SistClasCatDiccsubfamilia,Estatussubfamilia,tribu,SistClasCatDicctribu,Estatustribu,genero,SistClasCatDiccGenero,AutoridadGenero,EstatusGenero,subgenero,SistClasCatDiccsubgenero,Autoridadsubgenero,Estatussubgenero,especie_epiteto,SistClasCatDiccEspecie_epiteto,AutoridadEspecie_epiteto,EstatusEspecie_epiteto,CategInfra,NombreInfra,SistClasCatDiccNombreInfra,AutoridadCategInfra,EstatusCategInfra,CategSubinfra,NombreSubinfra,SistClasCatDiccNombreSubinfra,AutoridadCategSubinfra,EstatusCategSubinfra,IdCAT,Catalogo,CategoriaTaxon,UltimaCategoriaTaxonomica,Fuente,TaxonConsubgenero,EstatusTaxon,AutorTaxon,llavetaxonomiacat)
values(0,'','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','');

/* Actualizamos el idnombre para los registros validados completamente con CAT de la tabla nombretaxonomia*/
UPDATE nombre_integracion2026.nombre n inner join nombre_integracion2026._TransformaTablaNombre_snib t on n.idnombrecat=t.idcat
set n.idnombre=t.idnombre
where comentarioscat like "%Validado completamente con CAT%" and t.idnombre<5000000;

/* Actualizamos el idnombre para los registros validados completamente con CAT */
UPDATE nombre_integracion2026.si_ousp_nombrecopia n inner join nombre_integracion2026._TransformaTablaNombre_snib t on n.idnombrecat=t.idcat
set n.idnombre=t.idnombre
where comentarioscat like "%Validado completamente con CAT%" and t.idnombre<5000000;

/* Actualizamos el idnombrevalido para los registros validados completamente con CAT  de la tabla nombre_taxonomia*/
UPDATE nombre_integracion2026.nombre n inner join nombre_integracion2026._TransformaTablaNombre_snib t on n.idnombrecatvalido=t.idcat
set n.idnombrevalido=t.idnombre
where comentarioscatvalido like "%Validado completamente con CAT%" and t.idnombre<5000000;

/* Actualizamos el idnombrevalido para los registros validados completamente con CAT */
UPDATE nombre_integracion2026.si_ousp_nombrecopia n inner join nombre_integracion2026._TransformaTablaNombre_snib t on n.idnombrecatvalido=t.idcat
set n.idnombrevalido=t.idnombre
where comentarioscatvalido like "%Validado completamente con CAT%" and t.idnombre<5000000;

/*Actualizamos el idnombre para los registros no validados completamente con cat */
update nombre_integracion2026.si_ousp_nombrecopia n inner join snibdtap.si_ousp_nombrevinculo_noborrar nv on n.llavetaxonomiacatvinculo=nv.llavetaxonomiacat
set n.idnombre=nv.idnombrevinculo where n.comentarioscat NOT LIKE "%Validado completamente con CAT%" and n.comentarioscat<>'';

/*Actualizamos el idnombrevalido para los registros no validados completamente con cat */
update nombre_integracion2026.si_ousp_nombrecopia n inner join snibdtap.si_ousp_nombrevinculo_noborrar nv on n.llavetaxonomiacatvalidovinculo=nv.llavetaxonomiacat
set n.idnombrevalido=nv.idnombrevinculo where n.comentarioscatvalido NOT LIKE "%Validado completamente con CAT%" and n.comentarioscatvalido<>'';

/* Actualizamos el idnombreRel en la _TTN_snib para los registros originales de la _TTN que son aceptados o válidos */
UPDATE nombre_integracion2026._TransformaTablaNombre_snib
set IdNombreRel=IdNombre
where estatustaxon in ('aceptado','válido') and Idnombre<5000000;

/* Simulamos la relacion en la tabla _TTN_snib para los registros no validados con CAT */
update nombre_integracion2026.si_ousp_nombrecopia n inner join nombre_integracion2026._TransformaTablaNombre_snib t on n.idnombre=t.IdNombre
set t.IdNombreRel=n.idnombrevalido
where n.idnombre>=5000000;


update nombre_integracion2026._TransformaTablaNombre_snib
set IdNombreRel=0
where IdnombreRel is null;

update nombre_integracion2026.si_ousp_nombrecopia s inner join nombre_integracion2026.nombre n on s.llavenombre=n.llavenombre
set n.idnombre=s.idnombre,
n.idnombrevalido=s.idnombrevalido;

DROP TABLE IF EXISTS nombre_integracion2026.si_ousp_nombrecopia;

CREATE 
    ALGORITHM = UNDEFINED 
    DEFINER = `si`@`%` 
    SQL SECURITY DEFINER
VIEW `v_nombrecatvalido` AS
    SELECT 
        `a`.`IdNombre` AS `idnombre`,
        `b`.`IdCAT` AS `idnombrecatvalido`,
        `b`.`UltimaCategoriaTaxonomica` AS `cattaxcatvalido`,
        `b`.`Catalogo` AS `catalogocatvalido`,
        `b`.`Fuente` AS `fuentecatvalido`,
        `b`.`CategoriaTaxon` AS `categoriavalidocatscat`,
        `b`.`TaxonConSubgenero` AS `nombrevalidocatscat`,
        `b`.`EstatusTaxon` AS `estatusvalidocatscat`,
        `b`.`AutorTaxon` AS `autoridadvalidocatscat`,
        `b`.`Reino` AS `reinocatvalido`,
        `b`.`SistClasCatDiccReino` AS `sistemaclasificacionReinocatvalido`,
        `b`.`Divisionphylum` AS `divisionphylumcatvalido`,
        `b`.`SistClasCatDiccDivisionphylum` AS `sistemaclasificaciondivisionphylumcatvalido`,
        `b`.`Clase` AS `clasecatvalido`,
        `b`.`SistClasCatDiccClase` AS `sistemaclasificacionclasecatvalido`,
        `b`.`Orden` AS `ordencatvalido`,
        `b`.`SistClasCatDiccOrden` AS `sistemaclasificacionordencatvalido`,
        `b`.`Suborden` AS `subordencatvalido`,
        `b`.`SistClasCatDiccSuborden` AS `sistemaclasificacionsubordencatvalido`,
        `b`.`Familia` AS `familiacatvalido`,
        `b`.`SistClasCatDiccFamilia` AS `sistemaclasificacionfamiliacatvalido`,
        `b`.`EstatusFamilia` AS `estatusfamiliacatvalido`,
        `b`.`Subfamilia` AS `subfamiliacatvalido`,
        `b`.`SistClasCatDiccSubfamilia` AS `sistemaclasificacionsubfamiliacatvalido`,
        `b`.`EstatusSubfamilia` AS `Estatussubfamiliacatvalido`,
        `b`.`Tribu` AS `tribucatvalido`,
        `b`.`SistClasCatDiccTribu` AS `sistemaclasificaciontribucatvalido`,
        `b`.`EstatusTribu` AS `estatustribucatvalido`,
        `b`.`Genero` AS `generocatvalido`,
        `b`.`SistClasCatDiccGenero` AS `sistemaclasificaciongenerocatvalido`,
        `b`.`EstatusGenero` AS `estatusgenerocatvalido`,
        `b`.`AutoridadGenero` AS `autoraniogenerocatvalido`,
        `b`.`Subgenero` AS `subgenerocatvalido`,
        `b`.`SistClasCatDiccSubgenero` AS `sistemaclasificacionsubgenerocatvalido`,
        `b`.`AutoridadSubgenero` AS `autoraniosubgenerocatvalido`,
        `b`.`EstatusSubgenero` AS `estatussubgenerocatvalido`,
        `b`.`Especie_epiteto` AS `epitetoespecificocatvalido`,
        `b`.`SistClasCatDiccEspecie_epiteto` AS `catdiccespeciecatvalido`,
        `b`.`EstatusEspecie_epiteto` AS `estatusespeciecatvalido`,
        `b`.`AutoridadEspecie_epiteto` AS `autoranioespeciecatvalido`,
        `b`.`Categinfra` AS `categoriainfraespeciecatvalido`,
        `b`.`Nombreinfra` AS `epitetoinfraespecificocatvalido`,
        `b`.`SistClasCatDiccNombreinfra` AS `catdiccinfraespeciecatvalido`,
        `b`.`EstatusCategInfra` AS `estatusinfraespeciecatvalido`,
        `b`.`AutoridadCategInfra` AS `autoranioinfraespeciecatvalido`,
        `b`.`CategSubInfra` AS `categoriainfraespecie2catvalido`,
        `b`.`NombreSubInfra` AS `epitetoinfraespecifico2catvalido`,
        `b`.`SistClasCatDiccNombreSubInfra` AS `catdiccinfraespecie2catvalido`,
        `b`.`EstatusCategSubInfra` AS `estatusinfraespecie2catvalido`,
        `b`.`AutoridadCategSubInfra` AS `autoranioinfraespecie2catvalido`
    FROM
        (`_TransformaTablaNombre_snib` `a`
        JOIN `_TransformaTablaNombre_snib` `b` ON ((`a`.`IdNombreRel` = `b`.`IdNombre`)));


CREATE 
    ALGORITHM = UNDEFINED 
    DEFINER = `si`@`%` 
    SQL SECURITY DEFINER
VIEW `nombreview` AS
    SELECT 
        `n`.`llavenombre` AS `llavenombre`,
        `n`.`grupo` AS `grupo`,
        `n`.`subgrupo` AS `subgrupo`,
        `a`.`Reino` AS `reinocat`,
        `a`.`SistClasCatDiccReino` AS `sistemaclasificacionreinocat`,
        `a`.`Divisionphylum` AS `divisionphylumcat`,
        `a`.`SistClasCatDiccDivisionphylum` AS `sistemaclasificaciondivisionphylumcat`,
        `a`.`Clase` AS `clasecat`,
        `a`.`SistClasCatDiccClase` AS `sistemaclasificacionclasecat`,
        `a`.`Orden` AS `ordencat`,
        `a`.`SistClasCatDiccOrden` AS `sistemaclasificacionordencat`,
        `a`.`Suborden` AS `subordencat`,
        `a`.`SistClasCatDiccSuborden` AS `sistemaclasificacionsubordencat`,
        `a`.`Familia` AS `familiacat`,
        `a`.`SistClasCatDiccFamilia` AS `sistemaclasificacionfamiliacat`,
        `a`.`EstatusFamilia` AS `estatusfamiliacat`,
        `a`.`Subfamilia` AS `subfamiliacat`,
        `a`.`SistClasCatDiccSubfamilia` AS `sistemaclasificacionsubfamiliacat`,
        `a`.`EstatusSubfamilia` AS `estatussubfamiliacat`,
        `a`.`Tribu` AS `tribucat`,
        `a`.`SistClasCatDiccTribu` AS `sistemaclasificaciontribucat`,
        `a`.`EstatusTribu` AS `estatustribucat`,
        `a`.`Genero` AS `generocat`,
        `a`.`SistClasCatDiccGenero` AS `sistemaclasificaciongenerocat`,
        `a`.`EstatusGenero` AS `estatusgenerocat`,
        `a`.`AutoridadGenero` AS `autoraniogenerocat`,
        `a`.`Subgenero` AS `subgenerocat`,
        `a`.`SistClasCatDiccSubgenero` AS `sistemaclasificacionsubgenerocat`,
        `a`.`AutoridadSubgenero` AS `autoraniosubgenerocat`,
        `a`.`EstatusSubgenero` AS `estatussubgenerocat`,
        `a`.`Especie_epiteto` AS `epitetoespecificocat`,
        `a`.`SistClasCatDiccEspecie_epiteto` AS `catdiccespeciecat`,
        `a`.`EstatusEspecie_epiteto` AS `estatusespeciecat`,
        `a`.`AutoridadEspecie_epiteto` AS `autoranioespeciecat`,
        `a`.`Categinfra` AS `categoriainfraespeciecat`,
        `a`.`Nombreinfra` AS `epitetoinfraespecificocat`,
        `a`.`SistClasCatDiccNombreinfra` AS `catdiccinfraespeciecat`,
        `a`.`EstatusCategInfra` AS `estatusinfraespeciecat`,
        `a`.`AutoridadCategInfra` AS `autoranioinfraespeciecat`,
        `a`.`CategSubInfra` AS `categoriainfraespecie2cat`,
        `a`.`NombreSubInfra` AS `epitetoinfraespecifico2cat`,
        `a`.`SistClasCatDiccNombreSubInfra` AS `catdiccinfraespecie2cat`,
        `a`.`EstatusCategSubInfra` AS `estatusinfraespecie2cat`,
        `a`.`AutoridadCategSubInfra` AS `autoranioinfraespecie2cat`,
        `a`.`IdCAT` AS `idnombrecat`,
        `a`.`UltimaCategoriaTaxonomica` AS `cattaxcat`,
        `a`.`Catalogo` AS `catalogocat`,
        `n`.`comentarioscat` AS `comentarioscat`,
        `a`.`Fuente` AS `fuentecat`,
        `n`.`reinooriginal` AS `reinooriginal`,
        `n`.`divisionphylumoriginal` AS `divisionphylumoriginal`,
        `n`.`claseoriginal` AS `claseoriginal`,
        `n`.`ordenoriginal` AS `ordenoriginal`,
        `n`.`autoranioordenoriginal` AS `autoranioordenoriginal`,
        `n`.`subordenoriginal` AS `subordenoriginal`,
        `n`.`familiaoriginal` AS `familiaoriginal`,
        `n`.`sistemaclasificacionfamiliaoriginal` AS `sistemaclasificacionfamiliaoriginal`,
        `n`.`autoraniofamiliaoriginal` AS `autoraniofamiliaoriginal`,
        `n`.`subfamiliaoriginal` AS `subfamiliaoriginal`,
        `n`.`tribuoriginal` AS `tribuoriginal`,
        `n`.`generooriginal` AS `generooriginal`,
        `n`.`catdiccgenerooriginal` AS `catdiccgenerooriginal`,
        `n`.`autoraniogenerooriginal` AS `autoraniogenerooriginal`,
        `n`.`estatusgenerooriginal` AS `estatusgenerooriginal`,
        `n`.`subgenerooriginal` AS `subgenerooriginal`,
        `n`.`epitetoespecificooriginal` AS `epitetoespecificooriginal`,
        `n`.`autoranioespecieoriginal` AS `autoranioespecieoriginal`,
        `n`.`catdiccespecieoriginal` AS `catdiccespecieoriginal`,
        `n`.`estatusespecieoriginal` AS `estatusespecieoriginal`,
        `n`.`categoriainfraespecieoriginal` AS `categoriainfraespecieoriginal`,
        `n`.`epitetoinfraespecificooriginal` AS `epitetoinfraespecificooriginal`,
        `n`.`autoranioinfraespecieoriginal` AS `autoranioinfraespecieoriginal`,
        `n`.`catdiccinfraespecieoriginal` AS `catdiccinfraespecieoriginal`,
        `n`.`estatusinfraespecieoriginal` AS `estatusinfraespecieoriginal`,
        `n`.`categoriainfraespecieoriginal2` AS `categoriainfraespecieoriginal2`,
        `n`.`epitetoinfraespecificooriginal2` AS `epitetoinfraespecificooriginal2`,
        `n`.`autoranioinfraespecieoriginal2` AS `autoranioinfraespecieoriginal2`,
        `n`.`catdiccinfraespecieoriginal2` AS `catdiccinfraespecieoriginal2`,
        `n`.`estatusinfraespecieoriginal2` AS `estatusinfraespecieoriginal2`,
        `n`.`citanomenclaturaloriginal` AS `citanomenclaturaloriginal`,
        `n`.`anotaciontaxonoriginal` AS `anotaciontaxonoriginal`,
        `n`.`idnombrebdmigrada` AS `idnombrebdmigrada`,
        `n`.`proyecto` AS `proyecto`,
        `n`.`clavebasedatos` AS `clavebasedatos`,
        `n`.`identificacionarchivo` AS `identificacionarchivo`,
        `n`.`rutabd` AS `rutabd`,
        `n`.`difvalidaciontax` AS `difvalidaciontax`,
        `n`.`distribucionnom2010` AS `distribucionnom2010`,
        `n`.`taxonextinto` AS `taxonextinto`,
        `b`.`reinocatvalido` AS `reinocatvalido`,
        `b`.`sistemaclasificacionReinocatvalido` AS `sistemaclasificacionreinocatvalido`,
        `b`.`divisionphylumcatvalido` AS `divisionphylumcatvalido`,
        `b`.`sistemaclasificaciondivisionphylumcatvalido` AS `sistemaclasificaciondivisionphylumcatvalido`,
        `b`.`clasecatvalido` AS `clasecatvalido`,
        `b`.`sistemaclasificacionclasecatvalido` AS `sistemaclasificacionclasecatvalido`,
        `b`.`ordencatvalido` AS `ordencatvalido`,
        `b`.`sistemaclasificacionordencatvalido` AS `sistemaclasificacionordencatvalido`,
        `b`.`subordencatvalido` AS `subordencatvalido`,
        `b`.`sistemaclasificacionsubordencatvalido` AS `sistemaclasificacionsubordencatvalido`,
        `b`.`familiacatvalido` AS `familiacatvalido`,
        `b`.`sistemaclasificacionfamiliacatvalido` AS `sistemaclasificacionfamiliacatvalido`,
        `b`.`estatusfamiliacatvalido` AS `estatusfamiliacatvalido`,
        `b`.`subfamiliacatvalido` AS `subfamiliacatvalido`,
        `b`.`sistemaclasificacionsubfamiliacatvalido` AS `sistemaclasificacionsubfamiliacatvalido`,
        `b`.`Estatussubfamiliacatvalido` AS `Estatussubfamiliacatvalido`,
        `b`.`tribucatvalido` AS `tribucatvalido`,
        `b`.`sistemaclasificaciontribucatvalido` AS `sistemaclasificaciontribucatvalido`,
        `b`.`estatustribucatvalido` AS `estatustribucatvalido`,
        `b`.`generocatvalido` AS `generocatvalido`,
        `b`.`sistemaclasificaciongenerocatvalido` AS `sistemaclasificaciongenerocatvalido`,
        `b`.`estatusgenerocatvalido` AS `estatusgenerocatvalido`,
        `b`.`autoraniogenerocatvalido` AS `autoraniogenerocatvalido`,
        `b`.`subgenerocatvalido` AS `subgenerocatvalido`,
        `b`.`sistemaclasificacionsubgenerocatvalido` AS `sistemaclasificacionsubgenerocatvalido`,
        `b`.`autoraniosubgenerocatvalido` AS `autoraniosubgenerocatvalido`,
        `b`.`estatussubgenerocatvalido` AS `estatussubgenerocatvalido`,
        `b`.`epitetoespecificocatvalido` AS `epitetoespecificocatvalido`,
        `b`.`catdiccespeciecatvalido` AS `catdiccespeciecatvalido`,
        `b`.`estatusespeciecatvalido` AS `estatusespeciecatvalido`,
        `b`.`autoranioespeciecatvalido` AS `autoranioespeciecatvalido`,
        `b`.`categoriainfraespeciecatvalido` AS `categoriainfraespeciecatvalido`,
        `b`.`epitetoinfraespecificocatvalido` AS `epitetoinfraespecificocatvalido`,
        `b`.`catdiccinfraespeciecatvalido` AS `catdiccinfraespeciecatvalido`,
        `b`.`estatusinfraespeciecatvalido` AS `estatusinfraespeciecatvalido`,
        `b`.`autoranioinfraespeciecatvalido` AS `autoranioinfraespeciecatvalido`,
        `b`.`categoriainfraespecie2catvalido` AS `categoriainfraespecie2catvalido`,
        `b`.`epitetoinfraespecifico2catvalido` AS `epitetoinfraespecifico2catvalido`,
        `b`.`catdiccinfraespecie2catvalido` AS `catdiccinfraespecie2catvalido`,
        `b`.`estatusinfraespecie2catvalido` AS `estatusinfraespecie2catvalido`,
        `b`.`autoranioinfraespecie2catvalido` AS `autoranioinfraespecie2catvalido`,
        `b`.`idnombrecatvalido` AS `idnombrecatvalido`,
        `b`.`cattaxcatvalido` AS `cattaxcatvalido`,
        `b`.`catalogocatvalido` AS `catalogocatvalido`,
        `n`.`comentarioscatvalido` AS `comentarioscatvalido`,
        `b`.`fuentecatvalido` AS `fuentecatvalido`,
        `n`.`homonimosfamilia` AS `homonimosfamilia`,
        `n`.`homonimosgenero` AS `homonimosgenero`,
        `n`.`homonimosespecie` AS `homonimosespecie`,
        `n`.`homonimosinfraespecie` AS `homonimosinfraespecie`,
        `n`.`homonimosfamiliacatvalido` AS `homonimosfamiliacatvalido`,
        `n`.`homonimosgenerocatvalido` AS `homonimosgenerocatvalido`,
        `n`.`homonimosespeciecatvalido` AS `homonimosespeciecatvalido`,
        `n`.`homonimosinfraespeciecatvalido` AS `homonimosinfraespeciecatvalido`,
        `n`.`estatusinvasora` AS `estatusinvasora`,
        `n`.`ambientenombre` AS `ambientenombre`,
        `n`.`origenambientenombre` AS `origenambientenombre`,
        `n`.`categoriaresidenciaaves` AS `categoriaresidenciaaves`,
        `n`.`prioritarias` AS `prioritarias`,
        `n`.`observacionesprioritarias` AS `observacionesprioritarias`,
        `n`.`nivelprioridad` AS `nivelprioridad`,
        `n`.`formadecrecimiento` AS `formadecrecimiento`,
        `n`.`gruposcat` AS `gruposcat`,
        `n`.`hibrido` AS `hibrido`,
        `n`.`categoriaoriginalscat` AS `categoriaoriginalscat`,
        `n`.`nombreoriginallimpioscat` AS `nombreoriginallimpioscat`,
        `a`.`CategoriaTaxon` AS `categoriacatscat`,
        `a`.`TaxonConSubgenero` AS `nombrecatscat`,
        `a`.`EstatusTaxon` AS `estatuscatscat`,
        `a`.`AutorTaxon` AS `autoridadcatscat`,
        `b`.`categoriavalidocatscat` AS `categoriavalidocatscat`,
        `b`.`nombrevalidocatscat` AS `nombrevalidocatscat`,
        `b`.`estatusvalidocatscat` AS `estatusvalidocatscat`,
        `b`.`autoridadvalidocatscat` AS `autoridadvalidocatscat`,
        `n`.`endemismo` AS `endemismo`,
        `n`.`revisadoenconsultas` AS `revisadoenconsultas`,
        `n`.`ultimafechaactualizacion` AS `ultimafechaactualizacion`,
        `n`.`fechaactualizacion` AS `fechaactualizacion`,
        `n`.`version` AS `version`,
        `n`.`estadoregistro` AS `estadoregistro`
    FROM
        ((`nombre` `n`
        JOIN `_TransformaTablaNombre_snib` `a` ON ((`n`.`idnombre` = `a`.`IdNombre`)))
        LEFT JOIN `v_nombrecatvalido` `b` ON ((`n`.`idnombre` = `b`.`idnombre`)))
    WHERE
        (`n`.`estadoregistro` in ('','En proceso de integración'));
		
		
DELIMITER $$

DROP PROCEDURE IF EXISTS `nombre_integracion2021`.`RevisaDiferenciaNombre` $$
CREATE DEFINER=`si`@`%` PROCEDURE `RevisaDiferenciaNombre`(in campo varchar(200))
BEGIN

DECLARE qry char(200);

      SET @qry=CONCAT('SELECT count(1) FROM nombreview n inner join nombre n1 on n.llavenombre=n1.llavenombre where n.',campo,'<>n1.',campo);
      PREPARE stmt1 FROM @qry;
      EXECUTE stmt1;
      DEALLOCATE PREPARE stmt1;
END $$

DELIMITER ;

DELIMITER $$

DROP PROCEDURE IF EXISTS `nombre_integracion2021`.`RevisaDiferenciaNombre_conllave` $$
CREATE DEFINER=`si`@`%` PROCEDURE `RevisaDiferenciaNombre_conllave`(in campo varchar(200))
BEGIN

DECLARE qry char(200);

      SET @qry=CONCAT('CREATE TABLE ',campo,' as SELECT n.llavenombre,n.',campo,' as campo_subir,n1.',campo,' as campo_snib,n.comentarioscat,n1.comentarioscat as comentarioscat_snib,corte FROM nombreview n inner join nombre n1 on n.llavenombre=n1.llavenombre where n.',campo,'<>n1.',campo);
      PREPARE stmt1 FROM @qry;
      EXECUTE stmt1;
      DEALLOCATE PREPARE stmt1;
END $$

DELIMITER ;
		
		
-- Revisar
call RevisaDiferenciaNombre('reinocat');
call RevisaDiferenciaNombre('sistemaclasificacionreinocat');
call RevisaDiferenciaNombre('divisionphylumcat');
call RevisaDiferenciaNombre('sistemaclasificaciondivisionphylumcat');
call RevisaDiferenciaNombre('clasecat');
call RevisaDiferenciaNombre('sistemaclasificacionclasecat');
call RevisaDiferenciaNombre('ordencat');
call RevisaDiferenciaNombre('sistemaclasificacionordencat');
call RevisaDiferenciaNombre('subordencat');
call RevisaDiferenciaNombre('sistemaclasificacionsubordencat');
call RevisaDiferenciaNombre('familiacat');
call RevisaDiferenciaNombre('sistemaclasificacionfamiliacat');
call RevisaDiferenciaNombre('estatusfamiliacat');
call RevisaDiferenciaNombre('subfamiliacat');
call RevisaDiferenciaNombre('sistemaclasificacionsubfamiliacat');
call RevisaDiferenciaNombre('estatussubfamiliacat');
call RevisaDiferenciaNombre('tribucat');
call RevisaDiferenciaNombre('sistemaclasificaciontribucat');
call RevisaDiferenciaNombre('estatustribucat');
call RevisaDiferenciaNombre('generocat');
call RevisaDiferenciaNombre('sistemaclasificaciongenerocat');
call RevisaDiferenciaNombre('estatusgenerocat');
call RevisaDiferenciaNombre('autoraniogenerocat');
call RevisaDiferenciaNombre('subgenerocat');
call RevisaDiferenciaNombre('sistemaclasificacionsubgenerocat');
call RevisaDiferenciaNombre('autoraniosubgenerocat');
call RevisaDiferenciaNombre('estatussubgenerocat');
call RevisaDiferenciaNombre('epitetoespecificocat');
call RevisaDiferenciaNombre('catdiccespeciecat');
call RevisaDiferenciaNombre('estatusespeciecat');
call RevisaDiferenciaNombre('autoranioespeciecat');
call RevisaDiferenciaNombre('categoriainfraespeciecat');
call RevisaDiferenciaNombre('epitetoinfraespecificocat');
call RevisaDiferenciaNombre('catdiccinfraespeciecat');
call RevisaDiferenciaNombre('estatusinfraespeciecat');
call RevisaDiferenciaNombre('autoranioinfraespeciecat');
call RevisaDiferenciaNombre('categoriainfraespecie2cat');
call RevisaDiferenciaNombre('epitetoinfraespecifico2cat');
call RevisaDiferenciaNombre('catdiccinfraespecie2cat');
call RevisaDiferenciaNombre('estatusinfraespecie2cat');
call RevisaDiferenciaNombre('autoranioinfraespecie2cat');
call RevisaDiferenciaNombre('idnombrecat');
call RevisaDiferenciaNombre('cattaxcat');
call RevisaDiferenciaNombre('catalogocat');
call RevisaDiferenciaNombre('comentarioscat');
call RevisaDiferenciaNombre('fuentecat');
call RevisaDiferenciaNombre('catdiccgenerooriginal');
call RevisaDiferenciaNombre('catdiccespecieoriginal');
call RevisaDiferenciaNombre('categoriainfraespecieoriginal');
call RevisaDiferenciaNombre('catdiccinfraespecieoriginal');
call RevisaDiferenciaNombre('categoriainfraespecieoriginal2');
call RevisaDiferenciaNombre('catdiccinfraespecieoriginal2');
call RevisaDiferenciaNombre('reinocatvalido');
call RevisaDiferenciaNombre('sistemaclasificacionreinocatvalido');
call RevisaDiferenciaNombre('divisionphylumcatvalido');
call RevisaDiferenciaNombre('sistemaclasificaciondivisionphylumcatvalido');
call RevisaDiferenciaNombre('clasecatvalido');
call RevisaDiferenciaNombre('sistemaclasificacionclasecatvalido');
call RevisaDiferenciaNombre('ordencatvalido');
call RevisaDiferenciaNombre('sistemaclasificacionordencatvalido');
call RevisaDiferenciaNombre('subordencatvalido');
call RevisaDiferenciaNombre('sistemaclasificacionsubordencatvalido');
call RevisaDiferenciaNombre('familiacatvalido');
call RevisaDiferenciaNombre('sistemaclasificacionfamiliacatvalido');
call RevisaDiferenciaNombre('estatusfamiliacatvalido');
call RevisaDiferenciaNombre('subfamiliacatvalido');
call RevisaDiferenciaNombre('sistemaclasificacionsubfamiliacatvalido');
call RevisaDiferenciaNombre('Estatussubfamiliacatvalido');
call RevisaDiferenciaNombre('tribucatvalido');
call RevisaDiferenciaNombre('sistemaclasificaciontribucatvalido');
call RevisaDiferenciaNombre('estatustribucatvalido');
call RevisaDiferenciaNombre('generocatvalido');
call RevisaDiferenciaNombre('sistemaclasificaciongenerocatvalido');
call RevisaDiferenciaNombre('estatusgenerocatvalido');
call RevisaDiferenciaNombre('autoraniogenerocatvalido');
call RevisaDiferenciaNombre('subgenerocatvalido');
call RevisaDiferenciaNombre('sistemaclasificacionsubgenerocatvalido');
call RevisaDiferenciaNombre('autoraniosubgenerocatvalido');
call RevisaDiferenciaNombre('estatussubgenerocatvalido');
call RevisaDiferenciaNombre('epitetoespecificocatvalido');
call RevisaDiferenciaNombre('catdiccespeciecatvalido');
call RevisaDiferenciaNombre('estatusespeciecatvalido');
call RevisaDiferenciaNombre('autoranioespeciecatvalido');
call RevisaDiferenciaNombre('categoriainfraespeciecatvalido');
call RevisaDiferenciaNombre('epitetoinfraespecificocatvalido');
call RevisaDiferenciaNombre('catdiccinfraespeciecatvalido');
call RevisaDiferenciaNombre('estatusinfraespeciecatvalido');
call RevisaDiferenciaNombre('autoranioinfraespeciecatvalido');
call RevisaDiferenciaNombre('categoriainfraespecie2catvalido');
call RevisaDiferenciaNombre('epitetoinfraespecifico2catvalido');
call RevisaDiferenciaNombre('catdiccinfraespecie2catvalido');
call RevisaDiferenciaNombre('estatusinfraespecie2catvalido');
call RevisaDiferenciaNombre('autoranioinfraespecie2catvalido');
call RevisaDiferenciaNombre('idnombrecatvalido');
call RevisaDiferenciaNombre('cattaxcatvalido');
call RevisaDiferenciaNombre('catalogocatvalido');
call RevisaDiferenciaNombre('comentarioscatvalido');
call RevisaDiferenciaNombre('fuentecatvalido');
call RevisaDiferenciaNombre('homonimosfamiliacatvalido');
call RevisaDiferenciaNombre('homonimosgenerocatvalido');
call RevisaDiferenciaNombre('homonimosespeciecatvalido');
call RevisaDiferenciaNombre('homonimosinfraespeciecatvalido');
call RevisaDiferenciaNombre('categoriaresidenciaaves');
call RevisaDiferenciaNombre('gruposcat');
call RevisaDiferenciaNombre('categoriaoriginalscat');
call RevisaDiferenciaNombre('nombreoriginallimpioscat');
call RevisaDiferenciaNombre('categoriacatscat');
call RevisaDiferenciaNombre('nombrecatscat');
call RevisaDiferenciaNombre('estatuscatscat');
call RevisaDiferenciaNombre('autoridadcatscat');
call RevisaDiferenciaNombre('categoriavalidocatscat');
call RevisaDiferenciaNombre('nombrevalidocatscat');
call RevisaDiferenciaNombre('estatusvalidocatscat');
call RevisaDiferenciaNombre('autoridadvalidocatscat');


-- Cpnsultas de ayuda para revisar.

SELECT distinct idnombrecat,idcat,d.campo_subir,t.SistClasCatDiccEspecie_epiteto,campo_snib,n.comentarioscat FROM catdiccespeciecat d inner join nombre n using(llavenombre)
inner join catalogocentralizado._TransformaTablaNombre_snib t on n.idnombrecat=t.idcat and t.idnombre<5000000;



select * from estatusespeciecat;

-- Una vez que nos cercioramos que la información es correcta pasamos los datos a la nueva tabla nombre_taxonomia

create table snibdtap.nombre_taxonomia20261119
select * from snib.nombre_taxonomia;

create table snibdtap._TransformaTablaNombre_snib20261119
select * from catalogocentralizado._TransformaTablaNombre_snib;

SET FOREIGN_KEY_CHECKS=0;

truncate table snib.nombre_taxonomia;

-- ojo con lo campos  ipcc_pm,categoria_ipcc_pm  esta ocación se agregaron or primera vez por eso van vacios, pero en próximas integraciones igual y se tienen que rescatar de la tabla reslpado de nombre_taxonomia
insert into snib.nombre_taxonomia(llavenombre,grupo,subgrupo,idnombre,comentarioscat,reinooriginal,divisionphylumoriginal,claseoriginal,ordenoriginal,autoranioordenoriginal,subordenoriginal,familiaoriginal,sistemaclasificacionfamiliaoriginal,autoraniofamiliaoriginal,subfamiliaoriginal,tribuoriginal,generooriginal,catdiccgenerooriginal,autoraniogenerooriginal,estatusgenerooriginal,subgenerooriginal,epitetoespecificooriginal,autoranioespecieoriginal,catdiccespecieoriginal,estatusespecieoriginal,categoriainfraespecieoriginal,epitetoinfraespecificooriginal,autoranioinfraespecieoriginal,catdiccinfraespecieoriginal,estatusinfraespecieoriginal,categoriainfraespecieoriginal2,epitetoinfraespecificooriginal2,autoranioinfraespecieoriginal2,catdiccinfraespecieoriginal2,estatusinfraespecieoriginal2,citanomenclaturaloriginal,anotaciontaxonoriginal,idnombrebdmigrada,proyecto,clavebasedatos,identificacionarchivo,rutabd,difvalidaciontax,distribucionnom2010,taxonextinto,comentarioscatvalido,homonimosfamilia,homonimosgenero,homonimosespecie,homonimosinfraespecie,homonimosfamiliacatvalido,homonimosgenerocatvalido,homonimosespeciecatvalido,homonimosinfraespeciecatvalido,ambientenombre,origenambientenombre,formadecrecimiento,gruposcat,hibrido,categoriaoriginalscat,nombreoriginallimpioscat,ultimafechaactualizacion,version,fechaactualizacion,estadoregistro,idcol,idcolvalido,ipcc_pm,categoria_ipcc_pm)
select llavenombre,grupo,subgrupo,idnombre,comentarioscat,reinooriginal,divisionphylumoriginal,claseoriginal,ordenoriginal,autoranioordenoriginal,subordenoriginal,familiaoriginal,sistemaclasificacionfamiliaoriginal,autoraniofamiliaoriginal,subfamiliaoriginal,tribuoriginal,generooriginal,catdiccgenerooriginal,autoraniogenerooriginal,estatusgenerooriginal,subgenerooriginal,epitetoespecificooriginal,autoranioespecieoriginal,catdiccespecieoriginal,estatusespecieoriginal,categoriainfraespecieoriginal,epitetoinfraespecificooriginal,autoranioinfraespecieoriginal,catdiccinfraespecieoriginal,estatusinfraespecieoriginal,categoriainfraespecieoriginal2,epitetoinfraespecificooriginal2,autoranioinfraespecieoriginal2,catdiccinfraespecieoriginal2,estatusinfraespecieoriginal2,citanomenclaturaloriginal,anotaciontaxonoriginal,idnombrebdmigrada,proyecto,clavebasedatos,identificacionarchivo,rutabd,difvalidaciontax,distribucionnom2010,taxonextinto,comentarioscatvalido,homonimosfamilia,homonimosgenero,homonimosespecie,homonimosinfraespecie,homonimosfamiliacatvalido,homonimosgenerocatvalido,homonimosespeciecatvalido,homonimosinfraespeciecatvalido,ambientenombre,origenambientenombre,formadecrecimiento,gruposcat,hibrido,categoriaoriginalscat,nombreoriginallimpioscat,ultimafechaactualizacion,version,fechaactualizacion,estadoregistro,idcol,idcolvalido,null,''
from nombre_integracion2026.nombre;

truncate table catalogocentralizado._TransformaTablaNombre_snib;

insert into catalogocentralizado._TransformaTablaNombre_snib(IdNombre,IdNombreRel,IdCAT,UltimaCategoriaTaxonomica,Taxon,TaxonConSubgenero,TaxonCompleto,EstatusTaxon,AutorTaxon,SistClasCatDiccTaxon,Fuente,GrupoSCAT,Homonimos,Reino,SistClasCatDiccReino,AutoridadReino,Divisionphylum,SistClasCatDiccDivisionphylum,AutoridadDivisionphylum,Clase,SistClasCatDiccClase,AutoridadClase,Orden,SistClasCatDiccOrden,AutoridadOrden,Suborden,SistClasCatDiccSuborden,AutoridadSuborden,Familia,SistClasCatDiccFamilia,AutoridadFamilia,EstatusFamilia,Subfamilia,SistClasCatDiccSubfamilia,AutoridadSubfamilia,EstatusSubfamilia,Tribu,SistClasCatDiccTribu,AutoridadTribu,EstatusTribu,Genero,SistClasCatDiccGenero,AutoridadGenero,EstatusGenero,Subgenero,SistClasCatDiccSubgenero,AutoridadSubgenero,EstatusSubgenero,Especie_epiteto,SistClasCatDiccEspecie_epiteto,EstatusEspecie_epiteto,AutoridadEspecie_epiteto,Categinfra,Nombreinfra,SistClasCatDiccNombreinfra,EstatusCategInfra,AutoridadCategInfra,CategSubInfra,NombreSubInfra,SistClasCatDiccNombreSubInfra,EstatusCategSubInfra,AutoridadCategSubInfra,IdCATValido,Catalogo,CategoriaTaxon,llavetaxonomiacat,llavetaxonomiasubgrupo)
select IdNombre,IdNombreRel,IdCAT,UltimaCategoriaTaxonomica,Taxon,TaxonConSubgenero,TaxonCompleto,EstatusTaxon,AutorTaxon,SistClasCatDiccTaxon,Fuente,GrupoSCAT,Homonimos,Reino,SistClasCatDiccReino,AutoridadReino,Divisionphylum,SistClasCatDiccDivisionphylum,AutoridadDivisionphylum,Clase,SistClasCatDiccClase,AutoridadClase,Orden,SistClasCatDiccOrden,AutoridadOrden,Suborden,SistClasCatDiccSuborden,AutoridadSuborden,Familia,SistClasCatDiccFamilia,AutoridadFamilia,EstatusFamilia,Subfamilia,SistClasCatDiccSubfamilia,AutoridadSubfamilia,EstatusSubfamilia,Tribu,SistClasCatDiccTribu,AutoridadTribu,EstatusTribu,Genero,SistClasCatDiccGenero,AutoridadGenero,EstatusGenero,Subgenero,SistClasCatDiccSubgenero,AutoridadSubgenero,EstatusSubgenero,Especie_epiteto,SistClasCatDiccEspecie_epiteto,EstatusEspecie_epiteto,AutoridadEspecie_epiteto,Categinfra,Nombreinfra,SistClasCatDiccNombreinfra,EstatusCategInfra,AutoridadCategInfra,CategSubInfra,NombreSubInfra,SistClasCatDiccNombreSubInfra,EstatusCategSubInfra,AutoridadCategSubInfra,IdCATValido,Catalogo,CategoriaTaxon,llavetaxonomiacat,llavetaxonomiasubgrupo
from nombre_integracion2026._TransformaTablaNombre_snib;

SET FOREIGN_KEY_CHECKS=1;

-- Después de terminar de regresar la validación taxonómica se ejcutan los procedimientos que actualizan la información adicional.
-- Al finalizar el regreso de la validación taxonomica se deben modificar las referencias de TransformaTablaNombreCOL_#### a TransformaTablaNombreCOL en los siguientes procedimeintos:de la base de datos catalogocentralizado.
-- 01_ActualizaCambiosEnCatalogocentralizado
-- 02_ActualizaInfoAdicional

CALL catalogocentralizado.01_ActualizaCambiosEnCatalogocentralizado();
CALL catalogocentralizado.02_ActualizaInfoAdicional();
CALL catalogocentralizado.03_ActualizaNombreComun();

-- Después se corre el procediemto  CALL 29_asignaambientenombre_JIRA3595('2025-11-04');
-- ree,plazamos la tabla catalogocentralizado.ambiente_col con la nueva tabla TransformaTablaNombreCOL

truncate table catalogocentralizado.ambiente_col;

select * from catalogocentralizado.ambiente_col;

insert into catalogocentralizado.ambiente_col(idnombre,ambiente)
SELECT idnombre,ambiente
from TransformaTablaNombreCOL
where ambiente<>'';

select count(1) from catalogocentralizado.ambiente_col;

CALL snib.29_asignaambientenombre_JIRA3595('2025-11-04');

-- Llenar la tabla taxonomiaoriginal

insert into snib.taxonomiaoriginal(llavenombre,reinooriginal,divisionphylumoriginal,claseoriginal,ordenoriginal,subordenoriginal,familiaoriginal,subfamiliaoriginal,tribuoriginal,generooriginal,subgenerooriginal,epitetoespecificooriginal,categoriainfraespecieoriginal,epitetoinfraespecificooriginal,categoriainfraespecieoriginal2,epitetoinfraespecificooriginal2,scientificname,familiavalidaoriginal,especievalidaoriginal)
select ni.llavenombre,ni.reinooriginal,ni.divisionphylumoriginal,ni.claseoriginal,ni.ordenoriginal,ni.subordenoriginal,ni.familiaoriginal,ni.subfamiliaoriginal,ni.tribuoriginal,ni.generooriginal,ni.subgenerooriginal,ni.epitetoespecificooriginal,ni.categoriainfraespecieoriginal,ni.epitetoinfraespecificooriginal,ni.categoriainfraespecieoriginal2,ni.epitetoinfraespecificooriginal2,
if(ni.generooriginal <>'',TRIM(CONCAT(ni.generooriginal," ",
if(ni.subgenerooriginal not in('','NO DISPONIBLE','NO APLICA','ND','NA','NP'),CONCAT("(",ni.subgenerooriginal,") "),""), ni.epitetoespecificooriginal," ",if(ni.categoriainfraespecieoriginal not in('','NO DISPONIBLE','NO APLICA','NO PROPORCIONADO','ND','NA','NP'),ni.categoriainfraespecieoriginal,'')," ",ni.epitetoinfraespecificooriginal," ",if(ni.categoriainfraespecieoriginal2 not in('','NO DISPONIBLE','NO APLICA','NO PROPORCIONADO','ND','NA','NP'),ni.categoriainfraespecieoriginal2,'')," ",
ni.epitetoinfraespecificooriginal2)),
if(ni.tribuoriginal not in('','NO DISPONIBLE','NO APLICA','NO PROPORCIONADO','ND','NA','NP'),ni.tribuoriginal,
if(ni.subfamiliaoriginal not in('','NO DISPONIBLE','NO APLICA','NO PROPORCIONADO','ND','NA','NP'),ni.subfamiliaoriginal,
if(ni.familiaoriginal not in('','NO DISPONIBLE','NO APLICA','NO PROPORCIONADO','ND','NA','NP'),ni.familiaoriginal,
if(ni.subordenoriginal not in('','NO DISPONIBLE','NO APLICA','NO PROPORCIONADO','ND','NA','NP'),ni.subordenoriginal,
if(ni.ordenoriginal not in('','NO DISPONIBLE','NO APLICA','NO PROPORCIONADO','ND','NA','NP'),ni.ordenoriginal,
if(ni.claseoriginal not in('','NO DISPONIBLE','NO APLICA','NO PROPORCIONADO','ND','NA','NP'),ni.claseoriginal,
if(ni.divisionphylumoriginal not in('','NO DISPONIBLE','NO APLICA','NO PROPORCIONADO','ND','NA','NP'),ni.divisionphylumoriginal,ni.reinooriginal)))))))) as scientificname,'' as familiavalidaoriginal,'' as especievalidaoriginal
from ValidacionesSCAT.cortevalidacion c inner join ValidacionesSCAT.nombreintermedia ni on c.llaveagrupado=ni.llaveagrupado
left join snib.taxonomiaoriginal t on ni.llavenombre=t.llavenombre
where t.llavenombre is null;

-- Llenar la tabla nombreoriginallimpio

-- primero eliminaos de nombreoriginallimpio lo que se valido, por si hay cambios en la limpieza

delete nol.* from ValidacionesSCAT.cortevalidacion c inner join ValidacionesSCAT.nombreintermedia ni on c.llaveagrupado=ni.llaveagrupado
inner join snib.nombreoriginallimpio nol on ni.llavenombre=nol.llavenombre;

insert into snib.nombreoriginallimpio(llavenombre,reinooriginallimpio,divisionphylumoriginallimpio,claseoriginallimpio,ordenoriginallimpio,subordenoriginallimpio,familiaoriginallimpio,subfamiliaoriginallimpio,tribuoriginallimpio,generooriginallimpio,subgenerooriginallimpio,epitetoespecificooriginallimpio,categoriainfraespecieoriginal,epitetoinfraespecificooriginallimpio,categoriainfraespecieoriginal2,epitetoinfraespecificooriginal2limpio,scientificname)
select ni.llavenombre,c.reinooriginallimpio,c.divisionphylumoriginallimpio,c.claseoriginallimpio,c.ordenoriginallimpio,c.subordenoriginallimpio,c.familiaoriginallimpio,c.subfamiliaoriginallimpio,c.tribuoriginallimpio,c.generooriginallimpio,c.subgenerooriginallimpio,c.epitetoespecificooriginallimpio,c.categoriainfraespecieoriginal,c.epitetoinfraespecificooriginallimpio,c.categoriainfraespecieoriginal2,c.epitetoinfraespecificooriginal2limpio,
if(c.generooriginallimpio <>'',TRIM(CONCAT(c.generooriginallimpio," ",
if(c.subgenerooriginallimpio not in('','NO DISPONIBLE','NO APLICA'),CONCAT("(",c.subgenerooriginallimpio,") "),""), c.epitetoespecificooriginallimpio," ",if(c.categoriainfraespecieoriginal not in('','NO DISPONIBLE','NO APLICA','NO PROPORCIONADO','ND','NA','NP'),c.categoriainfraespecieoriginal,'')," ",c.epitetoinfraespecificooriginallimpio," ",if(c.categoriainfraespecieoriginal2 not in('','NO DISPONIBLE','NO APLICA','NO PROPORCIONADO','ND','NA','NP'),c.categoriainfraespecieoriginal2,'')," ",
c.epitetoinfraespecificooriginal2limpio)),
if(c.tribuoriginallimpio<>'',c.tribuoriginallimpio,
if(c.subfamiliaoriginallimpio<>'',c.subfamiliaoriginallimpio,
if(c.familiaoriginallimpio<>'',c.familiaoriginallimpio,
if(c.subordenoriginallimpio<>'',c.subordenoriginallimpio,
if(c.ordenoriginallimpio<>'',c.ordenoriginallimpio,
if(c.claseoriginallimpio<>'',c.claseoriginallimpio,
if(c.divisionphylumoriginallimpio<>'',c.divisionphylumoriginallimpio,c.reinooriginallimpio)))))))) as scientificname
from ValidacionesSCAT.cortevalidacion c inner join ValidacionesSCAT.nombreintermedia ni on c.llaveagrupado=ni.llaveagrupado;

update snib.nombreoriginallimpio
set categoriainfraespecieoriginal=''
where categoriainfraespecieoriginal IN('NO DISPONIBLE','NO APLICA','NO PROPORCIONADO','ND','NA','NP');

update snib.nombreoriginallimpio
set categoriainfraespecieoriginal2=''
where categoriainfraespecieoriginal2 IN('NO DISPONIBLE','NO APLICA','NO PROPORCIONADO','ND','NA','NP');

update snib.nombreoriginallimpio
set categoriainfraespecieoriginal=''
where epitetoinfraespecificooriginallimpio='';

update snib.nombreoriginallimpio
set categoriainfraespecieoriginal2=''
where epitetoinfraespecificooriginal2limpio='';




-- esto es cuando tenemos una validacion de un subconjunto de datos

SET FOREIGN_KEY_CHECKS=0;

delete nt.* from nombreintegracion_cliperton.nombre n inner join snib.nombre_taxonomia nt on n.llavenombre=nt.llavenombre;

delete t.* from nombreintegracion_cliperton.nombre n inner join snib.taxonomiaoriginal t on n.llavenombre=t.llavenombre;

insert into catalogocentralizado._TransformaTablaNombre_snib(IdNombre,IdNombreRel,IdCAT,UltimaCategoriaTaxonomica,Taxon,TaxonConSubgenero,TaxonCompleto,EstatusTaxon,AutorTaxon,SistClasCatDiccTaxon,Fuente,GrupoSCAT,Homonimos,Reino,SistClasCatDiccReino,AutoridadReino,Divisionphylum,SistClasCatDiccDivisionphylum,AutoridadDivisionphylum,Clase,SistClasCatDiccClase,AutoridadClase,Orden,SistClasCatDiccOrden,AutoridadOrden,Suborden,SistClasCatDiccSuborden,AutoridadSuborden,Familia,SistClasCatDiccFamilia,AutoridadFamilia,EstatusFamilia,Subfamilia,SistClasCatDiccSubfamilia,AutoridadSubfamilia,EstatusSubfamilia,Tribu,SistClasCatDiccTribu,AutoridadTribu,EstatusTribu,Genero,SistClasCatDiccGenero,AutoridadGenero,EstatusGenero,Subgenero,SistClasCatDiccSubgenero,AutoridadSubgenero,EstatusSubgenero,Especie_epiteto,SistClasCatDiccEspecie_epiteto,EstatusEspecie_epiteto,AutoridadEspecie_epiteto,Categinfra,Nombreinfra,SistClasCatDiccNombreinfra,EstatusCategInfra,AutoridadCategInfra,CategSubInfra,NombreSubInfra,SistClasCatDiccNombreSubInfra,EstatusCategSubInfra,AutoridadCategSubInfra,IdCATValido,Catalogo,CategoriaTaxon,llavetaxonomiacat,llavetaxonomiasubgrupo)
select IdNombre,IdNombreRel,IdCAT,UltimaCategoriaTaxonomica,Taxon,TaxonConSubgenero,TaxonCompleto,EstatusTaxon,AutorTaxon,SistClasCatDiccTaxon,Fuente,GrupoSCAT,Homonimos,Reino,SistClasCatDiccReino,AutoridadReino,Divisionphylum,SistClasCatDiccDivisionphylum,AutoridadDivisionphylum,Clase,SistClasCatDiccClase,AutoridadClase,Orden,SistClasCatDiccOrden,AutoridadOrden,Suborden,SistClasCatDiccSuborden,AutoridadSuborden,Familia,SistClasCatDiccFamilia,AutoridadFamilia,EstatusFamilia,Subfamilia,SistClasCatDiccSubfamilia,AutoridadSubfamilia,EstatusSubfamilia,Tribu,SistClasCatDiccTribu,AutoridadTribu,EstatusTribu,Genero,SistClasCatDiccGenero,AutoridadGenero,EstatusGenero,Subgenero,SistClasCatDiccSubgenero,AutoridadSubgenero,EstatusSubgenero,Especie_epiteto,SistClasCatDiccEspecie_epiteto,EstatusEspecie_epiteto,AutoridadEspecie_epiteto,Categinfra,Nombreinfra,SistClasCatDiccNombreinfra,EstatusCategInfra,AutoridadCategInfra,CategSubInfra,NombreSubInfra,SistClasCatDiccNombreSubInfra,EstatusCategSubInfra,AutoridadCategSubInfra,IdCATValido,Catalogo,CategoriaTaxon,llavetaxonomiacat,llavetaxonomiasubgrupo
from nombreintegracion_cliperton._TransformaTablaNombre_snib
where idnombre>5000000;

insert into snib.nombre_taxonomia(llavenombre,grupo,subgrupo,idnombre,comentarioscat,reinooriginal,divisionphylumoriginal,claseoriginal,ordenoriginal,autoranioordenoriginal,subordenoriginal,familiaoriginal,sistemaclasificacionfamiliaoriginal,autoraniofamiliaoriginal,subfamiliaoriginal,tribuoriginal,generooriginal,catdiccgenerooriginal,autoraniogenerooriginal,estatusgenerooriginal,subgenerooriginal,epitetoespecificooriginal,autoranioespecieoriginal,catdiccespecieoriginal,estatusespecieoriginal,categoriainfraespecieoriginal,epitetoinfraespecificooriginal,autoranioinfraespecieoriginal,catdiccinfraespecieoriginal,estatusinfraespecieoriginal,categoriainfraespecieoriginal2,epitetoinfraespecificooriginal2,autoranioinfraespecieoriginal2,catdiccinfraespecieoriginal2,estatusinfraespecieoriginal2,citanomenclaturaloriginal,anotaciontaxonoriginal,idnombrebdmigrada,proyecto,clavebasedatos,identificacionarchivo,rutabd,difvalidaciontax,distribucionnom2010,taxonextinto,comentarioscatvalido,homonimosfamilia,homonimosgenero,homonimosespecie,homonimosinfraespecie,homonimosfamiliacatvalido,homonimosgenerocatvalido,homonimosespeciecatvalido,homonimosinfraespeciecatvalido,estatusinvasora,ambientenombre,origenambientenombre,categoriaresidenciaaves,prioritarias,observacionesprioritarias,nivelprioridad,formadecrecimiento,gruposcat,hibrido,categoriaoriginalscat,nombreoriginallimpioscat,endemismo,ultimafechaactualizacion,version,fechaactualizacion,estadoregistro,idcol,idcolvalido)
select llavenombre,grupo,subgrupo,idnombre,comentarioscat,reinooriginal,divisionphylumoriginal,claseoriginal,ordenoriginal,autoranioordenoriginal,subordenoriginal,familiaoriginal,sistemaclasificacionfamiliaoriginal,autoraniofamiliaoriginal,subfamiliaoriginal,tribuoriginal,generooriginal,catdiccgenerooriginal,autoraniogenerooriginal,estatusgenerooriginal,subgenerooriginal,epitetoespecificooriginal,autoranioespecieoriginal,catdiccespecieoriginal,estatusespecieoriginal,categoriainfraespecieoriginal,epitetoinfraespecificooriginal,autoranioinfraespecieoriginal,catdiccinfraespecieoriginal,estatusinfraespecieoriginal,categoriainfraespecieoriginal2,epitetoinfraespecificooriginal2,autoranioinfraespecieoriginal2,catdiccinfraespecieoriginal2,estatusinfraespecieoriginal2,citanomenclaturaloriginal,anotaciontaxonoriginal,idnombrebdmigrada,proyecto,clavebasedatos,identificacionarchivo,rutabd,difvalidaciontax,distribucionnom2010,taxonextinto,comentarioscatvalido,homonimosfamilia,homonimosgenero,homonimosespecie,homonimosinfraespecie,homonimosfamiliacatvalido,homonimosgenerocatvalido,homonimosespeciecatvalido,homonimosinfraespeciecatvalido,estatusinvasora,ambientenombre,origenambientenombre,categoriaresidenciaaves,prioritarias,observacionesprioritarias,nivelprioridad,formadecrecimiento,gruposcat,hibrido,categoriaoriginalscat,nombreoriginallimpioscat,endemismo,'2022-09-21','2022-09',fechaactualizacion,'',idcol,idcol_valido
from nombreintegracion_cliperton.nombre;

SET FOREIGN_KEY_CHECKS=1;

insert into snib.taxonomiaoriginal(llavenombre,reinooriginal,divisionphylumoriginal,claseoriginal,ordenoriginal,subordenoriginal,familiaoriginal,subfamiliaoriginal,tribuoriginal,generooriginal,subgenerooriginal,epitetoespecificooriginal,categoriainfraespecieoriginal,epitetoinfraespecificooriginal,categoriainfraespecieoriginal2,epitetoinfraespecificooriginal2,scientificname,familiavalidaoriginal,especievalidaoriginal)
select ni.llavenombre,ni.reinooriginal,ni.divisionphylumoriginal,ni.claseoriginal,ni.ordenoriginal,ni.subordenoriginal,ni.familiaoriginal,ni.subfamiliaoriginal,ni.tribuoriginal,ni.generooriginal,ni.subgenerooriginal,ni.epitetoespecificooriginal,ni.categoriainfraespecieoriginal,ni.epitetoinfraespecificooriginal,ni.categoriainfraespecieoriginal2,ni.epitetoinfraespecificooriginal2,
if(ni.generooriginal <>'',TRIM(CONCAT(ni.generooriginal," ",
if(ni.subgenerooriginal not in('','NO DISPONIBLE','NO APLICA','ND','NA','NP'),CONCAT("(",ni.subgenerooriginal,") "),""), ni.epitetoespecificooriginal," ",if(ni.categoriainfraespecieoriginal not in('','NO DISPONIBLE','NO APLICA','NO PROPORCIONADO','ND','NA','NP'),ni.categoriainfraespecieoriginal,'')," ",ni.epitetoinfraespecificooriginal," ",if(ni.categoriainfraespecieoriginal2 not in('','NO DISPONIBLE','NO APLICA','NO PROPORCIONADO','ND','NA','NP'),ni.categoriainfraespecieoriginal2,'')," ",
ni.epitetoinfraespecificooriginal2)),
if(ni.tribuoriginal not in('','NO DISPONIBLE','NO APLICA','NO PROPORCIONADO','ND','NA','NP'),ni.tribuoriginal,
if(ni.subfamiliaoriginal not in('','NO DISPONIBLE','NO APLICA','NO PROPORCIONADO','ND','NA','NP'),ni.subfamiliaoriginal,
if(ni.familiaoriginal not in('','NO DISPONIBLE','NO APLICA','NO PROPORCIONADO','ND','NA','NP'),ni.familiaoriginal,
if(ni.subordenoriginal not in('','NO DISPONIBLE','NO APLICA','NO PROPORCIONADO','ND','NA','NP'),ni.subordenoriginal,
if(ni.ordenoriginal not in('','NO DISPONIBLE','NO APLICA','NO PROPORCIONADO','ND','NA','NP'),ni.ordenoriginal,
if(ni.claseoriginal not in('','NO DISPONIBLE','NO APLICA','NO PROPORCIONADO','ND','NA','NP'),ni.claseoriginal,
if(ni.divisionphylumoriginal not in('','NO DISPONIBLE','NO APLICA','NO PROPORCIONADO','ND','NA','NP'),ni.divisionphylumoriginal,ni.reinooriginal)))))))) as scientificname,'' as familiavalidaoriginal,'' as especievalidaoriginal
from nombreintegracion_cliperton.nombre n1;

insert into snib.nombreoriginallimpio(llavenombre,reinooriginallimpio,divisionphylumoriginallimpio,claseoriginallimpio,ordenoriginallimpio,subordenoriginallimpio,familiaoriginallimpio,subfamiliaoriginallimpio,tribuoriginallimpio,generooriginallimpio,subgenerooriginallimpio,epitetoespecificooriginallimpio,categoriainfraespecieoriginal,epitetoinfraespecificooriginallimpio,categoriainfraespecieoriginal2,epitetoinfraespecificooriginal2limpio,scientificname)
select ni.llavenombre,c.reinooriginallimpio,c.divisionphylumoriginallimpio,c.claseoriginallimpio,c.ordenoriginallimpio,c.subordenoriginallimpio,c.familiaoriginallimpio,c.subfamiliaoriginallimpio,c.tribuoriginallimpio,c.generooriginallimpio,c.subgenerooriginallimpio,c.epitetoespecificooriginallimpio,c.categoriainfraespecieoriginal,c.epitetoinfraespecificooriginallimpio,c.categoriainfraespecieoriginal2,c.epitetoinfraespecificooriginal2limpio,
if(c.generooriginallimpio <>'',TRIM(CONCAT(c.generooriginallimpio," ",
if(c.subgenerooriginallimpio not in('','NO DISPONIBLE','NO APLICA'),CONCAT("(",c.subgenerooriginallimpio,") "),""), c.epitetoespecificooriginallimpio," ",if(c.categoriainfraespecieoriginal not in('','NO DISPONIBLE','NO APLICA','NO PROPORCIONADO','ND','NA','NP'),c.categoriainfraespecieoriginal,'')," ",c.epitetoinfraespecificooriginallimpio," ",if(c.categoriainfraespecieoriginal2 not in('','NO DISPONIBLE','NO APLICA','NO PROPORCIONADO','ND','NA','NP'),c.categoriainfraespecieoriginal2,'')," ",
c.epitetoinfraespecificooriginal2limpio)),
if(c.tribuoriginallimpio<>'',c.tribuoriginallimpio,
if(c.subfamiliaoriginallimpio<>'',c.subfamiliaoriginallimpio,
if(c.familiaoriginallimpio<>'',c.familiaoriginallimpio,
if(c.subordenoriginallimpio<>'',c.subordenoriginallimpio,
if(c.ordenoriginallimpio<>'',c.ordenoriginallimpio,
if(c.claseoriginallimpio<>'',c.claseoriginallimpio,
if(c.divisionphylumoriginallimpio<>'',c.divisionphylumoriginallimpio,c.reinooriginallimpio)))))))) as scientificname
from ValidacionesSCAT.cortevalidacion c inner join ValidacionesSCAT.nombreintermedia ni on c.llaveagrupado=ni.llaveagrupado;
