#!/bin/bash

analyze_errors() {
    filename="$1"

    if [ -z "$filename" ]; then
        echo "Parameter <filename> empty. Please re-enter."
        return 1
    fi

    if [ ! -f "$filename" ]; then
    echo "Error: $filename not found"
    return 1
    fi

    total_errors=$(grep -i "error" $filename | wc -l)

    echo ""
    echo "Total errors: $total_errors"

    echo ""
    echo "Error breakdown: "
    grep -i "error" "$filename" | awk '{ print $4, $5, $6 }' | sort | uniq -c | sort -rn
    
    echo ""
    echo "Most common error: "
    grep -i "error" "$filename" | awk ' { print $4, $5, $6 }' | sort | uniq -c | sort -rn | head -n 1

}
activity_timeline() {
    filename="$1"
    if [ -z "$filename" ]; then
        echo "Parmater <filename> empty. Please re-enter."
        return 1
    fi
    if [ ! -f "$filename" ]; then
        echo "File does not exist. Try re-typing."
        return 1
    fi
    echo ""
    echo " === Activity Timeline === "
    awk '{ print substr($2, 1, 2) }' "$filename" | sort | uniq -c | awk '{ printf "%s:00 - %d events\n", $2, $1 }'

}
user_activity() {
    filename="$1"
     if [ -z "$filename" ]; then
        echo "Parmater <filename> empty. Please re-enter."
        return 1
    fi
    if [ ! -f "$filename" ]; then
        echo "File does not exist. Try re-typing."
        return 1
    fi
    echo ""
    echo "=== User Activity ==="

    local logins=$(grep -c "User login:" "$filename")
    echo "Total logins: "$logins""

    local logouts=$(grep -c "User logout": "$filename")
    echo "Total logouts: "$logouts""

    echo ""
    echo "Active users: "
    grep -i "User login:" "$filename" | awk '{ print $NF }' | sort | uniq

}

main() {
    local filename="$1"

    if [ -z "$filename" ]; then
        echo "Parmater <filename> empty. Please re-enter."
        exit 1
    fi
    if [ ! -f "$filename" ]; then
        echo "File does not exist. Try re-typing."
        exit 1
    fi

    analyze_errors "$filename"
    activity_timeline "$filename"
    user_activity "$filename"
    
    echo ""
    echo "Log analyzer completed."
}

if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    main "$@"
fi
