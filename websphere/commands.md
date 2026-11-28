# WebSphere Application Server (traditional)

`<profile>` is usually `/opt/IBM/WebSphere/AppServer/profiles/<name>`.

```bash
cd <profile>/bin
./serverStatus.sh -all               # asks for the admin credentials
./stopServer.sh server1
./startServer.sh server1

tail -f <profile>/logs/server1/SystemOut.log
tail -f <profile>/logs/server1/SystemErr.log
```

Admin console: `https://<host>:9043/ibm/console`

In a cluster, the deployment manager holds the master configuration and node agents synchronise it to the nodes.
