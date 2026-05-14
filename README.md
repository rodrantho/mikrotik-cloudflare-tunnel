# MikroTik Cloudflare Tunnel (ARM Optimized)

[English](#english) | [Español](#español)

---

<a name="english"></a>
## English

This repository provides a lightweight, statically compiled Cloudflare Tunnel (`cloudflared`) image specifically optimized for **MikroTik RouterOS v7** running on **ARM** hardware (tested on hAP ax S).

### Why this exists?
Standard Cloudflare images often fail on MikroTik due to:
1. **Architecture Incompatibility**: Official images use ARMv7 instructions that trigger "Illegal instruction" errors on some MikroTik CPUs. This version is compiled for **ARMv5 (soft-float)** for maximum compatibility.
2. **Disk Space**: MikroTik devices like the hAP ax S have very limited NAND flash (128MB). Official images are too large to extract. Our image is only **19MB** (based on BusyBox).
3. **Static Linking**: Compiled with `CGO_ENABLED=0` to ensure it runs without external library dependencies.

### Deployment Steps

#### 1. Upload the image
Upload `nst-cloudflared-custom.tar` to your MikroTik root directory via FTP or Winbox.

#### 2. Create the Container
Run the following command in the MikroTik terminal (replace `<YOUR_TOKEN>` with your Cloudflare Tunnel token):

```routeros
/container/add file=nst-cloudflared-custom.tar interface=veth1 root-dir=docker/cloudflared cmd="/bin/cloudflared tunnel --no-autoupdate run --token <YOUR_TOKEN>"
```
*Note: Extraction takes 2-5 minutes. The router might be slow during this process.*

#### 3. Start the Tunnel
Once extraction is finished (the .tar file disappears), start the container:

```routeros
/container/start [find where root-dir="docker/cloudflared"]
```

---

<a name="español"></a>
## Español

Este repositorio proporciona una imagen ligera y compilada estáticamente de Cloudflare Tunnel (`cloudflared`), optimizada específicamente para **MikroTik RouterOS v7** en hardware **ARM** (probado en hAP ax S).

### ¿Por qué existe esto?
Las imágenes oficiales de Cloudflare suelen fallar en MikroTik debido a:
1. **Incompatibilidad de Arquitectura**: Las imágenes oficiales usan instrucciones ARMv7 que disparan errores de "Illegal instruction". Esta versión está compilada para **ARMv5 (soft-float)** para máxima compatibilidad.
2. **Espacio en Disco**: Dispositivos como el hAP ax S tienen memoria NAND muy limitada (128MB). Esta imagen pesa solo **19MB** (basada en BusyBox).
3. **Enlazado Estático**: Compilado con `CGO_ENABLED=0` para asegurar que funcione sin dependencias de librerías externas.

### Pasos para el Despliegue

#### 1. Subir la imagen
Sube el archivo `nst-cloudflared-custom.tar` a la raíz del MikroTik vía FTP o Winbox.

#### 2. Crear el Contenedor
Ejecuta el siguiente comando en la terminal del MikroTik (reemplaza `<TU_TOKEN>` con tu token de Cloudflare):

```routeros
/container/add file=nst-cloudflared-custom.tar interface=veth1 root-dir=docker/cloudflared cmd="/bin/cloudflared tunnel --no-autoupdate run --token <TU_TOKEN>"
```

#### 3. Iniciar el Túnel
Una vez finalizada la extracción, inicia el contenedor:

```routeros
/container/start [find where root-dir="docker/cloudflared"]
```
