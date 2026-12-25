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

`show` - показать содержимое файла

<!-- `#show interfaces` -->
<!-- `#configure terminal` -->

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

* Catalyst 4500 Series Switch Cisco IOS "Software Configuration Guide"
* <https://www.cisco.com/c/en/us/support/docs/switches/catalyst-4000-series-switches/21229-pswdrec-cat4000-supiii-21229.html>
