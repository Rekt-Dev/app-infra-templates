# wsadmin (Jython):
#   ./wsadmin.sh -lang jython -f deploy.py /tmp/app.war appname /appname
import sys

war, name, root = sys.argv[0], sys.argv[1], sys.argv[2]

# Install the application, or update it if it exists
if name in AdminApp.list().splitlines():
    AdminApp.update(name, 'app', '[-operation update -contents ' + war + ' -contextroot ' + root + ']')
else:
    AdminApp.install(war, '[-appname ' + name + ' -contextroot ' + root +
                     ' -MapWebModToVH [[.* .* default_host]] -usedefaultbindings]')

# Write the change to the configuration repository
AdminConfig.save()
