cat /etc/hosts | while read ip nume rest
do
    # sărim peste liniile goale și comentarii
    case "$ip" in
        ""|\#*) continue ;;
    esac

    # verificăm dacă IP-ul din fișier apare printre cele returnate de DNS
    if ! nslookup "$nume" | awk '/^Name:/ {gasit=1} gasit && /^Address:/ {print $2}' | grep -qx "$ip"
    then
        echo "Bogus IP for $nume in /etc/hosts!"
    fi
done
