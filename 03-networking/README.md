# 03 - Networking Basics

## What I did

I learned how machines find each other and talk, using tools on Ubuntu in WSL2:

1. Found my IP addresses and my gateway (`ip -br addr`, `ip route`)
2. Tested if machines are reachable (`ping`)
3. Turned names into addresses with DNS (`nslookup`, `dig`)
4. Looked at ports and what listens on them (`ss`, `nc`)
5. Talked to a web server with HTTP (`curl`)
6. Learned what a firewall does

## Why it matters

When an app is "down", the cause is often networking: a wrong address, broken DNS, a closed port, or a firewall. A DevOps engineer finds out which one, step by step.

## Key commands

| Command | What it does |
|---------|--------------|
| `ip -br addr` | Show my IP addresses |
| `ip route` | Show where my traffic goes (the default gateway) |
| `ip route get ADDRESS` | Show which way a message to ADDRESS will go |
| `ping -c 4 ADDRESS` | Check if a machine answers |
| `nslookup NAME` | Ask DNS for the address of a name |
| `dig +short NAME` | Same, short answer |
| `cat /etc/resolv.conf` | Show which DNS server I use |
| `sudo ss -tulnp` | Show which programs listen on which ports |
| `nc -zv -w 3 HOST PORT` | Check if one port is open |
| `curl -I URL` | Show the reply headers from a web server |
| `curl -sv URL -o /dev/null` | Show the whole request and reply |

## What I learned

- An address finds the machine. A port finds the program on it.
- A private address works inside a network. A public address works on the internet. My router shares one public address for many devices.
- The default route sends everything that is not local to the gateway.
- If `ping 8.8.8.8` works but `ping google.com` fails, DNS is the problem.
- A failed ping does not always mean the server is down. Ping can be blocked.
- `nc` says `succeeded` (open), `refused` (nothing listens there), or `timed out` (a firewall probably dropped it).
- HTTP status codes: 200 worked, 301 moved, 404 not found, 502 the app behind Nginx is not answering.
- 4xx means the visitor's side has the problem. 5xx means the server's side.
- A service listening on `127.0.0.1` is only reachable from inside the machine. On `0.0.0.0` it is reachable from outside.
- A firewall allows only the ports I need. On AWS this is the security group
