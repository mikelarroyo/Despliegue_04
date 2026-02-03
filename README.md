<div align="center">

# 🚀 Infraestructura de Servidor Web y DNS con Docker

### *Plataforma automatizada de despliegue para entornos educativos*

![Docker](https://img.shields.io/badge/Docker-2496ED?style=for-the-badge&logo=docker&logoColor=white)
![Nginx](https://img.shields.io/badge/Nginx-009639?style=for-the-badge&logo=nginx&logoColor=white)
![Grafana](https://img.shields.io/badge/Grafana-F46800?style=for-the-badge&logo=grafana&logoColor=white)
![Ubuntu](https://img.shields.io/badge/Ubuntu-E95420?style=for-the-badge&logo=ubuntu&logoColor=white)

</div>

---

## 📋 Índice

- [Introducción](#-introducción)
- [Requisitos Previos](#-requisitos-previos)
- [Guía de Despliegue](#-guía-de-despliegue)
- [Paneles de Administración](#-paneles-de-administración)
- [Gestión de Usuarios](#-gestión-de-usuarios)
- [Runbook de Despliegue](#-runbook-de-despliegue)
- [Plantillas Disponibles](#-plantillas-disponibles)
- [Estado del Sistema](#-estado-del-sistema)

---

## 🎯 Introducción

Este repositorio contiene una **infraestructura completa** para desplegar aplicaciones web en entornos educativos. La solución integra:

- ✅ **Gestión de contenedores** con Docker
- ✅ **Proxy inverso** con HTTPS automático
- ✅ **DNS autoritativo dinámico** 
- ✅ **Monitorización en tiempo real**
- ✅ **Automatización** de gestión de usuarios

---

## 🔧 Requisitos Previos

### Sistema Operativo
```bash
Ubuntu Server / Debian (LTS recomendado)
```

### Software Necesario
- **Docker Engine** (v24.0+)
- **Docker Compose Plugin** (v2.20+)

### Puertos Requeridos

| Puerto | Servicio | Descripción |
|--------|----------|-------------|
| `80` | HTTP | Tráfico web público |
| `443` | HTTPS | Tráfico web seguro |
| `81` | NPM Admin | Gestión del proxy |
| `53` | DNS | Servidor DNS (UDP/TCP) |
| `9443` | Portainer | Gestión de contenedores |
| `3000` | Grafana | Dashboard de monitorización |
| `22` | SSH | Acceso remoto al servidor |

---

## 🚀 Guía de Despliegue

> ⚠️ **IMPORTANTE**: Sigue el orden indicado. El módulo DNS crea la red troncal `red_servidor` necesaria para todos los servicios.

### 📍 Paso 1: Sistema DNS y Red Troncal

El módulo **dns_aula** inicializa la infraestructura de red y DNS.

```bash
cd dns_aula
cp .env.example .env
nano .env  # Define HOST_IP=tu_ip_servidor
docker compose up -d
```

> 💡 Este contenedor crea la red externa `red_servidor` y genera zonas DNS desde `students.csv`.

---

### 📍 Paso 2: Infraestructura de Servicios

Despliega **Nginx Proxy Manager**, **Portainer** y el **Stack de Monitorización**.

```bash
cd ../infraestructura
docker compose up -d
```

> 💡 Los servicios se conectan automáticamente a la red creada en el Paso 1.

---

### 📍 Paso 3: Scripts de Gestión

Habilita el script de creación automatizada de usuarios.

```bash
cd ..
chmod +x crear_usuario.sh
```

---

## 🎛️ Paneles de Administración

<table>
<tr>
<td width="33%" align="center">

### 🔒 Nginx Proxy Manager

**URL:** `http://ip-servidor:81`

**Credenciales:**
- Usuario: `admin@example.com`
- Password: `changeme`

</td>
<td width="33%" align="center">

### 🐳 Portainer

**URL:** `https://ip-servidor:9443`

**Configuración:**
- Crear usuario en primer acceso

</td>
<td width="33%" align="center">

### 📊 Grafana

**URL:** `http://ip-servidor:3000`

**Credenciales:**
- Usuario: `admin`
- Password: `admin`

</td>
</tr>
</table>

---

## 👥 Gestión de Usuarios

### 🌐 A. Altas en el DNS (Automático)

Asigna dominios personalizados sin editar configuraciones complejas.

**Pasos:**

1. Edita el archivo CSV:
   ```bash
   nano dns_aula/coredns/students.csv
   ```

2. Añade una línea con formato: `nombre,ip` (sin espacios)
   ```csv
   mikel,172.20.10.13
   juan,172.20.10.14
   ```

3. Aplica los cambios:
   ```bash
   docker compose -f dns_aula/docker-compose.yml restart dns-init
   ```

---

### 💻 B. Usuarios de Sistema (Script)

Crea usuarios con entorno Docker preconfigurado.

**Uso:**
```bash
sudo ./crear_usuario.sh nombre_alumno
```

**Acciones realizadas:**
- ✅ Crea usuario en el sistema
- ✅ Lo añade al grupo `docker`
- ✅ Genera carpeta `~/apps` para proyectos

---

## 📦 Runbook de Despliegue

### Paso a paso para publicar aplicaciones

#### 1️⃣ Requisito de Red (CRUCIAL)

Tu `docker-compose.yml` **DEBE** incluir esta configuración:

```yaml
networks:
  default:
    external: true
    name: red_servidor
```

#### 2️⃣ Flujo de Publicación

```bash
# 1. Copiar proyecto
cp -r mi-app ~/apps/mi-app

# 2. Levantar contenedor
cd ~/apps/mi-app
docker compose up -d

# 3. Configurar proxy (interfaz web)
```

#### 3️⃣ Configuración en Nginx Proxy Manager

| Campo | Valor |
|-------|-------|
| **Domain Names** | `nombre-alumno.2daw` |
| **Forward Hostname** | Nombre del contenedor |
| **Forward Port** | Puerto interno (ej: `80`) |

---

## 📚 Plantillas Disponibles

Ejemplos listos para pruebas offline:

<div align="center">

| Plantilla | Descripción | Ruta |
|-----------|-------------|------|
| 🌐 **Web Simple** | Servidor estático básico | `plantillas/01-web-simple` |
| 🗄️ **Adminer** | Cliente de base de datos | `plantillas/02-adminer` |

</div>

---

## ✅ Estado del Sistema

### Infraestructura Validada

<div align="center">

```mermaid
graph LR
    A[DNS Dinámico] -->|CSV| B[CoreDNS]
    C[Nginx Proxy] -->|SSL/TLS| D[Apps]
    E[Grafana] -->|Métricas| F[Observabilidad]
    G[Portainer] -->|Gestión| H[Contenedores]
```

</div>

**Funcionalidades activas:**
- 🔄 **DNS Dinámico**: Autoconfiguración mediante CSV
- 🔐 **HTTPS**: Gestión centralizada de certificados
- 📊 **Observabilidad**: Métricas en tiempo real
- 🏢 **Multitenencia**: Aislamiento de proyectos

---

<div align="center">

### 🎓 Desarrollado para entornos educativos

**Versión 1.0** | Febrero 2026

</div>