echo 'SET PROXY SYSTEM-WIDE'
sudo vim /etc/hosts
echo 'Assigned server name: '192.168.0.5' is 'proxy.server.dns.name' now.'
echo 'Also added some possible address format variants to the proxy-ignore-list'
echo 'so that the proxy is not used for the some range of resources.'
echo
sudo vim /etc/environment
echo 'Assigned system-wide value to the http_proxy & https_proxy variable.'
echo 'Chromium and Mozilla browsers now use http/s proxy for browsing.'
echo ''curl', 'wget' and 'git' now also use a proxy.'
echo
curl -vI http://wiki.archlinux.org/
curl -vI https://wiki.archlinux.org/
echo 'Checked if curl connects through proxy using http & https'
echo '(some proxy support https proto, some not and will just use http).'
echo
echo 'Browser will prompt you for a username and a password to connect through the proxy.'
echo 'You can state them in the environment directly, but it can compromise your credentials:'
echo 'export https_proxy="http://user:password@proxy.server.dns.name:8080/"'
echo 'There are other ways to state credentials through config files depending on the situation.'