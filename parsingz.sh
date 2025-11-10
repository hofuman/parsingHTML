#!/bin/bash

GREEN='\033[0;32m'; YELLOW='\033[1;33m'; RED='\033[0;31m'; RESET='\033[0m'

echo -e "${RED} PARSING ...${RESET}"

read -r -p "Digite a url do site que deseja consultar: " url

if [ -z "$url" ]; then
  echo "Digite uma URL válida..."
else  
  echo -e "${GREEN}[+] RESOLVENDO =>  $url ${RESET}"
  wget -q -O index.html "$url"    

  echo "[+] Extraindo informações"
  grep "href" index.html | cut -d "/" -f 3 | grep "\." | cut -d '"' -f 1 | grep -v "<l" > lista_dns.txt

  echo "[+] Extração completa do index.html"
  uniq -u lista_dns.txt > lista.txt  
  rm index.html    

  echo "[+] Limpando e Organizando..."
  echo "|============================>"

  total=$(wc -l < lista.txt)
  count=0
  > resolvidos.txt

  echo -e "${YELLOW}[+] Resolvendo hosts...${RESET}"

  while read -r d; do
    ((count++))
    host "$d" >> resolvidos.txt 2>/dev/null
    percent=$((count * 100 / total))
    echo -ne "\rProgresso: ${GREEN}${percent}%%${RESET} (${count}/${total})"
  done < lista.txt

  echo -e "\n${GREEN}[+] Resolução concluída!${RESET}\n"

  grep -E 'has address|has IPv6 address' resolvidos.txt | awk '{print $1, $NF}' > resolvidos_completo.txt 
  rm resolvidos.txt lista.txt lista_dns.txt

  echo -e "\e[32m[+] Resultados encontrados: \e[0m"
  cat resolvidos_completo.txt
fi
