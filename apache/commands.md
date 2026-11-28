# Apache commands

Ubuntu names. Red Hat uses `httpd`, `apachectl` and `/etc/httpd`.

```bash
sudo apache2ctl configtest            # check syntax
sudo systemctl reload apache2         # apply config without dropping requests
sudo systemctl restart apache2        # needed after enabling modules
apache2ctl -v                         # version
sudo apache2ctl -S                    # virtual hosts
sudo apache2ctl -M                    # loaded modules
sudo apache2ctl -t -D DUMP_INCLUDES   # every config file in use

sudo a2enconf <name> ; sudo a2disconf <name>   # conf-available/
sudo a2ensite <name> ; sudo a2dissite <name>   # sites-available/
sudo a2enmod  <name> ; sudo a2dismod  <name>   # modules

sudo tail -f /var/log/apache2/error.log
```
