CREATE DATABASE IF NOT EXISTS db_ciberdelitos_bogota
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE db_ciberdelitos_bogota;

CREATE TABLE IF NOT EXISTS dim_tipologia_1273 (
    cod_articulo VARCHAR(10) PRIMARY KEY,
    nombre_legal VARCHAR(120) NOT NULL,
    nombre_corto VARCHAR(50) NOT NULL,
    dimension_constructo VARCHAR(100) NOT NULL,
    vector_tecnologico VARCHAR(80) NOT NULL
);

INSERT INTO dim_tipologia_1273
(cod_articulo, nombre_legal, nombre_corto, dimension_constructo, vector_tecnologico)
VALUES
('269A', 'ARTICULO 269A. ACCESO ABUSIVO A UN SISTEMA INFORMATICO', 'Acceso abusivo a sistemas', 'Vector tecnológico (Herramientas Tecnológicas)', 'Ingreso no autorizado a cuentas o sistemas'),
('269B', 'ARTICULO 269B. OBSTACULIZACION ILEGITIMA DE SISTEMA INFORMATICO O RED DE TELECOMUNICACION', 'Obstaculización de sistemas o redes', 'Vector tecnológico (Herramientas Tecnológicas)', 'Bloqueo o denegación de servicio (DoS/DDoS)'),
('269C', 'ARTICULO 269C. INTERCEPTACION DE DATOS INFORMATICOS', 'Interceptación de datos', 'Vector tecnológico (Herramientas Tecnológicas)', 'Captura de tráfico o datos en tránsito'),
('269D', 'ARTICULO 269D. DAÑO INFORMATICO', 'Daño informático', 'Vector tecnológico (Herramientas Tecnológicas)', 'Borrado, alteración o destrucción lógica'),
('269E', 'ARTICULO 269E. USO DE SOFTWARE MALICIOSO', 'Uso de software malicioso', 'Vector tecnológico (Herramientas Tecnológicas)', 'Malware, troyanos y ransomware'),
('269F', 'ARTICULO 269F. VIOLACION DE DATOS PERSONALES', 'Violación de datos personales', 'Canal Medio (Plataformas digitales)', 'Sustracción o uso indebido de bases y códigos'),
('269G', 'ARTICULO 269G. SUPLANTACION DE SITIOS WEB PARA CAPTURAR DATOS PERSONALES', 'Suplantación de sitios web', 'Técnicas de Manipulación Humana (Ingeniería Social)', 'Clonación de portales (phishing/pharming web)'),
('269I', 'ARTICULO 269I. HURTO POR MEDIOS INFORMATICOS Y SEMEJANTES', 'Hurto por medios informáticos', 'Vector tecnológico (Herramientas Tecnológicas)', 'Suplantación de autenticación o manipulación'),
('269J', 'ARTICULO 269J. TRANSFERENCIA NO CONSENTIDA DE ACTIVOS', 'Transferencia no consentida', 'Técnicas de Manipulación Humana (Ingeniería Social)', 'Manipulación de transacciones financieras')
ON DUPLICATE KEY UPDATE
    nombre_corto = VALUES(nombre_corto),
    dimension_constructo = VALUES(dimension_constructo),
    vector_tecnologico = VALUES(vector_tecnologico);

CREATE TABLE IF NOT EXISTS fact_delitos_bogota (
    fecha_hecho DATE NOT NULL,
    anio INT NOT NULL,
    mes INT NOT NULL,
    trimestre INT NOT NULL,
    cod_articulo VARCHAR(10) NOT NULL,
    total_casos INT NOT NULL,
    PRIMARY KEY (fecha_hecho, cod_articulo),
    CONSTRAINT fk_tipologia FOREIGN KEY (cod_articulo)
        REFERENCES dim_tipologia_1273(cod_articulo)
);

