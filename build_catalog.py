"""Aplica catalogo.xsl a datos.xml y guarda el resultado dentro de catalog.html.
Uso: python build_catalog.py   (ejecútalo cada vez que cambies datos.xml o catalogo.xsl)"""
import re
from lxml import etree

xml = etree.parse("datos.xml")
html = str(etree.XSLT(etree.parse("catalogo.xsl"))(xml))
total = len(xml.findall("producto"))

page = open("catalog.html", encoding="utf-8").read()
block = f"<!--CATALOGO-INICIO-->\n{html}\n<!--CATALOGO-FIN-->"
page = re.sub(r"<!--CATALOGO-INICIO-->.*?<!--CATALOGO-FIN-->", lambda m: block, page, flags=re.S)
open("catalog.html", "w", encoding="utf-8").write(page)
print(f"Catálogo generado con XSLT: {total} productos insertados en catalog.html")
