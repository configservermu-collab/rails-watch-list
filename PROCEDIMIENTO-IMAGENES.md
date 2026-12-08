# Procedimiento: portadas para las listas

## Base del ejercicio

Las instrucciones de `05-Rails-MC-with-images/02-Watch-List-Images/README.es.md` dicen continuar el código del desafío anterior en `rails-watch-list`. Por eso esta funcionalidad se incorpora a esta app existente; no se crea una segunda aplicación.

## Cambios realizados

1. Se comprobó que Rails ya carga Active Storage, que el servicio local está configurado y que `image_processing` está en el `Gemfile`.
2. Se generó la migración de Active Storage con `bin/rails active_storage:install`.
3. Se aplicó la migración con `bin/rails db:migrate`. No se ejecutó `rake`.
4. Se agregó un adjunto opcional `cover` al modelo `List` y se permitió el parámetro en `ListsController`.
5. Se agregó un selector de archivo de imagen al formulario de creación de listas.
6. La portada se muestra como thumbnail en el índice y en tamaño mayor en el detalle de la lista.
7. Se añadieron estilos para recortar las imágenes sin cambiar la estructura general de las tarjetas.

## Cómo probarlo manualmente

Desde la carpeta `rails-watch-list`:

```bash
bin/rails server
```

Abre `http://localhost:3000`, crea una lista, selecciona una imagen y guarda. La portada debe aparecer en el índice y al abrir el detalle de esa lista.

## Nota para el deploy

El servicio `local` guarda archivos en el disco de la app. Para un deploy en Heroku, configura un servicio persistente de almacenamiento (por ejemplo S3 o Cloudinary) antes de depender de las imágenes subidas en producción.