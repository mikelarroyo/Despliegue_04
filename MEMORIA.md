<div align="center">

# 📘 Memoria Técnica
## Infraestructura de Servicios y DNS Autoritativo con Docker

![Docker](https://img.shields.io/badge/Docker-2496ED?style=for-the-badge&logo=docker&logoColor=white)
![CoreDNS](https://img.shields.io/badge/CoreDNS-3F51B5?style=for-the-badge&logo=coredns&logoColor=white)
![Prometheus](https://img.shields.io/badge/Prometheus-E6522C?style=for-the-badge&logo=prometheus&logoColor=white)
![Portainer](https://img.shields.io/badge/Portainer-13BEF9?style=for-the-badge&logo=portainer&logoColor=white)

</div>

---

## 📑 Índice

- [Introducción y Objetivos](#-introducción-y-objetivos)
- [Arquitectura de la Solución](#-arquitectura-de-la-solución)
- [Detalles de Implementación Técnica](#-detalles-de-implementación-técnica)
- [Monitorización y Operativa](#-monitorización-y-operativa)
- [Estructura de Archivos y Despliegue](#-estructura-de-archivos-y-despliegue)
- [Conclusión](#-conclusión)

---

## 🎯 Introducción y Objetivos

El presente proyecto tiene como objetivo el **diseño, implementación y documentación** de una infraestructura de servidor basada en contenedores Docker. La finalidad es crear un entorno robusto y escalable que permita el despliegue de aplicaciones web y la resolución de nombres de dominio en un entorno de red local simulado.

### 🎓 Objetivos Técnicos Alcanzados

<table>
<tr>
<td width="25%" align="center">

#### 🤖 Automatización
Generación dinámica de registros DNS mediante scripts, eliminando configuración manual

</td>
<td width="25%" align="center">

#### 🎛️ Orquestación Híbrida
Gestión CLI para red crítica + GUI (Portainer) para servicios de aplicación

</td>
<td width="25%" align="center">

#### 👁️ Observabilidad
Monitorización en tiempo real con Prometheus y Grafana

</td>
<td width="25%" align="center">

#### 💾 Persistencia
Volúmenes desacoplados garantizando integridad de datos

</td>
</tr>
</table>

---

## 🏗️ Arquitectura de la Solución

La infraestructura se ha diseñado en **dos capas lógicas diferenciadas** para facilitar el mantenimiento, la seguridad y la escalabilidad.

### 🔷 2.1. Capa Core (Red y DNS)

> ⚙️ **Capa base del sistema** - Desplegada mediante terminal. Crítica para el funcionamiento de la red.

<table>
<tr>
<td width="33%">

#### 🌐 CoreDNS
Servidor DNS autoritativo configurado para las zonas `.2daw` y `.juanma.local`

</td>
<td width="33%">

#### 🔄 DNS-Init
Contenedor efímero (Alpine Linux) que procesa `students.csv` con `awk` y `envsubst`

</td>
<td width="33%">

#### 🔗 Red Troncal
Red bridge `red_servidor` para comunicación entre servicios base y aplicaciones

</td>
</tr>
</table>

---

### 🔶 2.2. Capa de Infraestructura (Gestión y Monitorización)

> 🚀 **Stack desplegado desde Portainer** - Servicios de alto nivel sobre la red base

| Servicio | Función | Protocolo |
|----------|---------|-----------|
| **Nginx Proxy Manager** | Proxy inverso para tráfico HTTP/HTTPS | TCP 80/443 |
| **Prometheus** | Recolección de métricas del sistema | HTTP 9090 |
| **Grafana** | Visualización de dashboards | HTTP 3000 |

---

### 📊 Visión General de la Arquitectura

<div align="center">

![Arquitectura del Sistema](img/stacks.png)

*Diagrama de componentes y flujo de comunicación entre servicios*

</div>

---

## 🔧 Detalles de Implementación Técnica

### 3.1. 🤖 Automatización del DNS

> 💡 **Reto superado:** Evitar la edición manual de archivos de zona cada vez que se añade un alumno.

#### 📋 Pipeline Automatizado

```mermaid
graph LR
    A[students.csv] -->|Lectura| B[dns-init Container]
    B -->|awk Processing| C[students.hosts]
    C -->|Import| D[CoreDNS]
    E[.tpl Templates] -->|envsubst| F[Zone Files]
    F --> D
```

---

### 3.2. Estrategia de Red

Se ha configurado la red `red_servidor` como **externa** (`external: true`) en el stack de infraestructura.

* **Justificación:** Esto permite reiniciar, actualizar o borrar el stack de monitoreo y proxy (Nginx/Grafana) sin detener el servicio de resolución de nombres (CoreDNS) ni destruir la red, garantizando una mayor disponibilidad del servicio.

---

## 📊 Monitorización y Operativa

Para asegurar la salud del sistema, se ha desplegado un sistema de observabilidad completo. **Prometheus** recolecta las métricas del entorno Docker y **Grafana** las presenta en un cuadro de mando visual. Esto permite detectar picos de carga de CPU o memoria RAM en los contenedores.

> **DASHBOARD DE MONITORIZACIÓN**


![DASHBOARD DE MONITORIZACIÓN](img/image-6.png)

Además, la gestión diaria de los contenedores (reinicios, revisión de logs, acceso a consola) se realiza a través de la interfaz web de **Portainer**, simplificando la administración respecto al uso exclusivo de la línea de comandos.

---

## 📦 Estructura de Archivos y Despliegue

La estructura de archivos del entregable se ha organizado para separar claramente la configuración estática de los datos dinámicos:

* `dns_aula/`: Contiene la lógica de red base.
    * `docker-compose.yml`: Define los servicios y el script de generación `awk`.
    * `coredns/`:
        * `students.csv`: **Archivo maestro** donde se definen los usuarios.
        * `Corefile`: Configuración de zonas y rutas.
        * `templates/`: Plantillas base para los dominios `.2daw` y `.local`.
* `infraestructura/`: Contiene la definición del stack de aplicaciones (Proxy y Monitorización).

Esta estructura modular permite que el administrador solo tenga que editar el archivo `students.csv` y reiniciar el servicio para dar de alta a nuevos usuarios.

---

## 🎯 Conclusión

La infraestructura implementada cumple con todos los requisitos funcionales exigidos y añade una capa de automatización profesional. La solución destaca por ser:

1.  **Dinámica:** Elimina la necesidad de editar zonas DNS manualmente.
2.  **Modular:** Separa la red crítica de los servicios de aplicación.
3.  **Reproducible:** Gracias al uso de Docker Compose y variables de entorno, el despliegue es idéntico en desarrollo y producción.