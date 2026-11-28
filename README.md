# app-infra-templates

Starting points for web and application server configuration. Comments explain each setting in plain English.

| Folder | Contents |
|---|---|
| `apache/` | static site, reverse proxy, load balancer, HTTPS, commands |
| `tomcat/` | install steps, systemd unit, JVM options, connector, host, data source |
| `iis/` | site creation, reverse proxy rule, commands |
| `websphere/` | traditional WAS: server control, logs, wsadmin deployment |
| `jenkins/` | rolling WAR deployment pipeline |
| `linux/` | service, network, file transfer, permission and TLS commands |

## Before use

1. Replace the placeholders: `app1`, `app2`, `bank`, `example.com`, `192.0.2.0/24`, `<...>`.
2. Test the configuration (`apache2ctl configtest`, Tomcat `bin/configtest.sh`), then reload or restart.
3. Keep passwords, keys and certificates out of the repository.

Paths follow Ubuntu for Apache and an `/opt/tomcat10` layout for Tomcat 10.1.
