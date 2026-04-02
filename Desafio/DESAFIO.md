# Desafio

## Instruções

- Monitorar CPU, memória e disco
- Gerar logs
- Criar alertas

## O que fiz:
Criei um script guardando comandos em cada respectiva variável, guardo os
resultados em um arquivo de log e gero alerta caso a CPU estiver alta, a
memória estiver alta e o disco estiver cheio.

Esse script acredito que rode em qualquer distro linux, pois tentei fazer
com que ele fosse universal.

## Explicando cada comando:

### Comando da CPU
```
CPU=$(LC_ALL=C awk '/^cpu / {usage=($2+$4)*100/($2+$4+$5)} END {print usage}' /proc/stat)
```

Primeiro eu fiz com que esse comando utilizasse um idioma padrão, usando
formato numérico com ponto (.), pois existem máquinas que usam diferentes
padrões, assim causa erro no script. O "/proc/stat" é um arquivo do próprio
linux que mostra informações sobre a cpu. O awk é usado para: separar
colunas, calcular valores, manipular texto, primeiro, ele vai procurar uma
linha que começa com "cpu", segundo ele vai calcular a cpu em uso com
($2 + $4), que seria a coluna dois e quatro, e depois calcular o total,
CPU = (uso / total * 100), após isso ele printa o valor.

Resumindo o sentido do código: pega o tempo que a CPU estava ocupada
(user+system) e divide pelo total de tempo "importante" (user+system+idle).
Por fim multiplica por 100 pra ficar em porcentagem

### Comando de memória
```
MEM=$(free | awk '/Mem/ {print ($3/$2) * 100.0}' | sed 's/,/./g')
```

Esse é o comando que mostra informações sobre a memória, free é um comando
que mostra a memória do sistema. O awk nesse caso procura a linha "Mem:",
o "$3 / $2" significa memória usada = (usada / total) * 100, e por fim o 
sed para trocar por a vírgula por ponto em todas as ocorrências.


### Comando do disco
```
DISCO=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')
```

Esse foi o comando mais simples, começando com o df para mostrar o uso do
disco, o awk para pegar a linha 2, pois a linha 1 é o cabeçalho. O print 
$5 pega a memória usada, o sed remove o "%"

## Como executar:
```
chmod +x Desafio.sh
./Exercicio.sh
```

### Autor
Mário Alex
