#!/bin/bash

verifica_ip() {
    local hostname="$1"
    local ip="$2"
    local dns="$3"

    rezultat=$(nslookup "$hostname" "$dns" 2>/dev/null |
        awk '/^Name:/{gasit=1; next} gasit && /^Address:/{print $2}')

    if echo "$rezultat" | grep -Fxq "$ip"; then
        return 0
    else
        return 1
    fi
}

DNS="8.8.8.8"

while read -r ip nume rest; do
    [[ -z "$ip" || "$ip" == \#* ]] && continue

    # Ignoram adresele IPv6 si localhost
    [[ "$ip" == *:* ]] && continue
    [[ "$nume" == "localhost" || "$nume" == "student-VM" ]] && continue

    for host in $nume $rest; do
        [[ "$host" == \#* ]] && break
        [[ -z "$host" ]] && continue

        if ! verifica_ip "$host" "$ip" "$DNS"; then
            echo "Bogus IP for $host in /etc/hosts!"
        fi
    done
done < /etc/hosts
echo "Script realizat de Andrei Caraman"
