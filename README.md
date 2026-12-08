# Dauri Tech — Tienda tecnológica

Proyecto académico de sitio web multipágina desarrollado con HTML5 semántico, CSS3, JavaScript, XML, DTD y XSLT 1.0.

## Estructura

```text
tienda_tecnologica/
├── index.html
├── about.html
├── catalog.html
├── contact.html
├── datos.xml
├── catalogo.dtd
├── catalogo.xsl
├── build_catalog.py
├── assets/
│   ├── css/styles.css
│   └── js/
│       ├── main.js
│       ├── catalog.js
│       └── contact.js
└── docs/
    └── (agrega aquí las capturas y el PDF final)
```

## Ejecutar el proyecto en tu computadora

El catálogo ya viene precompilado dentro de `catalog.html`, así que se ve incluso con doble clic. Para ver también la transformación XSLT en vivo (con `fetch()`), ejecuta un servidor local:

### Opción A — Visual Studio Code
1. Abre la carpeta `tienda_tecnologica` en Visual Studio Code.
2. Instala la extensión **Live Server** si no la tienes.
3. Haz clic derecho sobre `index.html` y selecciona **Open with Live Server**.
4. Navega por Inicio, Nosotros, Catálogo y Contacto.

### Opción B — Python
Desde una terminal ubicada dentro de la carpeta:

```bash
python -m http.server 8000
```

Abre `http://localhost:8000`.

## Cómo funciona XML + XSLT

1. `datos.xml` contiene veintidós registros de productos.
2. `catalogo.dtd` define los elementos y atributos permitidos para la estructura del XML.
3. `catalogo.xsl` recorre cada producto y genera una tarjeta HTML.
4. `assets/js/catalog.js` solicita ambos archivos, crea un `XSLTProcessor` y coloca el resultado dentro de `catalog.html`.
5. El buscador filtra las tarjetas ya transformadas.

La transformación en vivo usa `XSLTProcessor` cuando el navegador lo soporta; si no, se muestra el catálogo precompilado con el mismo XSLT. GitHub Pages sirve los archivos por HTTPS y permite que el catálogo los solicite desde el mismo sitio.

## Regenerar el catálogo (si cambias datos.xml o catalogo.xsl)

`catalog.html` incluye las tarjetas ya generadas con XSLT, para que el catálogo se vea siempre (aunque el navegador retire XSLTProcessor). Para actualizarlas:

```bash
pip install lxml
python build_catalog.py
```

## Validar el XML contra el DTD

Con `xmllint` instalado, ejecuta desde la carpeta del proyecto:

```bash
xmllint --noout --valid datos.xml
```

Si no tienes `xmllint`, puedes validar el XML en un editor XML o con una herramienta de validación compatible con DTD. Recuerda mantener `catalogo.dtd` junto a `datos.xml`.

## Publicar en GitHub Pages

1. Crea una cuenta en GitHub si todavía no tienes una.
2. Crea un repositorio nuevo, por ejemplo `dauri-tech`.
3. Sube el contenido de esta carpeta al nivel principal del repositorio (donde queda `index.html`).
4. En GitHub abre **Settings → Pages**.
5. En **Build and deployment**, selecciona **Deploy from a branch**.
6. Selecciona la rama `main` y la carpeta `/ (root)`. Pulsa **Save**.
7. Espera a que GitHub Pages publique el sitio. El enlace suele tener esta forma: `https://TU-USUARIO.github.io/dauri-tech/`.
8. Prueba cada página y el catálogo desde el enlace publicado.

No escribas literalmente `TU-USUARIO`: reemplázalo por tu usuario real de GitHub.

## Comprobación antes de entregar

- [ ] Inicio, Nosotros, Catálogo y Contacto abren desde la navegación.
- [ ] El catálogo muestra los veintidós productos y el buscador filtra.
- [ ] El formulario muestra errores y valida los datos.
- [ ] La tabla de Inicio se puede desplazar horizontalmente en móvil.
- [ ] Revisa el sitio en móvil, tableta y escritorio.
- [ ] El enlace de GitHub Pages funciona en una ventana de incógnito.
- [ ] El video de 3 minutos está en Drive con acceso «Cualquier persona con el enlace».
- [ ] El PDF incluye capturas reales de localhost y GitHub Pages, más los enlaces finales.

## Entregables y límites de esta plantilla

El código del sitio está preparado. Para completar la entrega oficial todavía debes publicar el repositorio en tu propia cuenta, tomar capturas del sitio ejecutándose, grabar el video mostrando tu rostro y voz, y pegar los enlaces reales en el PDF. El formulario es una demostración de validación y no envía mensajes a un servidor.
