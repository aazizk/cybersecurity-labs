# Chapter 3: Reconnaissance and Enumeration

Book sections: **Try it yourself: passive and active recon** and **Try it yourself: enumerating a web server**

Scan only your own containers. Install the tools first, for example: `sudo apt install nmap gobuster whois dnsutils`.

## `recon-lab/`: passive recon, then scanning a target you built

```bash
cd ch03-reconnaissance-and-enumeration/recon-lab
./lab.sh passive    # whois, dig and a CDN check against public example domains
./lab.sh start      # private Docker network, a real nginx, and a "mystery" listener
./lab.sh scan       # nmap -sV on both: nginx is named, the mystery service is not
./lab.sh confirm    # read the banner by hand, then scan a closed port
./lab.sh cleanup    # removes the containers, then the network
```

Passive recon only asks third parties for data they already hold. Use it on public domains you are allowed to look up, never as a shortcut to probe someone else's servers.

## `enum-lab/`: status codes, gobuster and the nmap script engine

Files: `default.conf` (blocks `/admin`) and `words.txt` (the wordlist).

```bash
cd ch03-reconnaissance-and-enumeration/enum-lab
./lab.sh start          # nginx on port 8081 with /admin blocked
./lab.sh status-codes   # 200 / 403 / 404, and the matching Content-Length
./lab.sh gobuster       # only /admin shows up, as 403
./lab.sh nmap           # -sC -sV; watch for the false-positive http-open-proxy
./lab.sh cleanup
```

If port 8081 is busy, use another one for every command, for example `PORT=8082 ./lab.sh start`.
