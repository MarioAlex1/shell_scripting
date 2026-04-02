#!/bin/bash

monitorar_disco(){
echo "O uso do disco: "
df -h
}

listar_usuarios(){
echo "Usuarios logados: "
who
}

atualizar_sistema(){
echo "atualizando o sistema: "
sudo apt update && sudo apt upgrade -y
}

verificar_site(){
	if ping -c 1 google.com &> /dev/null
	then
		echo "Site online"
	else
		echo "Site offline"
	fi
}

while true
do
	echo "1 - Monitorar disco"
	echo "2 - Usuarios logados"
	echo "3 - Atualizar sistema"
	echo "4 - Verificar site online"
	echo "0 - Sair"

	read opcao

	case $opcao in
		1) monitorar_disco ;;
		2) listar_usuarios ;;
		3) atualizar_sistema ;;
		4) verificar_site ;;
		0) exit ;;
		*) echo "Opcao invalida" ;;
	esac
done
