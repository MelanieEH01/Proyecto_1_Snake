
# Manual de Usuario — Juego Snake en RISC-V

## Descargar y ejecutar el Ripes

### 1. Descargar Ripes

1. Accede al repositorio oficial de Ripes: [Ripes Releases](https://github.com/mortbopet/Ripes/releases)
2. Descarga la versión correspondiente a tu sistema operativo en la sección **"Assets"**


![Página de releases de Ripes](figs/1.png)

### 2. Ejecutar Ripes

1. Descomprime el archivo `.zip` descargado
3. Ejecuta el archivo `Ripes.exe`


![Interfaz inicial de Ripes](figs/2.png)

### 3. Cargar el Código del Juego


2. Copiar el código fuente del juego: [snake.s](link/al/codigo/snake.s)

![Editor con código cargado](figs/3.png)

### 4. Configurar el Procesador

4. Configura la frecuencia máxima del procesador (recomendado: 1000 Hz)

![Configuración del procesador](figs/4.png)

### 5. Configurar Periféricos

   - **D-Pad 0** 
   - **LED Matrix 0** 

![Periféricos configurados](figs/5.png)

---

## Instrucciones de Juego

### Controles

Usa el **D-Pad 0** para controlar la dirección de la serpiente:

| Botón | Acción |
|-------|--------|
| ↑ UP  | Mover hacia arriba |
| ↓ DOWN | Mover hacia abajo |
| ← LEFT | Mover hacia la izquierda |
| → RIGHT | Mover hacia la derecha |


## Información Adicional

- Documentación oficial de Ripes: [https://ripes.me](https://ripes.me)
- Repositorio del proyecto: [GitHub - Ripes](https://github.com/mortbopet/Ripes)


## Parte 2: Compilación mediante scripting 

El trabajo correspondiente a la Parte 2 de la asignación fue desarrollado íntegramente dentro del servidor provisto para el curso, utilizando el toolchain de RISC-V instalado en el entorno. 

Para efectos de revisión, todos los archivos, scripts y programas solicitados se encuentran organizados en la ruta **/mnt/vol_NFS_rh003/Est_Digitales_2S_2025/mespinoza**. Desde este directorio se realizaron las compilaciones tanto del programa en C++ como del código en ensamblador RISC-V.
