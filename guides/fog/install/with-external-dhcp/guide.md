# Установка и настройка **FOG** в ЛВС с уже существующим DHCP сервером

## Вход в веб-панель управления FOG через браузер с устройства в ЛВС

<http://192.168.1.4/fog/management/> (см. [настройки сети](./src/00-LAN.yaml))\
ИЛИ\
<http://fog-server/fog/management/> (см. [имя хоста](./src/hostname), если числится в DNS)

## Загрузка в FOG с целевого устройства (клиента)

В настройках **BIOS / UEFI** найти всё, что связано с понятиями:

Network Stack ; Onboard LAN Boot / Сетевой стек\
Compatibility Support Module (CSM) / Модуль совместимости\
Secure boot / Безопасная загрузка\
Boot order / Порядок загрузки\
PXE Boot ; ~~Realtek~~ Сетевая карта - в загрузочных устройствах

Убедится, что устройство находится и общается в локальной сети с DHCP и FOG сервером

1. Войти в BIOS / UEFI
2. Если отключен, включить `Network Stack`
3. Если не `Other OS` / `Disabled`, настроить / отключить `Secure Boot`
4. Если есть `CSM` или иные упоминания `Legacy` в параметрах загрузки, убедиться, что там `UEFI First` / `UEFI Only` для сетевых устройств
5. Если не появилось новых устройств загрузки, сохранить настройки и перезагрузить устройство
6. Отключить все загрузочные устройства, кроме PXE / ~~Realtek~~ до окончания работ по развёртыванию ОС
7. Перезагрузить и дождаться `FOGProject` меню
    * Если не идёт дальше `Start PXE over IPv4`
        * убедиться в исправности сетевого интерфейса (порта)
        * подключить провод к другому интерфейсу, если не один, переподключить, если один
        * нажать Enter после переподключения (если компьютер ожидает действия)
        * выбрать `Legacy` в настройках `CSM` BIOS / UEFI
8. Выбрать `Quick registration and Inventory` для быстрой регистрации устройства в базе данных сервера с FOG
9. Отключить устройство до выдачи задач от FOG

## Источники

* <https://wiki.fogproject.org/wiki/index.php?title=ProxyDHCP_with_dnsmasq>
* <https://netplan.readthedocs.io/en/latest/netplan-tutorial/>
* <https://netplan.readthedocs.io/en/latest/netplan-yaml/>
* <https://www.ipxe.org/cfg/platform/>
