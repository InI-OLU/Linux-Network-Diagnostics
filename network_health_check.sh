#!/bin/bash
HOST_NAME="$(hostname)"
CURRENT_USER="$(whoami)"
DATE_TIME="$(date)"
IP_ADDRESS="$(hostname -I)"
DEFAULT_GATEWAY="$(ip route show default | awk '{print $3}')"
DNS_SERVER="$(cat /etc/resolv.conf | grep nameserver | awk '{print $2}')"
REPORT_FILE="network_report_$(date +%Y%m%d_%H%M%S).txt"
#internet connectivity test 
if ping -c 4 8.8.8.8 > /dev/null 2>&1
then
    INTERNET_STATUS="UP"
else
    INTERNET_STATUS="DOWN"
fi
# DNS Resolution Test
if nslookup google.com > /dev/null 2>&1
then
    DNS_STATUS="Working"
else
    DNS_STATUS="Failed"
fi
# Website Availability Tests
check_website() {
    WEBSITE=$1

    if curl -Is "https://$WEBSITE" > /dev/null 2>&1
    then
        echo "$WEBSITE : UP"
    else
        echo "$WEBSITE : DOWN"
    fi
}
{
echo "========================================="
echo "NETWORK HEALTH CHECK REPORT"
echo "========================================="
echo
echo "SERVER INFORMATION"
echo "Hostname: $HOST_NAME"
echo "Current User: $CURRENT_USER"
echo "Date/Time: $DATE_TIME"
echo
echo "NETWORK INFORMATION"
echo "IP Address: $IP_ADDRESS"
echo "Default Gateway: $DEFAULT_GATEWAY"
echo "DNS Server: $DNS_SERVER"
echo
echo "CONNECTIVITY TESTS"
echo "Internet Connectivity: $INTERNET_STATUS"
echo "DNS Resolution: $DNS_STATUS"
echo
echo "WEBSITE AVAILABILITY"
check_website google.com
check_website github.com
check_website amazon.com
echo
echo "Report Generated Successfully"
} | tee "$REPORT_FILE" 
