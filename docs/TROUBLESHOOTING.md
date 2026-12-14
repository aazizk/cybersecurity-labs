# Troubleshooting

Find the symptom, try the fix, and if it still fails open an issue with the exact command and output.

## "Permission denied" when running a script

The scripts need the executable bit. If you downloaded a ZIP, or your system dropped it, run this once from the repository root:

```bash
chmod +x setup.sh check-prereqs.sh
find . -name '*.sh' -exec chmod +x {} +
```

You can also run any script as `bash ./lab.sh start`.

## `$'\r': command not found`, or "syntax error" on a line that looks correct

The script has Windows line endings (CRLF). Check with `file check-prereqs.sh`. Fix all scripts:

```bash
find . -name '*.sh' -exec sed -i 's/\r$//' {} +
```

The repository's `.gitattributes` file keeps Linux line endings on new clones. Files copied through Windows by hand can still pick up CRLF.

## `dirname: invalid option -- 'b'` or "Run this script, do not source it"

You ran the script with `. ./script.sh` or `source script.sh`. Run it directly instead: `./script.sh`.

## Python: "ensurepip is not available" or "No module named venv"

```bash
sudo apt update && sudo apt install -y python3-venv
rm -rf venv
./setup.sh
```

## `./setup.sh` seems to hang

Creating the virtual environment prints nothing and can take about 30 seconds. Check progress with `ls venv/bin`, which should list `python`, `pip` and `activate`. If it stalls on `pip`, a corporate proxy or firewall may be blocking downloads. Try a different network, or ask your network team.

## "Flask is not set up yet"

Run `./setup.sh` from the **repository root** first. The Flask labs look for `venv/` there.

## "port is already allocated" or "address already in use"

Another program is using that port. For Docker labs that offer it, set `PORT` to a free port for every command in the lab, for example `PORT=8200 ./lab.sh start`. The Flask labs use fixed ports; stop whatever is using the port, or restart the lab you left running in another terminal.

## A Docker lab says "Timed out waiting for ..."

The container installs Flask when it starts. On a slow connection that can take longer than the script waits. Check what the container is doing:

```bash
docker logs <container-name>
```

Container names: `idor`, `sqli`, `vulnerable-app`, `internal-service`, `cronlab`, `web`, `mystery`, `enumweb`, `niktoweb`.

If the log shows a `pip` certificate or connection error, you are probably behind a network that intercepts TLS or blocks downloads. That is a network problem, not a lab problem.

## Docker cannot pull an image

Errors such as `unsupported manifest media type text/html` or a credential-helper error usually mean a proxy or Docker's credential settings are interfering. Try another network. If images are already on your machine, the labs reuse them. Check `docker images`.

## Browser labs show `401` or odd cookie results

Browsers share cookies between ports on the same host, so cookies left by an earlier lab on `127.0.0.1` or `localhost` change what you see. In your browser settings, delete the cookies and site data for `127.0.0.1` and `localhost`, or use a private window, and start the lab again from the login step.

## SameSite lab: the results differ from the book

Use Chrome or Edge for the results in the book's table. In Firefox the cookie with no `SameSite` set is still sent on the forged POST. The cookies you explicitly mark `Lax` or `Strict` behave the same in every browser.

## `tcpdump`: no capture file, or "Permission denied"

The labs run `tcpdump` with `sudo` and the `-Z` option so the capture file belongs to you. If the file does not exist, check the terminal that ran `tcpdump` for an error. Make sure you ran it in a folder you can write to.

## `nmap` cannot reach a container's IP address

On Linux, the host can reach containers on a user-defined Docker network. On some Docker Desktop setups it cannot. If the Chapter 3 scans fail to connect, run them from inside Docker instead, for example with a throwaway container on the same network.

## `aws iam simulate-custom-policy` says `InvalidInput: invalid content`

Pass the policy as an inline JSON string, not with `file://`. The scripts here already do.

## AWS: "Unable to locate credentials" or wrong account

Run `aws sts get-caller-identity`. It must show an account **you own**. If it errors, run `aws configure`, or set the profile with `AWS_PROFILE=<name>`.

## Something is left running after a lab

```bash
docker ps -a                  # containers
docker network ls             # networks (remove with: docker network rm <name>)
```

Remove lab containers with `docker rm -f <name>`. Remove a lab network only after the containers using it are gone.
