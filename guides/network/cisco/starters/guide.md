---
tags: bonus, legacy
---

# Настройка **Cisco Switch**

## Подготовка

Для подключения к Cisco понадобится:\
Консольный кабель **USB-A к RJ-45**

Консольный кабель необходимо подключить к `CONSOLE` порту управляющего модуля, установленного в Cisco Switch.

(см. [условия](/guides/network/cisco/starters/src/specs.md#сетевое-оборудование))

## Подключение

[коротко](/guides/network/proxy/terminal.sh)

## Настройка

### Сброс настроек

0. Подключиться к управляющему модулю
1. Перезапустить Cisco Switch
2. Прервать автозагрузку системы (**CTRL + C**)

```sh
set
confreg
#  do you wish to change the configuration? y/n  [n]:  y
# enable  "diagnostic mode"? y/n  [n]:  n
# enable  "use net in IP bcast address"? y/n  [n]:  n
# disable "load ROM after netboot fails"? y/n  [n]:  n
# enable  "use all zero broadcast"? y/n  [n]:  n
# enable  "break/abort has effect"? y/n  [n]:  n
# enable  "ignore system config info"? y/n  [n]:  y
# change console baud rate? y/n  [n]:  n
# change the boot characteristics? y/n  [n]:  n
# do you wish to save this configuration? y/n  [n]:   y
# You must reset or power cycle for new configuration to take effect
reset
```

### Основные команды

#### Система

`reload` - **перезагрузка**\
**Выключать физически** (отключением питания), предварительно [сохранив настройки](#сохранение-настроек).

#### Управление

* **CTRL + Z** ≈ Прервать
* **Enter** (Return) ≈ Да
* **↑ / ↓** = Перемещение по истории ввода
* **TAB** =  Автозаполнение (подсказка)
* **?** = вызвать *справку*

`enable` - войти в режим доступа к изменению настроек\
`en` - то же самое, кратко

> В строке терминала и в данной статье состояние `en` помечается `#`. Многие команды нельзя исполнять вне состояния `en`.

`dir` - **показать** содержимое директории\
`copy` - **скопировать** файл\
`delete` - **удалить** файл

Для ускорения ввода используйте **TAB**.\
Его можно использовать как подсказку о доступных командах и файлах / для проверки верности введённой команды до её исполнения.

#### Создание настроек

##### Интерфейсы

`show` - показать настройки\
`brief` - показать кратко

`configure terminal` - войти в режим настройки\
`end` - покинуть режим настройки

~~Перед настройкой нам нужно определить схему будущей сети~~\
Перед настройкой нам нужно понять, что именно мы будем настраивать:

```sh
# Switch#
show ip interface brief
## Interface              IP-Address      OK? Method Status                Protocol
## GigabitEthernet3/1     unassigned      YES unset  up                    up
## GigabitEthernet3/2     unassigned      YES unset  administratively down down
```

Значит, в 3-м слоте Cisco Switch есть *модуль*, а в его 1-й *порт* что-то подключено.\
Второй порт третьего модуля кто-то успел отключить, пока мы не видели.\
Хотим настроить.

Проверим, не меняли ли на отключенном интерфейсе других настроек:

```sh
show running-config interface GigabitEthernet 3/2
# interface GigabitEthernet3/2
#  shutdown
# end
```

Нет, на нём только `shutdown`.

`no`, чтобы сбросить или отменить настройку:

```sh
configure terminal
interface GigabitEthernet 3/2
no shutdown
end
```

Теперь и мы хотим отключить порт, но не один, а сразу 18:

`range` - для указания диапазона интерфейсов во время настройки

```sh
configure terminal
interface range GigabitEthernet 3/3-20
shutdown
end
show ip interface brief
```

> Во время настройки используйте **?**.\
> Справка подробно подскажет всё, что не получилось увидеть с **TAB**.

##### Виртуальные локальные вычислительные сети

До этого времени мы ничего особенного не делали.\
Займёмся полезными прикладными абстракциями.

Создадим две независимые сети с собственными диапазонами выдачи адресов.\
Для этого нам понадобятся **виртуальные локальные сети**.

Посмотрим, какие ВЛВС уже созданы.

```sh
show vlan brief
# 1    default                          active
# 10   CUSTOM                           active
# 13   CABIN                            active
# 15   LAKE                             active
```

Кто-то наделал vlan'ов.\
Хотим всё удалить, чтобы наделать своих:

```sh
conf term
no vlan 1-15
# Default VLAN 1 may not be deleted.
```

`default` **удалять запрещено**, но чужие пользовательские ВЛВС в указанном диапазоне мы удалили.

Создадим свои:

```sh
vlan 10
name CATS
vlan 11
name DOGS
end
show vlan br
```

**Виртуальная сеть** - это *независимый участок в пределах одной физической сети*.\
Даже если интерфейсы физически соединены, но принадлежат разным виртуальным сетям, связи между ними не будет, пока не настроено иначе.

Два участка мы создали. Теперь этим виртуальным сетям нужны свои **виртуальные интерфейсы** (SVI). Они настраиваются, как физические интерфейсы, и их номер всегда равен номеру той виртуальной сети, которой они принадлежат.

```sh
conf term
interface Vlan 10
ip address 10.100.10.1 255.255.255.0
exit
interface Vlan 11
ip address 10.100.11.1 255.255.255.0
exit
```

Используйте `exit`, чтобы подняться на уровень выше, не выходя из настроек сразу.

Подготовим интерфейсы к работе в виртуальной сети:

```sh
interface range GigabitEthernet 3/3-20
switchport mode access
exit
```

Теперь свяжем физические интерфейсы с виртуальными сетями:

```sh
interface range GigabitEthernet 3/3-15
switchport access vlan 10
exit
interface range GigabitEthernet 3/16-20
switchport access vlan 11
end
show vlan br
show ip int br
```

Ранее мы отключали `range GigabitEthernet 3/3-20`, к тому же `vlan` интерфейсы по умолчанию создаются уже отключенными. Исправим.

```sh
conf term
interface range GigabitEthernet 3/3-20
no shutdown
exit
interface range vlan 10-11
no shutdown
exit
```

Создадим два диапазона выдачи адресов во внутреннем **DHCP** Cisco Switch, предварительно запретив выдавать клиентским устройствам адреса виртуальных интерфейсов:

```sh
ip dhcp excluded-address 10.100.10.1
ip dhcp pool CATS_POOL
network 10.100.10.0 255.255.255.0
exit
ip dhcp excluded-address 10.100.11.1
ip dhcp pool DOGS_POOL
network 10.100.11.0 255.255.255.0
exit
```

Если включен `ip routing` (по умолчанию включен), виртуальные локальные сети **могут обмениваться трафиком** между собой.\
Запретим этот обмен:

```sh
no ip routing
end
```

Это полностью изолирует виртуальные сети, а значит Интернет придётся подключать отдельно к каждой изолированной сети.

В целом, сети созданы и имеют свои диапазоны выдачи адресов.\
Проверить работу DHCP можно:

```sh
terminal monitor
debug ip dhcp server packet
```

Сейчас все устройства **подключаются с задержкой**. Чтобы её убрать:

```sh
conf term
int range GigabitEthernet 3/3-20
spanning-tree portfast
end
```

После этого интерфейсы можно использовать только для клиентских устройств; коммутаторы могут вызвать сетевой сбой.

Можно отключить режим отладки DHCP:

```sh
undebug all
```

#### Маршрутизация

Мы всё ещё находимся на уровне локальной сети.\
Произведём простейшую операцию: **подключимся напрямую** ко внешнему роутеру с доступом в Интернет и со своим сервером DHCP.

Для подключения к восходящему каналу связи (Uplink) будем использовать `GigabitEthernet2/1` - комбинированный порт линейной сетевой карты. По умолчанию он ожидает подключения волоконно-оптического кабеля (через SFP), но у нас на руках только витая пара. Обозначим:

```sh
conf term
int GigabitEthernet2/1
media-type rj45
exit
```

Поскольку мы имеем дело с внешними устройствами, важно указывать режим (назначение) интерфейсов. В целом, есть два состояния: `access` и `trunk`.

`switchport mode access` - принудительно перевести в режим *порта доступа*\
`switchport mode trunk` - принудительно перевести в режим *магистрального порта*

> **Магистрали** используются для соединения коммутаторов друг с другом.\
> Так, передача трафика от нескольких виртуальных сетей возможна по одному кабелю. [^19-3](#about-layer-2-ethernet-switching-vlan-trunks-p-19-3)

Сейчас мы явно указываем, что наши интерфейсы **в режиме доступа**, чтобы между ними и внешними устройствами не образовывались магистрали.

Клиентскими портами назначим `range GigabitEthernet3/1-2`.\
Активируем `spanning-tree portfast` для мгновенного подключения клиентов и перезапустим порты серией команд: `shutdown`, `no shutdown`.

Все три интерфейса нужно добавить в одну и ту же виртуальную сеть, после чего внешний роутер начнёт раздавать адреса и Интернет на клиентские порты через восходящий порт.

Итоговые настройки *интерфейса восходящего канала связи*:

```txt
!
interface GigabitEthernet2/1
 switchport access vlan 13
 switchport mode access
 media-type rj45
end
```

Итоговые настройки *клиентских интерфейсов*:

```txt
!
interface GigabitEthernet3/1
 switchport access vlan 13
 switchport mode access
 spanning-tree portfast
end
!
interface GigabitEthernet3/2
 switchport access vlan 13
 switchport mode access
 spanning-tree portfast
end
```

#### Сохранение настроек

`#copy running-config startup-config` - **сохранить настройки** из текущей сессии для последующих сессий (физических перезапусков) Cisco.

> Cisco хранит свои настройки в *энергозависимой памяти*. Настройки "применяются" посредством их записи в *энергонезависимую память*; то есть посредством копирования временных данных в *файлы настроек*.

Значит, предполагаем, что:

`#show startup-config` - **покажет сохранённые настройки**, которые примет Cisco при следующем перезапуске. После сброса там пусто. Значит:

`#show running-config` - **покажет текущие настройки** нашего Cisco, которые мы можем сохранить в файл. Мы настраиваем, поэтому пишем в системный файл `startup-config`. Но мы можем ещё делать резервные копии / профили под любым не системным именем: для хранения или для будущей перезаписи системных файлов настроек.

```sh
# (Switch#)
dir
copy running-config backup
dir
copy backup startup-config
```

`dir` без указания директории покажет содержимое текущей (`bootflash:`), как если бы мы написали: `#dir bootflash:/`

В этой директории не будет системных файлов настроек, только наши файлы и директории с произвольными именами. Файлы настроек обычно хранятся в других местах системы:

```sh
# (Switch#)
show file systems
copy running-config bootflash:/backup
copy bootflash:/backup nvram:/startup-config
```

Теперь можно отключать и перезагружать Cisco, а `bootflash:` будет хранить сохранённые файлы.\
В случае сброса до заводских настроек файлы из `bootflash:` пропадут, значит резервные копии необходимо хранить где-то на внешних носителях.

## Источники

### Catalyst 4500 Series Switch Cisco IOS "Software Configuration Guide"

#### *About Layer 2 Ethernet Switching*: **VLAN Trunks**, p. 19-3

### URLs

* <https://www.cisco.com/c/en/us/support/docs/switches/catalyst-4000-series-switches/21229-pswdrec-cat4000-supiii-21229.html>
