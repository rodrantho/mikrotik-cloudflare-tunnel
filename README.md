# Cloudflare Tunnel en MikroTik (hAP ax S)

Este paquete contiene la imagen y las instrucciones necesarias para desplegar un túnel de Cloudflare en routers MikroTik con arquitectura ARM (específicamente probado en hAP ax S / RouterOS v7).

## Contenido
- `nst-cloudflared-custom.tar`: Imagen Docker optimizada (ARMv5 estática).
- `Dockerfile`: Receta de construcción por si se desea actualizar.
- `README.md`: Esta guía.

## Requisitos en el MikroTik
1. **Container Package**: Debe estar instalado y habilitado (`/system/device-mode/update container=yes`).
2. **Espacio en Disco**: Se recomiendan al menos 100MB libres.
3. **Red**: Una interfaz `veth` configurada y un `bridge` para el tráfico de contenedores.

## Pasos para el Despliegue

### 1. Subir la imagen
Subir el archivo `nst-cloudflared-custom.tar` a la raíz del MikroTik mediante FTP o Winbox Files.

### 2. Crear el Contenedor
Ejecutar el siguiente comando en la terminal del MikroTik (reemplazando `<TU_TOKEN>` con el token de Cloudflare):

```routeros
/container/add file=nst-cloudflared-custom.tar interface=veth1 root-dir=docker/cloudflared cmd="/bin/cloudflared tunnel --no-autoupdate run --token <TU_TOKEN>"
```

*Nota: La extracción puede tardar entre 2 y 5 minutos. Durante este tiempo, el router puede no responder comandos de `/container/print`.*

### 3. Iniciar el Túnel
Una vez finalizada la extracción (el archivo `.tar` desaparecerá de la lista de archivos), identificar el ID del contenedor y darle start:

```routeros
/container/print
/container/start [find where root-dir="docker/cloudflared"]
```

## Troubleshooting
- **Illegal Instruction**: Este error ocurre si el binario no es ARMv5. La imagen incluida ya está corregida para esto.
- **No space to extract**: Si ocurre, borrar la carpeta `docker/` y los archivos `.tar` viejos antes de reintentar.
- **Connection Timeout**: Es normal durante la extracción inicial. Esperar 5 minutos.
