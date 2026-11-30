
-- 1. Tabla ROL (Seguridad RBAC - RN-07)
CREATE TABLE rol (
    id_rol          SERIAL PRIMARY KEY,
    nombre_rol      VARCHAR(50)  NOT NULL UNIQUE,
    descripcion     VARCHAR(255) NOT NULL
);

-- 2. Tabla PERMISO (Seguridad RBAC - RN-07)
CREATE TABLE permiso (
    id_permiso      SERIAL PRIMARY KEY,
    codigo          VARCHAR(60)  NOT NULL UNIQUE,
    modulo          VARCHAR(60)  NOT NULL,
    descripcion     VARCHAR(255) NOT NULL
);

-- 3. Tabla intermedia ROL_PERMISO (Resolucion de relacion N:M entre Rol y Permiso)
CREATE TABLE rol_permiso (
    id_rol          INTEGER NOT NULL,
    id_permiso      INTEGER NOT NULL,
    PRIMARY KEY (id_rol, id_permiso),
    CONSTRAINT fk_rol_permiso_rol
        FOREIGN KEY (id_rol) REFERENCES rol (id_rol)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_rol_permiso_permiso
        FOREIGN KEY (id_permiso) REFERENCES permiso (id_permiso)
        ON UPDATE CASCADE ON DELETE CASCADE
);

-- 4. Tabla USUARIO (Superclase de herencia para Estudiante y PersonalAtencion)
CREATE TABLE usuario (
    id_usuario           SERIAL PRIMARY KEY,
    id_rol               INTEGER      NOT NULL,
    nombre_completo      VARCHAR(150) NOT NULL,
    correo_institucional VARCHAR(150) NOT NULL UNIQUE,
    password_hash        VARCHAR(255) NOT NULL,
    activo               BOOLEAN      NOT NULL DEFAULT TRUE,
    fecha_creacion       TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_usuario_rol
        FOREIGN KEY (id_rol) REFERENCES rol (id_rol)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

-- 5. Tabla ESTUDIANTE (Especializacion 1:1 de Usuario - RN-01)
CREATE TABLE estudiante (
    id_estudiante   INTEGER PRIMARY KEY,
    carnet          VARCHAR(20)  NOT NULL UNIQUE,
    carrera         VARCHAR(120) NOT NULL,
    telefono        VARCHAR(20),
    ciclo_actual    SMALLINT     NOT NULL CHECK (ciclo_actual BETWEEN 1 AND 12),
    CONSTRAINT fk_estudiante_usuario
        FOREIGN KEY (id_estudiante) REFERENCES usuario (id_usuario)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

-- 6. Tabla PERSONAL_ATENCION (Especializacion 1:1 de Usuario - RN-03, RN-10)
CREATE TABLE personal_atencion (
    id_personal       INTEGER PRIMARY KEY,
    codigo_empleado   VARCHAR(25)  NOT NULL UNIQUE,
    area_especialidad VARCHAR(100) NOT NULL,
    cargo             VARCHAR(80)  NOT NULL,
    max_carga_activa  SMALLINT     NOT NULL DEFAULT 15 CHECK (max_carga_activa > 0),
    CONSTRAINT fk_personal_usuario
        FOREIGN KEY (id_personal) REFERENCES usuario (id_usuario)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

-- 7. Tabla CATEGORIA_SOLICITUD (Catalogo con borrado logico - RN-02, RN-10)
CREATE TABLE categoria_solicitud (
    id_categoria    SERIAL PRIMARY KEY,
    nombre          VARCHAR(100) NOT NULL UNIQUE,
    descripcion     VARCHAR(255),
    sla_horas       INTEGER      NOT NULL DEFAULT 48 CHECK (sla_horas > 0),
    activa          BOOLEAN      NOT NULL DEFAULT TRUE
);

-- 8. Tabla SOLICITUD (Entidad central del dominio - RF-02, RF-03, RF-06, RF-07)
CREATE TABLE solicitud (
    id_solicitud         SERIAL PRIMARY KEY,
    codigo_solicitud     VARCHAR(30)  NOT NULL UNIQUE,
    id_estudiante        INTEGER      NOT NULL,
    id_personal_asignado INTEGER      NULL,
    id_categoria         INTEGER      NOT NULL,
    asunto               VARCHAR(160) NOT NULL,
    descripcion          TEXT         NOT NULL,
    prioridad            VARCHAR(20)  NOT NULL DEFAULT 'Media'
                         CHECK (prioridad IN ('Baja', 'Media', 'Alta', 'Urgente')),
    estado_actual        VARCHAR(25)  NOT NULL DEFAULT 'Registrada'
                         CHECK (estado_actual IN (
                             'Registrada', 'Asignada', 'CitaProgramada',
                             'EnAtencion', 'Cerrada', 'Reabierta', 'Cancelada'
                         )),
    fecha_registro       TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    fecha_cierre         TIMESTAMP    NULL,
    CONSTRAINT fk_solicitud_estudiante
        FOREIGN KEY (id_estudiante) REFERENCES estudiante (id_estudiante)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_solicitud_personal
        FOREIGN KEY (id_personal_asignado) REFERENCES personal_atencion (id_personal)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_solicitud_categoria
        FOREIGN KEY (id_categoria) REFERENCES categoria_solicitud (id_categoria)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

-- 9. Tabla CITA (Prevencion de traslapes y trazabilidad de cambios - RN-04, RN-09)
CREATE TABLE cita (
    id_cita          SERIAL PRIMARY KEY,
    id_solicitud     INTEGER      NOT NULL,
    id_personal      INTEGER      NOT NULL,
    fecha_cita       DATE         NOT NULL,
    hora_inicio      TIME         NOT NULL,
    hora_fin         TIME         NOT NULL,
    modalidad        VARCHAR(20)  NOT NULL CHECK (modalidad IN ('Presencial', 'Virtual')),
    ubicacion_enlace VARCHAR(255) NOT NULL,
    estado_cita      VARCHAR(20)  NOT NULL DEFAULT 'Programada'
                     CHECK (estado_cita IN ('Programada', 'Reprogramada', 'Completada', 'Cancelada')),
    motivo_cambio    VARCHAR(255) NULL,
    CONSTRAINT chk_cita_rango_horario CHECK (hora_fin > hora_inicio),
    CONSTRAINT fk_cita_solicitud
        FOREIGN KEY (id_solicitud) REFERENCES solicitud (id_solicitud)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_cita_personal
        FOREIGN KEY (id_personal) REFERENCES personal_atencion (id_personal)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

-- 10. Tabla HISTORIAL_ESTADO (Bitacora inmutable de auditoria - RN-05, RNF-04)
CREATE TABLE historial_estado (
    id_historial        SERIAL PRIMARY KEY,
    id_solicitud        INTEGER     NOT NULL,
    id_usuario_ejecutor INTEGER     NOT NULL,
    estado_anterior     VARCHAR(25) NULL,
    estado_nuevo        VARCHAR(25) NOT NULL,
    fecha_cambio        TIMESTAMP   NOT NULL DEFAULT CURRENT_TIMESTAMP,
    comentario          TEXT        NOT NULL,
    CONSTRAINT fk_historial_solicitud
        FOREIGN KEY (id_solicitud) REFERENCES solicitud (id_solicitud)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_historial_usuario
        FOREIGN KEY (id_usuario_ejecutor) REFERENCES usuario (id_usuario)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

-- 11. Tabla RESULTADO_ATENCION (Requisito previo al cierre - RF-06, RN-08)
CREATE TABLE resultado_atencion (
    id_resultado        SERIAL PRIMARY KEY,
    id_solicitud        INTEGER   NOT NULL,
    id_personal         INTEGER   NOT NULL,
    resumen_solucion    TEXT      NOT NULL,
    observaciones       TEXT      NULL,
    acciones_realizadas TEXT      NOT NULL,
    fecha_atencion      TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_resultado_solicitud
        FOREIGN KEY (id_solicitud) REFERENCES solicitud (id_solicitud)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_resultado_personal
        FOREIGN KEY (id_personal) REFERENCES personal_atencion (id_personal)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

-- 12. Tabla NOTIFICACION (Cola y auditoria de avisos externos - RF-09, RNF-07)
CREATE TABLE notificacion (
    id_notificacion    SERIAL PRIMARY KEY,
    id_solicitud       INTEGER     NOT NULL,
    id_usuario_destino INTEGER     NOT NULL,
    tipo_evento        VARCHAR(50) NOT NULL,
    canal              VARCHAR(20) NOT NULL DEFAULT 'Correo'
                       CHECK (canal IN ('Correo', 'SMS', 'Push')),
    mensaje            TEXT        NOT NULL,
    estado_envio       VARCHAR(25) NOT NULL DEFAULT 'Pendiente'
                       CHECK (estado_envio IN ('Pendiente', 'Enviada', 'PendienteReintento', 'Fallida')),
    intentos           SMALLINT    NOT NULL DEFAULT 0 CHECK (intentos >= 0),
    fecha_envio        TIMESTAMP   NULL,
    CONSTRAINT fk_notificacion_solicitud
        FOREIGN KEY (id_solicitud) REFERENCES solicitud (id_solicitud)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_notificacion_usuario
        FOREIGN KEY (id_usuario_destino) REFERENCES usuario (id_usuario)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

-- ============================================================================
-- INDICES DE RENDIMIENTO (RNF-02: consultas <= 2 s y prevencion de traslapes)
-- ============================================================================
CREATE INDEX idx_solicitud_estudiante ON solicitud (id_estudiante, estado_actual);
CREATE INDEX idx_solicitud_personal   ON solicitud (id_personal_asignado, estado_actual);
CREATE INDEX idx_solicitud_fecha      ON solicitud (fecha_registro, id_categoria);
CREATE INDEX idx_cita_agenda_personal ON cita (id_personal, fecha_cita, hora_inicio, hora_fin)
    WHERE estado_cita IN ('Programada', 'Reprogramada');
CREATE INDEX idx_historial_solicitud  ON historial_estado (id_solicitud, fecha_cambio);
CREATE INDEX idx_notificacion_cola    ON notificacion (estado_envio, intentos);
