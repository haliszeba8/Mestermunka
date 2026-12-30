
import json
import requests

print("================================")
print("     NAILART STUDIO - 2027")
print("     Network Automation")
print("================================")

base_url = "http://192.168.99.10/api/v1"

credentials = {
    "username": "admin",
    "password": "password"
}

headers = {
    "Content-Type": "application/json"
}

response = requests.post(
    base_url + "/ticket",
    data=json.dumps(credentials),
    headers=headers,
    timeout=30
)

if response.status_code in (200, 201):
    ticket = response.json()["response"]["serviceTicket"]

    print("Authentication: SUCCESS")

    headers["X-Auth-Token"] = ticket

    devices_response = requests.get(
        base_url + "/network-device",
        headers=headers,
        timeout=30
    )

    print("HTTP status:", devices_response.status_code)

    if devices_response.status_code == 200:
        devices = devices_response.json()["response"]

        print("================================")
        print("NETWORK DEVICE INVENTORY")
        print("================================")
        print("Total devices:", len(devices))

        for device in devices:
            print("--------------------------------")
            print("Hostname:", device.get("hostname", "-"))
            print("IP address:", device.get("managementIpAddress", "-"))
            print("Type:", device.get("type", "-"))
            print("Status:", device.get("collectionStatus", "-"))

        print("================================")
        print("Inventory completed successfully!")
    else:
        print("Device query failed!")
        print(devices_response.text)

else:
    print("Authentication failed!")
    print(response.text)

if response.status_code in (200, 201):
    print("================================")
    print("NETWORK WIDE SETTINGS")
    print("================================")

    settings_response = requests.get(
        base_url + "/wan/network-wide-setting",
        headers=headers,
        timeout=30
    )

    print("HTTP status:", settings_response.status_code)
    print(settings_response.text)

if response.status_code in (200, 201):
    if settings_response.status_code == 200:
        print("================================")
        print("AUTOMATED DNS CONFIGURATION")
        print("================================")

        settings = settings_response.json()["response"]

        settings["dns"] = {
            "name": "nailart.test",
            "ipAddress": "192.168.30.10"
        }

        update_response = requests.put(
            base_url + "/wan/network-wide-setting",
            data=json.dumps(settings),
            headers=headers,
            timeout=30
        )

        print("HTTP status:", update_response.status_code)

        if update_response.status_code == 200:
            print("DNS configuration: SUCCESS")
            print("DNS server: 192.168.30.10")
            print("Domain: nailart.test")
        else:
            print("Configuration: FAILED")

        print(update_response.text)
