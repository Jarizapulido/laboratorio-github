#!/bin/bash
echo "Creando /tmp/laboratorio"
mkdir /tmp/laboratorio
cd /tmp/laboratorio
echo "Creando repositorio local"
mkdir mi_repo
cd mi_repo
echo "hola mundo" > README.md
git init > /dev/null
git add . > /dev/null
git commit -m "commit inicial" > /dev/null
echo "Creando repositorio remoto"
gh repo create --private --push --source /tmp/laboratorio/mi_repo &> /dev/null
cd /tmp/laboratorio
rm -fr *
echo "Creando entorno de clase"
gh repo clone mi_repo clase &> /dev/null
echo "Creando entorno de casa"
gh repo clone mi_repo casa &> /dev/null

echo "Listo! Ejecuta cd /tmp/laboratorio/ para ir al laboratorio"
