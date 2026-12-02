#!/bin/bash
cat /etc/hosts | while read ip name rest; do
    [[ -z "$ip" || "$ip" == \#* || -z "$name" ]] && continue

    real=$(nslookup "$name" < /dev/null 2>/dev/null | awk '/^Name:/{f=1} f && /^Address/{print $2}')

    if ! echo "$real" | grep -qx "$ip"; then
        echo "Bogus IP for $name in /etc/hosts!"
    fi
done
