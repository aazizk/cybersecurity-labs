# Chapter 1: Networking and the Web Protocol

Book section: **Try it yourself: inspect HTTP and watch TLS protect a password**

Everything here stays on `localhost`. Run it only on your own machine.

| Folder | What it shows | Needs |
|---|---|---|
| `http-status-codes/` | A real HTTP exchange: `200`, `404` and `403` from an nginx container | Docker, curl |
| `tls-capture/` | The same login captured over plain HTTP (password visible) and over TLS (password absent) | Python 3, tcpdump, openssl, sudo |

## Part 1: `http-status-codes/`

```bash
cd ch01-networking-and-web/http-status-codes
./lab.sh start      # starts nginx on port 8100 and creates an empty folder
./lab.sh requests   # requests /, /missing and /empty/ and shows the headers
./lab.sh cleanup    # removes the container
```

If port 8100 is busy: `PORT=8200 ./lab.sh start`, and use the same `PORT` for the other commands.

The book asks you to run `curl -v` yourself and read the output. Do that too: the script hides the page body to keep the output short.

## Part 2: `tls-capture/`

The book uses three terminal windows. This folder also has a one-window version:

```bash
cd ch01-networking-and-web/tls-capture
./capture-demo.sh plain     # password IS readable in the capture
./capture-demo.sh tls       # password is NOT in the capture
./capture-demo.sh cleanup   # deletes the capture files and the throwaway certificate and key
```

It asks for your `sudo` password because `tcpdump` needs it. The capture files and key are written to a `work/` folder that Git ignores. The fake password is `S3cret`; never reuse the certificate or key anywhere.
