#!/bin/bash

#	Obtengo el nombre del user.name
nombre="$(git config --global --get user.name || true)"
#	Obtengo el correo
correo="$(git config --global --get user.email || true)"

#	Esta funcion setea mis datos como usuario y ademas hace que las credenciales quede fijas una vez usados
configurando_usuario() {
	echo "Configurando usuario/correo.."
	git config --global user.name "PabloCarrai"
	git config --global user.email "pablohernanjuan@hotmail.com"
	git config --global credential.helper store
	echo "Listo"
}

#	Verifico si estas dos variables estan vacias(no estaria seteado los valores)
if [[ -z "$nombre" || -z "$correo" ]]; then
  echo "Configurando los datos que corresponden..."
  #	Seteo mis datos
  configurando_usuario  
else
  #	Muestro los datos en el caso de que no esten vacios. 
  echo "Configurado: $nombre <$correo>"
fi
