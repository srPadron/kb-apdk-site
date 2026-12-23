# Git: comandos habituales

## Ramas

```bash
# Crear una rama local que siga a una remota
git checkout -b nombre-rama --track origin/nombre-rama
git checkout --track -b develop origin/develop

# Crear una rama sin tracking
git checkout --no-track -b feature/mi-rama

# Borrar rama local y remota
git branch -d nombre-rama
git push origin --delete nombre-rama

# Eliminar referencias a ramas que ya no existen en el remoto
git fetch -p

# Listar ramas remotas ordenadas por fecha de último commit
git branch -r --sort=committerdate --format='%(committerdate:short) %(refname:short)'

# Ver URL y ramas del remoto
git remote show origin
```

## Fusiones

```bash
# Fusionar "malo" dentro de "bueno" conservando solo la versión de "bueno"
git checkout bueno
git merge -s ours malo
git checkout malo
git merge bueno

# Abortar un merge en curso
git merge --abort

# Deshacer el último merge (ya hecho)
git reset --merge HEAD~1
```

## Deshacer cambios

```bash
# Deshacer el último commit sin perder los cambios (quedan en el directorio de trabajo)
git reset HEAD~1 --soft

# Deshacer el último commit y descartar los cambios
git reset HEAD^ --hard

# Forzar el envío tras reescribir historia (usar con cuidado)
git push origin -f

# Volver a HEAD, al commit anterior o a dos commits atrás
git reset --hard HEAD
git reset --hard HEAD^
git reset --hard HEAD~2
```

## Consultar el historial

```bash
git log
git shortlog
git log --graph --oneline --decorate
```

Referencia: https://www.atlassian.com/git/tutorials/git-log

## Flujo básico

```bash
git fetch --prune origin --verbose
git branch -r
git checkout --track -b feature/mi-rama origin/feature/mi-rama
```

## Worktrees

Trabajar en dos ramas a la vez sin cambiar de directorio:

```bash
git worktree add -b bugfix/mi-fix "../mi-repo-fix" origin/release/1.0.0
```
