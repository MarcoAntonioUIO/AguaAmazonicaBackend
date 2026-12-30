-- CreateSchema
CREATE SCHEMA IF NOT EXISTS "public";

-- CreateTable
CREATE TABLE "asignacion_ruta" (
    "asignacion_ruta_id" SERIAL NOT NULL,
    "ruta_id" INTEGER NOT NULL,
    "repartidor_id" INTEGER NOT NULL,
    "vehiculo_id" INTEGER NOT NULL,
    "fecha" DATE NOT NULL,
    "hora_inicio" TIME(6),
    "hora_fin" TIME(6),
    "estado" VARCHAR(20) NOT NULL DEFAULT 'PROGRAMADA',

    CONSTRAINT "asignacion_ruta_pkey" PRIMARY KEY ("asignacion_ruta_id")
);

-- CreateTable
CREATE TABLE "auditoria" (
    "auditoria_id" SERIAL NOT NULL,
    "usuario_id" INTEGER,
    "entidad" VARCHAR(50) NOT NULL,
    "entidad_id" INTEGER,
    "accion" VARCHAR(30) NOT NULL,
    "datos_anteriores" JSONB,
    "datos_nuevos" JSONB,
    "ip" VARCHAR(45),
    "fecha" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "auditoria_pkey" PRIMARY KEY ("auditoria_id")
);

-- CreateTable
CREATE TABLE "cliente" (
    "cliente_id" SERIAL NOT NULL,
    "empresa_id" INTEGER NOT NULL,
    "tipo_cliente" VARCHAR(20) NOT NULL,
    "nombre" VARCHAR(100),
    "apellido" VARCHAR(100),
    "razon_social" VARCHAR(200),
    "cedula_ruc" VARCHAR(20),
    "telefono" VARCHAR(20),
    "whatsapp" VARCHAR(20),
    "email" VARCHAR(150),
    "estado" VARCHAR(20) NOT NULL DEFAULT 'ACTIVO',
    "fecha_registro" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "fecha_actualizacion" TIMESTAMPTZ(6),

    CONSTRAINT "cliente_pkey" PRIMARY KEY ("cliente_id")
);

-- CreateTable
CREATE TABLE "conversacion_whatsapp" (
    "conversacion_id" SERIAL NOT NULL,
    "cliente_id" INTEGER,
    "telefono" VARCHAR(20) NOT NULL,
    "fecha_inicio" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "fecha_ultimo_mensaje" TIMESTAMPTZ(6),
    "estado" VARCHAR(20) NOT NULL DEFAULT 'ABIERTA',

    CONSTRAINT "conversacion_whatsapp_pkey" PRIMARY KEY ("conversacion_id")
);

-- CreateTable
CREATE TABLE "detalle_entrega" (
    "detalle_entrega_id" SERIAL NOT NULL,
    "entrega_id" INTEGER NOT NULL,
    "producto_id" INTEGER NOT NULL,
    "cantidad_programada" INTEGER NOT NULL,
    "cantidad_entregada" INTEGER,
    "cantidad_rechazada" INTEGER NOT NULL DEFAULT 0,
    "motivo_rechazo" TEXT,

    CONSTRAINT "detalle_entrega_pkey" PRIMARY KEY ("detalle_entrega_id")
);

-- CreateTable
CREATE TABLE "detalle_factura" (
    "detalle_factura_id" SERIAL NOT NULL,
    "factura_id" INTEGER NOT NULL,
    "producto_id" INTEGER,
    "descripcion" VARCHAR(200) NOT NULL,
    "cantidad" INTEGER NOT NULL,
    "precio_unitario" DECIMAL(12,2) NOT NULL,
    "descuento" DECIMAL(12,2) NOT NULL DEFAULT 0,
    "subtotal" DECIMAL(14,2) NOT NULL,

    CONSTRAINT "detalle_factura_pkey" PRIMARY KEY ("detalle_factura_id")
);

-- CreateTable
CREATE TABLE "detalle_pedido" (
    "detalle_pedido_id" SERIAL NOT NULL,
    "pedido_id" INTEGER NOT NULL,
    "producto_id" INTEGER NOT NULL,
    "cantidad" INTEGER NOT NULL,
    "precio_unitario" DECIMAL(12,2) NOT NULL,
    "descuento" DECIMAL(12,2) NOT NULL DEFAULT 0,
    "subtotal" DECIMAL(14,2) NOT NULL,

    CONSTRAINT "detalle_pedido_pkey" PRIMARY KEY ("detalle_pedido_id")
);

-- CreateTable
CREATE TABLE "detalle_suscripcion" (
    "detalle_suscripcion_id" SERIAL NOT NULL,
    "suscripcion_id" INTEGER NOT NULL,
    "producto_id" INTEGER NOT NULL,
    "cantidad" INTEGER NOT NULL,
    "precio_unitario" DECIMAL(12,2) NOT NULL,

    CONSTRAINT "detalle_suscripcion_pkey" PRIMARY KEY ("detalle_suscripcion_id")
);

-- CreateTable
CREATE TABLE "detalle_venta" (
    "detalle_venta_id" SERIAL NOT NULL,
    "venta_id" INTEGER NOT NULL,
    "producto_id" INTEGER NOT NULL,
    "cantidad" INTEGER NOT NULL,
    "precio_unitario" DECIMAL(12,2) NOT NULL,
    "descuento" DECIMAL(12,2) NOT NULL DEFAULT 0,
    "subtotal" DECIMAL(14,2) NOT NULL,

    CONSTRAINT "detalle_venta_pkey" PRIMARY KEY ("detalle_venta_id")
);

-- CreateTable
CREATE TABLE "direccion" (
    "direccion_id" SERIAL NOT NULL,
    "cliente_id" INTEGER NOT NULL,
    "sector_id" INTEGER,
    "alias" VARCHAR(50),
    "calle_principal" VARCHAR(150),
    "calle_secundaria" VARCHAR(150),
    "numero" VARCHAR(20),
    "referencia" TEXT,
    "codigo_postal" VARCHAR(20),
    "latitud" DECIMAL(10,7),
    "longitud" DECIMAL(10,7),
    "es_principal" BOOLEAN NOT NULL DEFAULT false,
    "estado" VARCHAR(20) NOT NULL DEFAULT 'ACTIVO',

    CONSTRAINT "direccion_pkey" PRIMARY KEY ("direccion_id")
);

-- CreateTable
CREATE TABLE "empresa" (
    "empresa_id" SERIAL NOT NULL,
    "nombre" VARCHAR(150) NOT NULL,
    "razon_social" VARCHAR(200),
    "ruc" VARCHAR(20) NOT NULL,
    "telefono" VARCHAR(20),
    "email" VARCHAR(150),
    "direccion" TEXT,
    "estado" VARCHAR(20) NOT NULL DEFAULT 'ACTIVO',
    "fecha_creacion" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "fecha_actualizacion" TIMESTAMPTZ(6),

    CONSTRAINT "empresa_pkey" PRIMARY KEY ("empresa_id")
);

-- CreateTable
CREATE TABLE "entrega" (
    "entrega_id" SERIAL NOT NULL,
    "pedido_id" INTEGER NOT NULL,
    "cliente_id" INTEGER NOT NULL,
    "direccion_id" INTEGER NOT NULL,
    "ruta_id" INTEGER,
    "repartidor_id" INTEGER,
    "vehiculo_id" INTEGER,
    "fecha_programada" DATE NOT NULL,
    "hora_programada_inicio" TIME(6),
    "hora_programada_fin" TIME(6),
    "hora_salida" TIMESTAMPTZ(6),
    "hora_llegada" TIMESTAMPTZ(6),
    "hora_entrega" TIMESTAMPTZ(6),
    "estado" VARCHAR(30) NOT NULL DEFAULT 'PROGRAMADA',
    "observaciones" TEXT,
    "latitud_entrega" DECIMAL(10,7),
    "longitud_entrega" DECIMAL(10,7),
    "direccion_snapshot" TEXT,
    "referencia_snapshot" TEXT,

    CONSTRAINT "entrega_pkey" PRIMARY KEY ("entrega_id")
);

-- CreateTable
CREATE TABLE "envase" (
    "envase_id" SERIAL NOT NULL,
    "empresa_id" INTEGER NOT NULL,
    "codigo" VARCHAR(50) NOT NULL,
    "tipo" VARCHAR(50),
    "capacidad_litros" DECIMAL(8,2),
    "fecha_adquisicion" DATE,
    "estado" VARCHAR(20) NOT NULL DEFAULT 'DISPONIBLE',

    CONSTRAINT "envase_pkey" PRIMARY KEY ("envase_id")
);

-- CreateTable
CREATE TABLE "factura" (
    "factura_id" SERIAL NOT NULL,
    "venta_id" INTEGER,
    "pedido_id" INTEGER,
    "cliente_id" INTEGER NOT NULL,
    "numero_factura" VARCHAR(50) NOT NULL,
    "clave_acceso" VARCHAR(100),
    "fecha_emision" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "subtotal" DECIMAL(14,2) NOT NULL DEFAULT 0,
    "impuesto" DECIMAL(14,2) NOT NULL DEFAULT 0,
    "total" DECIMAL(14,2) NOT NULL DEFAULT 0,
    "estado" VARCHAR(20) NOT NULL DEFAULT 'BORRADOR',
    "xml_url" TEXT,
    "pdf_url" TEXT,
    "datos_fiscales_snapshot" JSONB,

    CONSTRAINT "factura_pkey" PRIMARY KEY ("factura_id")
);

-- CreateTable
CREATE TABLE "horario_ruta" (
    "horario_ruta_id" SERIAL NOT NULL,
    "ruta_id" INTEGER NOT NULL,
    "dia_semana" SMALLINT NOT NULL,
    "hora_inicio" TIME(6) NOT NULL,
    "hora_fin" TIME(6) NOT NULL,
    "estado" VARCHAR(20) NOT NULL DEFAULT 'ACTIVO',

    CONSTRAINT "horario_ruta_pkey" PRIMARY KEY ("horario_ruta_id")
);

-- CreateTable
CREATE TABLE "inventario" (
    "inventario_id" SERIAL NOT NULL,
    "sucursal_id" INTEGER NOT NULL,
    "producto_id" INTEGER NOT NULL,
    "cantidad_disponible" INTEGER NOT NULL DEFAULT 0,
    "cantidad_reservada" INTEGER NOT NULL DEFAULT 0,
    "stock_minimo" INTEGER NOT NULL DEFAULT 0,
    "fecha_actualizacion" TIMESTAMPTZ(6),

    CONSTRAINT "inventario_pkey" PRIMARY KEY ("inventario_id")
);

-- CreateTable
CREATE TABLE "mensaje_whatsapp" (
    "mensaje_id" SERIAL NOT NULL,
    "conversacion_id" INTEGER NOT NULL,
    "remitente" VARCHAR(20) NOT NULL,
    "tipo" VARCHAR(30) NOT NULL DEFAULT 'TEXTO',
    "contenido" TEXT,
    "fecha" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "message_external_id" VARCHAR(100),
    "estado" VARCHAR(20),

    CONSTRAINT "mensaje_whatsapp_pkey" PRIMARY KEY ("mensaje_id")
);

-- CreateTable
CREATE TABLE "movimiento_envase" (
    "movimiento_envase_id" SERIAL NOT NULL,
    "envase_id" INTEGER NOT NULL,
    "cliente_id" INTEGER,
    "entrega_id" INTEGER,
    "fecha" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "tipo_movimiento" VARCHAR(30) NOT NULL,
    "estado_anterior" VARCHAR(20),
    "estado_nuevo" VARCHAR(20) NOT NULL,
    "observacion" TEXT,

    CONSTRAINT "movimiento_envase_pkey" PRIMARY KEY ("movimiento_envase_id")
);

-- CreateTable
CREATE TABLE "movimiento_inventario" (
    "movimiento_id" SERIAL NOT NULL,
    "inventario_id" INTEGER NOT NULL,
    "usuario_id" INTEGER,
    "tipo_movimiento" VARCHAR(30) NOT NULL,
    "cantidad" INTEGER NOT NULL,
    "referencia_tipo" VARCHAR(50),
    "referencia_id" INTEGER,
    "fecha" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "observacion" TEXT,

    CONSTRAINT "movimiento_inventario_pkey" PRIMARY KEY ("movimiento_id")
);

-- CreateTable
CREATE TABLE "notificacion" (
    "notificacion_id" SERIAL NOT NULL,
    "cliente_id" INTEGER,
    "entrega_id" INTEGER,
    "tipo" VARCHAR(50) NOT NULL,
    "canal" VARCHAR(20) NOT NULL,
    "titulo" VARCHAR(150),
    "mensaje" TEXT NOT NULL,
    "fecha_programada" TIMESTAMPTZ(6),
    "fecha_enviada" TIMESTAMPTZ(6),
    "estado" VARCHAR(20) NOT NULL DEFAULT 'PENDIENTE',

    CONSTRAINT "notificacion_pkey" PRIMARY KEY ("notificacion_id")
);

-- CreateTable
CREATE TABLE "pago" (
    "pago_id" SERIAL NOT NULL,
    "venta_id" INTEGER,
    "pedido_id" INTEGER,
    "fecha_pago" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "metodo_pago" VARCHAR(30) NOT NULL,
    "monto" DECIMAL(14,2) NOT NULL,
    "referencia" VARCHAR(100),
    "estado" VARCHAR(20) NOT NULL DEFAULT 'CONFIRMADO',

    CONSTRAINT "pago_pkey" PRIMARY KEY ("pago_id")
);

-- CreateTable
CREATE TABLE "pedido" (
    "pedido_id" SERIAL NOT NULL,
    "cliente_id" INTEGER NOT NULL,
    "sucursal_id" INTEGER NOT NULL,
    "direccion_id" INTEGER NOT NULL,
    "suscripcion_id" INTEGER,
    "canal_origen" VARCHAR(30) NOT NULL DEFAULT 'ADMIN',
    "fecha_pedido" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "fecha_entrega_solicitada" DATE,
    "estado" VARCHAR(30) NOT NULL DEFAULT 'PENDIENTE',
    "subtotal" DECIMAL(14,2) NOT NULL DEFAULT 0,
    "descuento" DECIMAL(14,2) NOT NULL DEFAULT 0,
    "impuesto" DECIMAL(14,2) NOT NULL DEFAULT 0,
    "total" DECIMAL(14,2) NOT NULL DEFAULT 0,
    "observaciones" TEXT,
    "fecha_creacion" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "pedido_pkey" PRIMARY KEY ("pedido_id")
);

-- CreateTable
CREATE TABLE "producto" (
    "producto_id" SERIAL NOT NULL,
    "empresa_id" INTEGER NOT NULL,
    "codigo" VARCHAR(30) NOT NULL,
    "nombre" VARCHAR(150) NOT NULL,
    "descripcion" TEXT,
    "categoria" VARCHAR(50),
    "capacidad_litros" DECIMAL(8,2),
    "precio" DECIMAL(12,2) NOT NULL,
    "costo" DECIMAL(12,2),
    "requiere_envase" BOOLEAN NOT NULL DEFAULT false,
    "estado" VARCHAR(20) NOT NULL DEFAULT 'ACTIVO',
    "fecha_creacion" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "producto_pkey" PRIMARY KEY ("producto_id")
);

-- CreateTable
CREATE TABLE "repartidor" (
    "usuario_id" INTEGER NOT NULL,
    "licencia" VARCHAR(30),
    "tipo_licencia" VARCHAR(20),
    "fecha_vencimiento_licencia" DATE,
    "estado" VARCHAR(20) NOT NULL DEFAULT 'ACTIVO',

    CONSTRAINT "repartidor_pkey" PRIMARY KEY ("usuario_id")
);

-- CreateTable
CREATE TABLE "rol" (
    "rol_id" SERIAL NOT NULL,
    "nombre" VARCHAR(50) NOT NULL,
    "descripcion" TEXT,
    "estado" VARCHAR(20) NOT NULL DEFAULT 'ACTIVO',

    CONSTRAINT "rol_pkey" PRIMARY KEY ("rol_id")
);

-- CreateTable
CREATE TABLE "ruta" (
    "ruta_id" SERIAL NOT NULL,
    "sucursal_id" INTEGER NOT NULL,
    "nombre" VARCHAR(100) NOT NULL,
    "descripcion" TEXT,
    "estado" VARCHAR(20) NOT NULL DEFAULT 'ACTIVO',

    CONSTRAINT "ruta_pkey" PRIMARY KEY ("ruta_id")
);

-- CreateTable
CREATE TABLE "ruta_sector" (
    "ruta_id" INTEGER NOT NULL,
    "sector_id" INTEGER NOT NULL,
    "orden" INTEGER NOT NULL DEFAULT 0,

    CONSTRAINT "ruta_sector_pkey" PRIMARY KEY ("ruta_id","sector_id")
);

-- CreateTable
CREATE TABLE "sector" (
    "sector_id" SERIAL NOT NULL,
    "sucursal_id" INTEGER NOT NULL,
    "nombre" VARCHAR(100) NOT NULL,
    "descripcion" TEXT,
    "estado" VARCHAR(20) NOT NULL DEFAULT 'ACTIVO',

    CONSTRAINT "sector_pkey" PRIMARY KEY ("sector_id")
);

-- CreateTable
CREATE TABLE "solicitud_ia" (
    "solicitud_ia_id" SERIAL NOT NULL,
    "conversacion_id" INTEGER,
    "tipo_accion" VARCHAR(50) NOT NULL,
    "entrada" TEXT,
    "respuesta" TEXT,
    "herramienta_utilizada" VARCHAR(100),
    "resultado" VARCHAR(30),
    "modelo" VARCHAR(50),
    "tokens_entrada" INTEGER,
    "tokens_salida" INTEGER,
    "duracion_ms" INTEGER,
    "fecha" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "solicitud_ia_pkey" PRIMARY KEY ("solicitud_ia_id")
);

-- CreateTable
CREATE TABLE "sucursal" (
    "sucursal_id" SERIAL NOT NULL,
    "empresa_id" INTEGER NOT NULL,
    "codigo" VARCHAR(20),
    "nombre" VARCHAR(150) NOT NULL,
    "tipo" VARCHAR(50),
    "direccion" TEXT,
    "telefono" VARCHAR(20),
    "email" VARCHAR(150),
    "latitud" DECIMAL(10,7),
    "longitud" DECIMAL(10,7),
    "estado" VARCHAR(20) NOT NULL DEFAULT 'ACTIVO',
    "fecha_creacion" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "sucursal_pkey" PRIMARY KEY ("sucursal_id")
);

-- CreateTable
CREATE TABLE "suscripcion" (
    "suscripcion_id" SERIAL NOT NULL,
    "cliente_id" INTEGER NOT NULL,
    "direccion_id" INTEGER NOT NULL,
    "sucursal_id" INTEGER NOT NULL,
    "ruta_id" INTEGER,
    "frecuencia" VARCHAR(30) NOT NULL,
    "dia_semana" SMALLINT,
    "hora_inicio" TIME(6),
    "hora_fin" TIME(6),
    "fecha_inicio" DATE NOT NULL,
    "fecha_fin" DATE,
    "proxima_entrega" DATE,
    "ultima_generacion" TIMESTAMPTZ(6),
    "estado" VARCHAR(20) NOT NULL DEFAULT 'ACTIVA',
    "observaciones" TEXT,
    "fecha_creacion" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "suscripcion_pkey" PRIMARY KEY ("suscripcion_id")
);

-- CreateTable
CREATE TABLE "usuario" (
    "usuario_id" SERIAL NOT NULL,
    "empresa_id" INTEGER NOT NULL,
    "sucursal_id" INTEGER,
    "nombre" VARCHAR(100) NOT NULL,
    "apellido" VARCHAR(100),
    "cedula" VARCHAR(20),
    "telefono" VARCHAR(20),
    "email" VARCHAR(150) NOT NULL,
    "password_hash" VARCHAR(255) NOT NULL,
    "estado" VARCHAR(20) NOT NULL DEFAULT 'ACTIVO',
    "ultimo_acceso" TIMESTAMPTZ(6),
    "fecha_creacion" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "fecha_actualizacion" TIMESTAMPTZ(6),

    CONSTRAINT "usuario_pkey" PRIMARY KEY ("usuario_id")
);

-- CreateTable
CREATE TABLE "usuario_rol" (
    "usuario_id" INTEGER NOT NULL,
    "rol_id" INTEGER NOT NULL,
    "fecha_asignacion" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "usuario_rol_pkey" PRIMARY KEY ("usuario_id","rol_id")
);

-- CreateTable
CREATE TABLE "vehiculo" (
    "vehiculo_id" SERIAL NOT NULL,
    "sucursal_id" INTEGER NOT NULL,
    "placa" VARCHAR(15) NOT NULL,
    "marca" VARCHAR(50),
    "modelo" VARCHAR(50),
    "anio" SMALLINT,
    "tipo" VARCHAR(30),
    "capacidad" INTEGER,
    "estado" VARCHAR(20) NOT NULL DEFAULT 'ACTIVO',

    CONSTRAINT "vehiculo_pkey" PRIMARY KEY ("vehiculo_id")
);

-- CreateTable
CREATE TABLE "venta" (
    "venta_id" SERIAL NOT NULL,
    "sucursal_id" INTEGER NOT NULL,
    "cliente_id" INTEGER,
    "usuario_id" INTEGER NOT NULL,
    "fecha_venta" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "subtotal" DECIMAL(14,2) NOT NULL DEFAULT 0,
    "descuento" DECIMAL(14,2) NOT NULL DEFAULT 0,
    "impuesto" DECIMAL(14,2) NOT NULL DEFAULT 0,
    "total" DECIMAL(14,2) NOT NULL DEFAULT 0,
    "estado" VARCHAR(20) NOT NULL DEFAULT 'COMPLETADA',

    CONSTRAINT "venta_pkey" PRIMARY KEY ("venta_id")
);

-- CreateIndex
CREATE INDEX "idx_asignacion_fecha" ON "asignacion_ruta"("fecha");

-- CreateIndex
CREATE INDEX "idx_asignacion_repartidor" ON "asignacion_ruta"("repartidor_id");

-- CreateIndex
CREATE UNIQUE INDEX "uq_asignacion_ruta_fecha" ON "asignacion_ruta"("ruta_id", "fecha");

-- CreateIndex
CREATE INDEX "idx_auditoria_entidad" ON "auditoria"("entidad", "entidad_id");

-- CreateIndex
CREATE INDEX "idx_auditoria_fecha" ON "auditoria"("fecha");

-- CreateIndex
CREATE INDEX "idx_auditoria_usuario" ON "auditoria"("usuario_id");

-- CreateIndex
CREATE INDEX "idx_cliente_cedula" ON "cliente"("cedula_ruc");

-- CreateIndex
CREATE INDEX "idx_cliente_empresa" ON "cliente"("empresa_id");

-- CreateIndex
CREATE INDEX "idx_cliente_whatsapp" ON "cliente"("whatsapp");

-- CreateIndex
CREATE INDEX "idx_conversacion_cliente" ON "conversacion_whatsapp"("cliente_id");

-- CreateIndex
CREATE INDEX "idx_conversacion_telefono" ON "conversacion_whatsapp"("telefono");

-- CreateIndex
CREATE INDEX "idx_detalle_entrega_entrega" ON "detalle_entrega"("entrega_id");

-- CreateIndex
CREATE INDEX "idx_detalle_pedido_pedido" ON "detalle_pedido"("pedido_id");

-- CreateIndex
CREATE UNIQUE INDEX "uq_detalle_suscripcion_producto" ON "detalle_suscripcion"("suscripcion_id", "producto_id");

-- CreateIndex
CREATE UNIQUE INDEX "uq_direccion_principal_cliente" ON "direccion"("cliente_id") WHERE (es_principal = true AND estado = 'ACTIVO');

-- CreateIndex
CREATE UNIQUE INDEX "uq_empresa_ruc" ON "empresa"("ruc");

-- CreateIndex
CREATE INDEX "idx_entrega_estado" ON "entrega"("estado");

-- CreateIndex
CREATE INDEX "idx_entrega_fecha_programada" ON "entrega"("fecha_programada");

-- CreateIndex
CREATE INDEX "idx_entrega_pedido" ON "entrega"("pedido_id");

-- CreateIndex
CREATE INDEX "idx_entrega_repartidor" ON "entrega"("repartidor_id");

-- CreateIndex
CREATE INDEX "idx_entrega_ruta_fecha" ON "entrega"("ruta_id", "fecha_programada");

-- CreateIndex
CREATE INDEX "idx_envase_estado" ON "envase"("estado");

-- CreateIndex
CREATE UNIQUE INDEX "uq_envase_codigo_empresa" ON "envase"("empresa_id", "codigo");

-- CreateIndex
CREATE UNIQUE INDEX "uq_factura_numero" ON "factura"("numero_factura");

-- CreateIndex
CREATE UNIQUE INDEX "uq_factura_clave" ON "factura"("clave_acceso");

-- CreateIndex
CREATE INDEX "idx_factura_cliente" ON "factura"("cliente_id");

-- CreateIndex
CREATE INDEX "idx_factura_fecha" ON "factura"("fecha_emision");

-- CreateIndex
CREATE INDEX "idx_factura_pedido" ON "factura"("pedido_id");

-- CreateIndex
CREATE INDEX "idx_factura_venta" ON "factura"("venta_id");

-- CreateIndex
CREATE UNIQUE INDEX "uq_horario_ruta_dia" ON "horario_ruta"("ruta_id", "dia_semana");

-- CreateIndex
CREATE UNIQUE INDEX "uq_inventario_sucursal_producto" ON "inventario"("sucursal_id", "producto_id");

-- CreateIndex
CREATE UNIQUE INDEX "uq_mensaje_external_id" ON "mensaje_whatsapp"("message_external_id");

-- CreateIndex
CREATE INDEX "idx_mensaje_conversacion" ON "mensaje_whatsapp"("conversacion_id");

-- CreateIndex
CREATE INDEX "idx_mensaje_fecha" ON "mensaje_whatsapp"("fecha");

-- CreateIndex
CREATE INDEX "idx_mov_envase_cliente" ON "movimiento_envase"("cliente_id");

-- CreateIndex
CREATE INDEX "idx_mov_envase_envase" ON "movimiento_envase"("envase_id");

-- CreateIndex
CREATE INDEX "idx_mov_inv_fecha" ON "movimiento_inventario"("fecha");

-- CreateIndex
CREATE INDEX "idx_mov_inv_inventario" ON "movimiento_inventario"("inventario_id");

-- CreateIndex
CREATE INDEX "idx_notificacion_cliente" ON "notificacion"("cliente_id");

-- CreateIndex
CREATE INDEX "idx_notificacion_estado" ON "notificacion"("estado") WHERE ((estado)::text = 'PENDIENTE'::text);

-- CreateIndex
CREATE INDEX "idx_pago_fecha" ON "pago"("fecha_pago");

-- CreateIndex
CREATE INDEX "idx_pago_pedido" ON "pago"("pedido_id");

-- CreateIndex
CREATE INDEX "idx_pago_venta" ON "pago"("venta_id");

-- CreateIndex
CREATE INDEX "idx_pedido_cliente" ON "pedido"("cliente_id");

-- CreateIndex
CREATE INDEX "idx_pedido_estado" ON "pedido"("estado");

-- CreateIndex
CREATE INDEX "idx_pedido_fecha" ON "pedido"("fecha_pedido");

-- CreateIndex
CREATE INDEX "idx_pedido_sucursal" ON "pedido"("sucursal_id");

-- CreateIndex
CREATE INDEX "idx_pedido_suscripcion" ON "pedido"("suscripcion_id");

-- CreateIndex
CREATE INDEX "idx_producto_empresa" ON "producto"("empresa_id");

-- CreateIndex
CREATE UNIQUE INDEX "uq_producto_codigo_empresa" ON "producto"("empresa_id", "codigo");

-- CreateIndex
CREATE UNIQUE INDEX "uq_rol_nombre" ON "rol"("nombre");

-- CreateIndex
CREATE INDEX "idx_ruta_sucursal" ON "ruta"("sucursal_id");

-- CreateIndex
CREATE UNIQUE INDEX "uq_ruta_nombre_sucursal" ON "ruta"("sucursal_id", "nombre");

-- CreateIndex
CREATE INDEX "idx_sector_sucursal" ON "sector"("sucursal_id");

-- CreateIndex
CREATE UNIQUE INDEX "uq_sector_nombre_sucursal" ON "sector"("sucursal_id", "nombre");

-- CreateIndex
CREATE INDEX "idx_solicitud_ia_conversacion" ON "solicitud_ia"("conversacion_id");

-- CreateIndex
CREATE INDEX "idx_solicitud_ia_fecha" ON "solicitud_ia"("fecha");

-- CreateIndex
CREATE INDEX "idx_sucursal_empresa" ON "sucursal"("empresa_id");

-- CreateIndex
CREATE UNIQUE INDEX "uq_sucursal_codigo_empresa" ON "sucursal"("empresa_id", "codigo");

-- CreateIndex
CREATE INDEX "idx_suscripcion_cliente" ON "suscripcion"("cliente_id");

-- CreateIndex
CREATE INDEX "idx_suscripcion_proxima_entrega" ON "suscripcion"("proxima_entrega") WHERE ((estado)::text = 'ACTIVA'::text);

-- CreateIndex
CREATE INDEX "idx_suscripcion_ruta" ON "suscripcion"("ruta_id");

-- CreateIndex
CREATE UNIQUE INDEX "uq_usuario_email" ON "usuario"("email");

-- CreateIndex
CREATE INDEX "idx_usuario_empresa" ON "usuario"("empresa_id");

-- CreateIndex
CREATE INDEX "idx_usuario_sucursal" ON "usuario"("sucursal_id");

-- CreateIndex
CREATE UNIQUE INDEX "uq_vehiculo_placa" ON "vehiculo"("placa");

-- CreateIndex
CREATE INDEX "idx_vehiculo_sucursal" ON "vehiculo"("sucursal_id");

-- CreateIndex
CREATE INDEX "idx_venta_fecha" ON "venta"("fecha_venta");

-- CreateIndex
CREATE INDEX "idx_venta_sucursal" ON "venta"("sucursal_id");

-- AddForeignKey
ALTER TABLE "asignacion_ruta" ADD CONSTRAINT "asignacion_ruta_repartidor_id_fkey" FOREIGN KEY ("repartidor_id") REFERENCES "repartidor"("usuario_id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "asignacion_ruta" ADD CONSTRAINT "asignacion_ruta_ruta_id_fkey" FOREIGN KEY ("ruta_id") REFERENCES "ruta"("ruta_id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "asignacion_ruta" ADD CONSTRAINT "asignacion_ruta_vehiculo_id_fkey" FOREIGN KEY ("vehiculo_id") REFERENCES "vehiculo"("vehiculo_id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "auditoria" ADD CONSTRAINT "auditoria_usuario_id_fkey" FOREIGN KEY ("usuario_id") REFERENCES "usuario"("usuario_id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "cliente" ADD CONSTRAINT "cliente_empresa_id_fkey" FOREIGN KEY ("empresa_id") REFERENCES "empresa"("empresa_id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "conversacion_whatsapp" ADD CONSTRAINT "conversacion_whatsapp_cliente_id_fkey" FOREIGN KEY ("cliente_id") REFERENCES "cliente"("cliente_id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "detalle_entrega" ADD CONSTRAINT "detalle_entrega_entrega_id_fkey" FOREIGN KEY ("entrega_id") REFERENCES "entrega"("entrega_id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "detalle_entrega" ADD CONSTRAINT "detalle_entrega_producto_id_fkey" FOREIGN KEY ("producto_id") REFERENCES "producto"("producto_id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "detalle_factura" ADD CONSTRAINT "detalle_factura_factura_id_fkey" FOREIGN KEY ("factura_id") REFERENCES "factura"("factura_id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "detalle_factura" ADD CONSTRAINT "detalle_factura_producto_id_fkey" FOREIGN KEY ("producto_id") REFERENCES "producto"("producto_id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "detalle_pedido" ADD CONSTRAINT "detalle_pedido_pedido_id_fkey" FOREIGN KEY ("pedido_id") REFERENCES "pedido"("pedido_id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "detalle_pedido" ADD CONSTRAINT "detalle_pedido_producto_id_fkey" FOREIGN KEY ("producto_id") REFERENCES "producto"("producto_id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "detalle_suscripcion" ADD CONSTRAINT "detalle_suscripcion_producto_id_fkey" FOREIGN KEY ("producto_id") REFERENCES "producto"("producto_id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "detalle_suscripcion" ADD CONSTRAINT "detalle_suscripcion_suscripcion_id_fkey" FOREIGN KEY ("suscripcion_id") REFERENCES "suscripcion"("suscripcion_id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "detalle_venta" ADD CONSTRAINT "detalle_venta_producto_id_fkey" FOREIGN KEY ("producto_id") REFERENCES "producto"("producto_id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "detalle_venta" ADD CONSTRAINT "detalle_venta_venta_id_fkey" FOREIGN KEY ("venta_id") REFERENCES "venta"("venta_id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "direccion" ADD CONSTRAINT "direccion_cliente_id_fkey" FOREIGN KEY ("cliente_id") REFERENCES "cliente"("cliente_id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "direccion" ADD CONSTRAINT "direccion_sector_id_fkey" FOREIGN KEY ("sector_id") REFERENCES "sector"("sector_id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "entrega" ADD CONSTRAINT "entrega_cliente_id_fkey" FOREIGN KEY ("cliente_id") REFERENCES "cliente"("cliente_id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "entrega" ADD CONSTRAINT "entrega_direccion_id_fkey" FOREIGN KEY ("direccion_id") REFERENCES "direccion"("direccion_id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "entrega" ADD CONSTRAINT "entrega_pedido_id_fkey" FOREIGN KEY ("pedido_id") REFERENCES "pedido"("pedido_id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "entrega" ADD CONSTRAINT "entrega_repartidor_id_fkey" FOREIGN KEY ("repartidor_id") REFERENCES "repartidor"("usuario_id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "entrega" ADD CONSTRAINT "entrega_ruta_id_fkey" FOREIGN KEY ("ruta_id") REFERENCES "ruta"("ruta_id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "entrega" ADD CONSTRAINT "entrega_vehiculo_id_fkey" FOREIGN KEY ("vehiculo_id") REFERENCES "vehiculo"("vehiculo_id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "envase" ADD CONSTRAINT "envase_empresa_id_fkey" FOREIGN KEY ("empresa_id") REFERENCES "empresa"("empresa_id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "factura" ADD CONSTRAINT "factura_cliente_id_fkey" FOREIGN KEY ("cliente_id") REFERENCES "cliente"("cliente_id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "factura" ADD CONSTRAINT "factura_pedido_id_fkey" FOREIGN KEY ("pedido_id") REFERENCES "pedido"("pedido_id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "factura" ADD CONSTRAINT "factura_venta_id_fkey" FOREIGN KEY ("venta_id") REFERENCES "venta"("venta_id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "horario_ruta" ADD CONSTRAINT "horario_ruta_ruta_id_fkey" FOREIGN KEY ("ruta_id") REFERENCES "ruta"("ruta_id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "inventario" ADD CONSTRAINT "inventario_producto_id_fkey" FOREIGN KEY ("producto_id") REFERENCES "producto"("producto_id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "inventario" ADD CONSTRAINT "inventario_sucursal_id_fkey" FOREIGN KEY ("sucursal_id") REFERENCES "sucursal"("sucursal_id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "mensaje_whatsapp" ADD CONSTRAINT "mensaje_whatsapp_conversacion_id_fkey" FOREIGN KEY ("conversacion_id") REFERENCES "conversacion_whatsapp"("conversacion_id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "movimiento_envase" ADD CONSTRAINT "movimiento_envase_cliente_id_fkey" FOREIGN KEY ("cliente_id") REFERENCES "cliente"("cliente_id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "movimiento_envase" ADD CONSTRAINT "movimiento_envase_entrega_id_fkey" FOREIGN KEY ("entrega_id") REFERENCES "entrega"("entrega_id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "movimiento_envase" ADD CONSTRAINT "movimiento_envase_envase_id_fkey" FOREIGN KEY ("envase_id") REFERENCES "envase"("envase_id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "movimiento_inventario" ADD CONSTRAINT "movimiento_inventario_inventario_id_fkey" FOREIGN KEY ("inventario_id") REFERENCES "inventario"("inventario_id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "movimiento_inventario" ADD CONSTRAINT "movimiento_inventario_usuario_id_fkey" FOREIGN KEY ("usuario_id") REFERENCES "usuario"("usuario_id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "notificacion" ADD CONSTRAINT "notificacion_cliente_id_fkey" FOREIGN KEY ("cliente_id") REFERENCES "cliente"("cliente_id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "notificacion" ADD CONSTRAINT "notificacion_entrega_id_fkey" FOREIGN KEY ("entrega_id") REFERENCES "entrega"("entrega_id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "pago" ADD CONSTRAINT "pago_pedido_id_fkey" FOREIGN KEY ("pedido_id") REFERENCES "pedido"("pedido_id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "pago" ADD CONSTRAINT "pago_venta_id_fkey" FOREIGN KEY ("venta_id") REFERENCES "venta"("venta_id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "pedido" ADD CONSTRAINT "pedido_cliente_id_fkey" FOREIGN KEY ("cliente_id") REFERENCES "cliente"("cliente_id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "pedido" ADD CONSTRAINT "pedido_direccion_id_fkey" FOREIGN KEY ("direccion_id") REFERENCES "direccion"("direccion_id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "pedido" ADD CONSTRAINT "pedido_sucursal_id_fkey" FOREIGN KEY ("sucursal_id") REFERENCES "sucursal"("sucursal_id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "pedido" ADD CONSTRAINT "pedido_suscripcion_id_fkey" FOREIGN KEY ("suscripcion_id") REFERENCES "suscripcion"("suscripcion_id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "producto" ADD CONSTRAINT "producto_empresa_id_fkey" FOREIGN KEY ("empresa_id") REFERENCES "empresa"("empresa_id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "repartidor" ADD CONSTRAINT "repartidor_usuario_id_fkey" FOREIGN KEY ("usuario_id") REFERENCES "usuario"("usuario_id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ruta" ADD CONSTRAINT "ruta_sucursal_id_fkey" FOREIGN KEY ("sucursal_id") REFERENCES "sucursal"("sucursal_id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ruta_sector" ADD CONSTRAINT "ruta_sector_ruta_id_fkey" FOREIGN KEY ("ruta_id") REFERENCES "ruta"("ruta_id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ruta_sector" ADD CONSTRAINT "ruta_sector_sector_id_fkey" FOREIGN KEY ("sector_id") REFERENCES "sector"("sector_id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "sector" ADD CONSTRAINT "sector_sucursal_id_fkey" FOREIGN KEY ("sucursal_id") REFERENCES "sucursal"("sucursal_id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "solicitud_ia" ADD CONSTRAINT "solicitud_ia_conversacion_id_fkey" FOREIGN KEY ("conversacion_id") REFERENCES "conversacion_whatsapp"("conversacion_id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "sucursal" ADD CONSTRAINT "sucursal_empresa_id_fkey" FOREIGN KEY ("empresa_id") REFERENCES "empresa"("empresa_id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "suscripcion" ADD CONSTRAINT "suscripcion_cliente_id_fkey" FOREIGN KEY ("cliente_id") REFERENCES "cliente"("cliente_id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "suscripcion" ADD CONSTRAINT "suscripcion_direccion_id_fkey" FOREIGN KEY ("direccion_id") REFERENCES "direccion"("direccion_id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "suscripcion" ADD CONSTRAINT "suscripcion_ruta_id_fkey" FOREIGN KEY ("ruta_id") REFERENCES "ruta"("ruta_id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "suscripcion" ADD CONSTRAINT "suscripcion_sucursal_id_fkey" FOREIGN KEY ("sucursal_id") REFERENCES "sucursal"("sucursal_id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "usuario" ADD CONSTRAINT "usuario_empresa_id_fkey" FOREIGN KEY ("empresa_id") REFERENCES "empresa"("empresa_id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "usuario" ADD CONSTRAINT "usuario_sucursal_id_fkey" FOREIGN KEY ("sucursal_id") REFERENCES "sucursal"("sucursal_id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "usuario_rol" ADD CONSTRAINT "usuario_rol_rol_id_fkey" FOREIGN KEY ("rol_id") REFERENCES "rol"("rol_id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "usuario_rol" ADD CONSTRAINT "usuario_rol_usuario_id_fkey" FOREIGN KEY ("usuario_id") REFERENCES "usuario"("usuario_id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "vehiculo" ADD CONSTRAINT "vehiculo_sucursal_id_fkey" FOREIGN KEY ("sucursal_id") REFERENCES "sucursal"("sucursal_id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "venta" ADD CONSTRAINT "venta_cliente_id_fkey" FOREIGN KEY ("cliente_id") REFERENCES "cliente"("cliente_id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "venta" ADD CONSTRAINT "venta_sucursal_id_fkey" FOREIGN KEY ("sucursal_id") REFERENCES "sucursal"("sucursal_id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "venta" ADD CONSTRAINT "venta_usuario_id_fkey" FOREIGN KEY ("usuario_id") REFERENCES "usuario"("usuario_id") ON DELETE RESTRICT ON UPDATE CASCADE;
