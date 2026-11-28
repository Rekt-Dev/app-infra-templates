# Linux commands

## Services
```bash
systemctl status <svc> --no-pager
sudo systemctl enable --now <svc>
sudo systemctl daemon-reload              # after editing a unit file
journalctl -u <svc> -n 50 --no-pager
systemctl list-units --type=service
```

## Network
```bash
sudo ss -ltnp | grep 8080                 # who listens
curl -sI http://localhost/                # status line and headers
curl -v  http://<host>:8080/health
```

## Files and archives
```bash
tar -czf backup.tar.gz folder/            # pack
tar -tzf backup.tar.gz                    # list
tar -xzf backup.tar.gz                    # unpack here
sudo find / -name server.xml 2>/dev/null
df -h
sudo du -sh /var/log/*
```

## Copy between machines
```bash
scp file.txt <user>@<host>:/tmp/          # upload
scp <user>@<host>:/tmp/file.txt .         # download
scp -3 <user>@<hostA>:/tmp/f <user>@<hostB>:/tmp/   # between two servers, via this machine
sftp <user>@<host>
```

## Permissions
```bash
ls -la
sudo chown -R root:<group> /opt/app
sudo chmod -R g+rX,o-rwx /opt/app
```

## TLS
```bash
openssl x509 -in cert.crt -noout -subject -enddate
openssl s_client -connect <host>:443 -servername <host> </dev/null | openssl x509 -noout -enddate
```
