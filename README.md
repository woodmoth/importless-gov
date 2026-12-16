# НАБОР ПРИМЕЧАНИЙ, ЗАМЕТОК И ССЫЛОК ПО ВОПРОСАМ ИМПОРТОЗАМЕЩЕНИЯ ПРОГРАММНОГО ОБЕСПЕЧЕНИЯ

## Список статей
### Операционные системы
* Установка и настройка **FOG** для множественного развёртывания операционных систем в локальных сетях организаций
  * В ЛВС с уже существующим DHCP сервером
    * [коротко](/guides/fog/install/external-dhcp/terminal.sh)
    <!-- * понятно -->
    * [настройки](/guides/fog/install/external-dhcp/src/specs.md)
      * [/etc/netplan/00-LAN.yaml](/guides/fog/install/external-dhcp/src/00-LAN.yaml)
      * [/etc/netplan/01-Internet.yaml](/guides/fog/install/external-dhcp/src/01-Internet.yaml)
      * [/etc/dnsmasq.d/fog.conf](/guides/fog/install/external-dhcp/src/fog.conf)
      * [/etc/systemd/system/fog-pxe-proxy.service](/guides/fog/install/external-dhcp/src/fog-pxe-proxy.service)

---

# GIT COMMIT MESSAGES
## CODES
'*FIX:' = UNBROKEN - when something is fixed.\
'*DEV:' = DEVELOPD - when something continues.\
'*NEW:' = CREATION - when something is created.\
'*REF:' = REFACTOR - when something is rearranged.\
'*OVH:' = OVERHAUL - when something is created anew.

Attention chain: (little) FIX -> DEV -> NEW -> REF -> OVH (critical).
Depends on the chance of breaking a working feature.

## STRUCTURE
```message
*{CODE}:
change explanation;
yet another change;
the final change;
*{CODE}:
change explanation;
yet another change;
the final change;
```