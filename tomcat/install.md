# Tomcat 10.1 install (Ubuntu)

Confirm the permission rules with the application owner or the organisation's standard.

```bash
java -version                                   # Java 11 or newer
readlink -f "$(which java)"                     # real Java path, for JAVA_HOME

# Service account without login
sudo useradd --system --home-dir /opt/tomcat10 --shell /usr/sbin/nologin --user-group tc10

# Download and verify (or take both files from the internal repository)
cd /tmp
curl -fLO https://archive.apache.org/dist/tomcat/tomcat-10/v10.1.62/bin/apache-tomcat-10.1.62.tar.gz
curl -fLO https://archive.apache.org/dist/tomcat/tomcat-10/v10.1.62/bin/apache-tomcat-10.1.62.tar.gz.sha512
sha512sum -c apache-tomcat-10.1.62.tar.gz.sha512

# Unpack and move into place
tar -xzf apache-tomcat-10.1.62.tar.gz
sudo mkdir -p /opt/tomcat10
sudo mv apache-tomcat-10.1.62/* /opt/tomcat10/

# root owns, tc10 reads, others nothing
sudo chown -R root:tc10 /opt/tomcat10
sudo chmod -R g+rX,o-rwx /opt/tomcat10

# Writable by tc10 only where Tomcat writes
sudo mkdir -p /opt/tomcat10/conf/Catalina/localhost
sudo chown -R tc10:tc10 /opt/tomcat10/logs /opt/tomcat10/temp /opt/tomcat10/work /opt/tomcat10/webapps /opt/tomcat10/conf/Catalina

# Service: paste the contents of tomcat10.service
sudo vi /etc/systemd/system/tomcat10.service
sudo systemctl daemon-reload
sudo systemctl enable --now tomcat10

# Verify
systemctl status tomcat10 --no-pager
sudo ss -ltnp | grep 8080
curl -sI http://localhost:8080 | head -n1
sudo grep SEVERE /opt/tomcat10/logs/catalina.out
```
