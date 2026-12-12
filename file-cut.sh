#!/bin/bash
## Uso: ./file-cut.sh DENOMINADOR   (alumno10 -> 10, es decir, la décima parte)
DENOM=${1:-10}

#4 procesos en paralelo
for i in Sample1.fastq Sample2.fastq Sample3.fastq Sample4.fastq; do
   (
    total=$(wc -l < "$i")
    n=$(( total/DENOM/ 4*4))
    head -n "$n" "$i" > "$i.cut"
   ) &
done
wait
#Con & lanzamos el proceso en paralelo

#Los cortados toman el nombre de los originales

for i in Sample1.fastq Sample2.fastq Sample3.fastq Sample4.fastq; do 
      if [ -s "$i.cut" ]; then 
           mv "$i.cut" "$i" 
      else 
           echo "ERROR: $i.cut está vacío, no se sustituye $i"
    fi
done

