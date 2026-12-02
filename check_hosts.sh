#!/bin/bash

# check_ip <nume> <ip> <server_dns>
check_ip() {
    local name="$1"
    local ip="$2"
    local dns="$3"
    local real

    real=$(nslookup "$name" "$dns" < /dev/null 2>/dev/null | awk '/^Name:/{f=1} f && /^Address/{print $2}')

    if echo "$real" | grep -qx "$ip"; then
        return 0
    else
        echo "Bogus IP for $name in /etc/hosts!"
        return 1
    fi
}

cat /etc/hosts | while read ip name rest; do
    [[ -z "$ip" || "$ip" == \#* || -z "$name" ]] && continue
    check_ip "$name" "$ip" 8.8.8.8
done
