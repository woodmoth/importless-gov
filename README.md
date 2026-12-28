# НАБОР ПРИМЕЧАНИЙ, ЗАМЕТОК И ССЫЛОК ПО ВОПРОСАМ ИМПОРТОЗАМЕЩЕНИЯ ПРОГРАММНОГО ОБЕСПЕЧЕНИЯ

## О репозитории

*Импортозамещение* - коннотация.\
Я описываю любое "разрешенное" (factum est factum) программное обеспечение, которое можно встретить внутри государственных учреждений и учреждений, по какой-либо причине причастных к отказу от ранее привычных (проприетарных) IT продуктов.\
То есть, открытое программное обеспечение (реже - проприетарное), работающее на Linux.

В статьях предпочитаю передавать общий смысл и философию явления. Статьи должны только указывать на учебники - wiki и man программных продуктов, в то же время давать "готовое" решение, чтобы было, с чего начать / где вспомнить.\
Я не считаю, что могу сказать лучше, чем уже сказано разработчиками, но могу сказать меньше.

В репозитории встречаются снимки исходного кода веб-страниц на случай, если к ним будет утерян доступ.\
В файлах конфигурации и коммитах используется английский язык.

N.B.\
Статья = пережёванные учебники. Возможны когнитивные искажения.

## Список статей

### Операционные системы

* Установка и настройка **FOG** для множественного развёртывания операционных систем в локальных сетях организаций
  * В ЛВС с уже существующим DHCP сервером
    * [коротко](/guides/fog/install/with-external-dhcp/terminal.sh)
    * [понятно](/guides/fog/install/with-external-dhcp/guide.md)
    * [настройки](/guides/fog/install/with-external-dhcp/src/specs.md)
      * [/etc/netplan/00-LAN.yaml](/guides/fog/install/with-external-dhcp/src/00-LAN.yaml)
      * [/etc/netplan/01-Internet.yaml](/guides/fog/install/with-external-dhcp/src/01-Internet.yaml)
      * [/etc/hostname](/guides/fog/install/with-external-dhcp/src/hostname)
      * [/etc/dnsmasq.d/fog.conf](/guides/fog/install/with-external-dhcp/src/fog.conf)
      * [/etc/systemd/system/fog-pxe-proxy.service](/guides/fog/install/with-external-dhcp/src/fog-pxe-proxy.service)

### Сети

* Настройка **PROXY** соединения
  * [коротко](/guides/network/proxy/terminal.sh)
  * [понятно](/guides/network/proxy/guide.md)
  * настройки
    * [/etc/environment](/guides/network/proxy/src/environment)
    * [/etc/hosts](/guides/network/proxy/src/hosts)
* Настройка **Cisco Switch**
  * [коротко](/guides/network/cisco/starters/terminal.sh)
  * [понятно](/guides/network/cisco/starters/guide.md)
    * [настройки](/guides/network/cisco/starters/src/specs.md)

### Антивирусное программное обеспечение

* Kaspersky Endpoint Security for Linux
  * Настройки задач безопасности (разрешений)
    * [понятно](/guides/kesl/configure/task/guide.md)

---

## GIT COMMIT MESSAGES

### CODES

'*FIX:' = REPAIRED - when something is fixed.\
'*DEV:' = DEVELOPD - when something continues.\
'*NEW:' = PRODUCED - when something is created.\
'*UTL:' = UTILIZED - when something is removed.\
'*REF:' = REFACTOR - when something is rearranged.\
'*OVH:' = OVERHAUL - when something is created anew.

**Attention chain**: (little) FIX -> DEV -> NEW -> UTL -> REF -> OVH (critical).\
Depends on the chance of breaking a working feature.

### STRUCTURE

```message
*{CODE}:
change explanation;
yet another change;
the final change;
*{CODE}:
possible but prefer;
staging / grouping;
and keep at-chain;
```
