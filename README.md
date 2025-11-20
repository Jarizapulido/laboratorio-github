# Laboratorio de conflictos en Git

Es normal tener errores y conflictos al trabajar con Git, especialmente si trabajais en equipo o desde diferentes equipos y usando el mismo repositorio remoto.

Por eso es importante coger práctica con estos conflictos para saber cómo resolverlos cuando ocurran.

## Preparación del laboratorio

El laboratorio va a consistir en crear un repositorio remoto en GitHub y clonarlo en dos carpetas diferentes en nuestro sistema local, simulando dos entornos de trabajo diferentes (casa y clase).

Lo ideal es tener ambas carpetas en dos terminales separadas para entender mejor la relación entre ambos entornos y poder comprobar los cambios en tiempo real de los repositorios locales con respecto al remoto.

Sigue estos pasos para preparar el laboratorio, en mi caso, empecé por crear una carpeta temporal para el laboratorio en `tmp` llamada `labgit`, es de donde parto en el siguiente ejemplo:

### Creo el repo y lo subo a GitHub
```bash
/tmp/labgit ❯ mkdir mi_repo

/tmp/labgit ❯ cd mi_repo/

…/labgit/mi_repo ❯ echo "hola mundo" > README.md

…/labgit/mi_repo ❯ git init
Initialized empty Git repository in /tmp/labgit/mi_repo/.git/

mi_repo master ? ❯ git add .

mi_repo master ❯ git commit -m "build"
[master (root-commit) a8e5517] build
 1 file changed, 1 insertion(+)
 create mode 100644 README.md

mi_repo master ❯ gh repo create
? What would you like to do? Push an existing local repository to github.com
? Path to local repository .
? Repository name mi_repo
? Repository owner datadiego
? Description
? Visibility Private
✓ Created repository datadiego/mi_repo on github.com
  https://github.com/datadiego/mi_repo
? Add a remote? Yes
? What should the new remote be called? origin
✓ Added remote https://github.com/datadiego/mi_repo.git
? Would you like to push commits from the current branch to "origin"? Yes
Enumerating objects: 3, done.
Counting objects: 100% (3/3), done.
Writing objects: 100% (3/3), 221 bytes | 221.00 KiB/s, done.
Total 3 (delta 0), reused 0 (delta 0), pack-reused 0 (from 0)
To https://github.com/datadiego/mi_repo.git
 * [new branch]      HEAD -> master
branch 'master' set up to track 'origin/master'.
✓ Pushed commits to https://github.com/datadiego/mi_repo.git
```

### Clono el repo en dos carpetas diferentes

Vamos a borrar el repositorio que acabamos de subir y a clonarlo dos veces en dos carpetas diferentes llamadas `clase` y `casa` para simular dos entornos de trabajo diferentes:

```bash
mi_repo master ❯ cd ..

/tmp/labgit ❯ rm -fr mi_repo/

/tmp/labgit ❯ gh repo clone mi_repo clase
Cloning into 'clase'...
remote: Enumerating objects: 3, done.
remote: Counting objects: 100% (3/3), done.
remote: Total 3 (delta 0), reused 3 (delta 0), pack-reused 0 (from 0)
Receiving objects: 100% (3/3), done.

/tmp/labgit ❯ gh repo clone mi_repo casa
Cloning into 'casa'...
remote: Enumerating objects: 3, done.
remote: Counting objects: 100% (3/3), done.
remote: Total 3 (delta 0), reused 3 (delta 0), pack-reused 0 (from 0)
Receiving objects: 100% (3/3), done.

/tmp/labgit ❯ ls
Permissions Size User      Date Modified Name
drwxr-xr-x     - datadiego 11 Nov 13:36   casa
drwxr-xr-x     - datadiego 11 Nov 13:36   clase
```

Ya tenemos el laboratorio preparado.

Abre dos terminales, una en la carpeta `casa` y otra en la carpeta `clase`.

Veamos varias situaciones que habeis enfrentado al trabajar con Git en el pasado.

## Caso 1: Conflicto al modificar un archivo en ambos entornos

En ocasiones habeis hecho cambios en un archivo, por ejemplo, desde clase y habeis hecho un `push` al remoto.

Luego, habeis hecho cambios en el mismo archivo desde casa sin haber hecho un `git pull` antes, y al intentar hacer un `git push`, habeis recibido un error:

```bash
/tmp/labgit ❯ cd clase/

clase master ❯ echo "provocar un cambio en el readme" >> README.md

clase master  ❯ git add .

clase master ❯ git commit -m "un cambio"
[master 3cb90e1] un cambio
 1 file changed, 1 insertion(+)

clase master ❯ git push
Enumerating objects: 5, done.
Counting objects: 100% (5/5), done.
Writing objects: 100% (3/3), 284 bytes | 284.00 KiB/s, done.
Total 3 (delta 0), reused 0 (delta 0), pack-reused 0 (from 0)
To https://github.com/datadiego/mi_repo.git
   a8e5517..3cb90e1  master -> master

clase master ❯ cd ..

/tmp/labgit ❯ cd casa/

casa master ❯ echo "no he hecho git pull desde casa antes de este cambio y provocaré un error" >> README.md

casa master  ❯ git add .

casa master ❯ git commit -m "cambio desde casa"
[master 7443f86] cambio desde casa
 1 file changed, 1 insertion(+)

casa master ❯ git push
To https://github.com/datadiego/mi_repo.git
 ! [rejected]        master -> master (fetch first)
error: failed to push some refs to 'https://github.com/datadiego/mi_repo.git'
hint: Updates were rejected because the remote contains work that you do not
hint: have locally. This is usually caused by another repository pushing to
hint: the same ref. If you want to integrate the remote changes, use
hint: 'git pull' before pushing again.
hint: See the 'Note about fast-forwards' in 'git push --help' for details.
```

Este es uno de los errores mas comunes al trabajar con Git en entornos colaborativos. 

Indica que el repositorio remoto tiene cambios que no están presentes en el repositorio local actual. 

Para resolver este conflicto, es necesario hacer un `git pull` para integrar los cambios remotos antes de intentar hacer un `git push` nuevamente.

```bash
casa master ✗ git pull
remote: Enumerating objects: 5, done.
remote: Counting objects: 100% (5/5), done.
remote: Total 3 (delta 0), reused 3 (delta 0), pack-reused 0 (from 0)
Unpacking objects: 100% (3/3), 264 bytes | 264.00 KiB/s, done.
From https://github.com/datadiego/mi_repo
   a8e5517..3cb90e1  master     -> origin/master
Auto-merging README.md
CONFLICT (content): Merge conflict in README.md
error: could not apply 7443f86... cambio desde casa
hint: Resolve all conflicts manually, mark them as resolved with
hint: "git add/rm <conflicted_files>", then run "git rebase --continue".
hint: You can instead skip this commit: run "git rebase --skip".
hint: To abort and get back to the state before "git rebase", run "git rebase --abort".
hint: Disable this message with "git config set advice.mergeConflict false"
Could not apply 7443f86... # cambio desde casa
```

El problema aqui es que hay un conflicto, ambos cambios modifican **la misma linea** del archivo `README.md`. 

Para resolver el conflicto, debemos editar el archivo y decidir qué cambios conservar para poder hacer `push`.

Por suerte, este problema solo tiene tres soluciones posibles:

¿Queremos quedarnos con lo que hemos hecho en clase, en casa o una combinación de ambos?

Tenemos varias opciones:

- Quedarnos con el cambio hecho en clase:

```bash
git checkout --theirs README.md
git add README.md
git rebase --continue
```

- Quedarnos con el cambio hecho en casa:

```bash
git checkout --ours README.md
git add README.md
git rebase --continue
```

- Hacer una combinación manual de ambos cambios editando el archivo `README.md`, luego:

```bash
git add README.md
git rebase --continue
```

> Visual Studio Code tiene una herramienta gráfica para resolver conflictos de Git que puede facilitar este proceso.
> Para usarla, abre el repositorio en VS Code con el comando `code .`, luego, desde la vista de control de versiones, podrás ver los archivos en conflicto y usar las opciones que te ofrece VS Code para resolverlos.

### Ejemplo si queremos quedarnos con los cambios de casa:

```bash
/tmp/labgit ❯ cd casa

casa master ❯ echo "cambio desde casa" >> README.md

casa master  ❯ git add .

casa master ❯ git commit -m "cambio desde casa"
[master 1de04fe] cambio desde casa
 1 file changed, 1 insertion(+)

casa master ❯ git push
To https://github.com/datadiego/mi_repo.git
 ! [rejected]        master -> master (fetch first)
error: failed to push some refs to 'https://github.com/datadiego/mi_repo.git'
hint: Updates were rejected because the remote contains work that you do not
hint: have locally. This is usually caused by another repository pushing to
hint: the same ref. If you want to integrate the remote changes, use
hint: 'git pull' before pushing again.
hint: See the 'Note about fast-forwards' in 'git push --help' for details.

casa master ✗ code .

casa master ❯ git pull
remote: Enumerating objects: 5, done.
remote: Counting objects: 100% (5/5), done.
remote: Total 3 (delta 0), reused 3 (delta 0), pack-reused 0 (from 0)
Unpacking objects: 100% (3/3), 260 bytes | 260.00 KiB/s, done.
From https://github.com/datadiego/mi_repo
   d9de7db..0fd3785  master     -> origin/master
Auto-merging README.md
CONFLICT (content): Merge conflict in README.md
error: could not apply 1de04fe... cambio desde casa
hint: Resolve all conflicts manually, mark them as resolved with
hint: "git add/rm <conflicted_files>", then run "git rebase --continue".
hint: You can instead skip this commit: run "git rebase --skip".
hint: To abort and get back to the state before "git rebase", run "git rebase --abort".
hint: Disable this message with "git config set advice.mergeConflict false"
Could not apply 1de04fe... # cambio desde casa

casa HEAD  ✗ code .

casa HEAD  ❯ git checkout --ours README.md
Updated 1 path from the index

casa HEAD  ❯ git add README.md

casa HEAD ❯ git commit -m "cambio desde casa"
interactive rebase in progress; onto 0fd3785
Last command done (1 command done):
   pick 1de04fe # cambio desde casa
No commands remaining.
You are currently rebasing branch 'master' on '0fd3785'.
  (all conflicts fixed: run "git rebase --continue")

nothing to commit, working tree clean

casa HEAD ✗ git rebase --continue
Successfully rebased and updated refs/heads/master.

casa master ❯ git push
Everything up-to-date

casa master ❯ git status
On branch master
Your branch is up to date with 'origin/master'.

nothing to commit, working tree clean

casa master ❯
```

## Caso 2: Conflicto sin modificar la misma linea

En ocasiones no hemos modificado la misma linea, simplemente hemos creado otros archivos en casa que no tenemos ahora en clase o viceversa.

Este error es más sencillo de resolver.

Primero creamos un archivo nuevo en casa y lo subimos al remoto:

```bash
casa master ❯ echo "otro archivo" > test

casa master ? ❯ git add .

casa master ❯ git commit -m "nuevo archivo"
[master b1f9c68] nuevo archivo
 1 file changed, 1 insertion(+)
 create mode 100644 test

casa master ❯ git push
Enumerating objects: 4, done.
Counting objects: 100% (4/4), done.
Delta compression using up to 14 threads
Compressing objects: 100% (2/2), done.
Writing objects: 100% (3/3), 285 bytes | 285.00 KiB/s, done.
Total 3 (delta 0), reused 1 (delta 0), pack-reused 0 (from 0)
To https://github.com/datadiego/mi_repo.git
   cfa3612..b1f9c68  master -> master

casa master ❯ ls
Permissions Size User      Date Modified Name
.rw-r--r--    70 datadiego 11 Nov 13:55  󰂺 README.md
.rw-r--r--    11 datadiego 11 Nov 13:56  󰡯 test

casa master ❯
```

Ahora en clase, cambiamos el README.md e intentamos hacer push sin haber hecho un pull antes:

```bash
clase master ❯ echo "ahora no toco el archivo nuevo del repo" >> README.md

clase master  ❯ ls
Permissions Size User      Date Modified Name
.rw-r--r--   110 datadiego 11 Nov 13:56  󰂺 README.md

clase master  ❯ git add .

clase master ❯ git commit -m "update de readme, sin tocar test porque no existe"[master 1a40326] update de readme, sin tocar test porque no existe
 1 file changed, 1 insertion(+)

clase master ❯ git push
To https://github.com/datadiego/mi_repo.git
 ! [rejected]        master -> master (fetch first)
error: failed to push some refs to 'https://github.com/datadiego/mi_repo.git'
hint: Updates were rejected because the remote contains work that you do not
hint: have locally. This is usually caused by another repository pushing to
hint: the same ref. If you want to integrate the remote changes, use
hint: 'git pull' before pushing again.
hint: See the 'Note about fast-forwards' in 'git push --help' for details.
```

Aunque no hemos modificado la misma linea, Git detecta que el repositorio remoto tiene cambios que no están en el local.

Para resolver este conflicto, hacemos un `git pull` para traer los cambios remotos, esto no debería generar conflictos ya que no hemos modificado la misma linea del archivo, este simplemente se descargará y añadirá el nuevo archivo `test` al repositorio local, luego podremos hacer `git push` sin problemas.
