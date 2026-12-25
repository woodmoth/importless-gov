# Настройки задач безопасности (разрешений)

## Справка

`kesl-control --help`

```txt
[-T] --get-task-list                  получить список всех задач
                                      --json в формате json

[-T] --get-settings <идентификатор/имя задачи>
                                      получить параметры задачи
                                      --file <файл>  сохранить параметры в файле
                                      --json в формате json

[-T] --set-settings <идентификатор/имя задачи>
                                      задать параметры задачи
                                      --file <файл>  загрузить параметры из файла
                                      --add-path <путь>
                                      --del-path <путь>
                                      --add-exclusion <исключение>
                                      --del-exclusion <исключение>
                                      <параметр>=<значение>...
                                      --set-to-default  применить значения по умолчанию задачи
```

## Примеры использования

### Разрешить использование WiFi

#### Коротко

```bash
sudo kesl-control --set-settings 15 DeviceClass.WiFiAdapter=Allow
```

#### Понятно

Запрос на просмотр всех текущих задач (правил)\
Kaspersky Endpoint Security for Linux:

```bash
sudo kesl-control --get-task-list | less
```

Отрывок вывода команды с названиями и состоянием задачи,\
которую мы изменяем:

```txt
Имя: Device_Control
    Идентификатор  : 15
    Тип            : DeviceControl
    Состояние      : Запущена
```

Запрос на получение текущих настроек задачи:

```bash
sudo kesl-control --get-settings 15 | less
```

ИЛИ

```bash
sudo kesl-control --get-settings Device_Control | less
```

Отрывок вывода команды с настройками задачи:

```txt
[DeviceClass]
HardDrive=DependsOnBus
WiFiAdapter=Block
```

Разрешить использование WiFI адаптеров:

```bash
sudo kesl-control --set-settings 15 DeviceClass.WiFiAdapter=Allow
```

ИЛИ

```bash
sudo kesl-control --set-settings Device_Control DeviceClass.WiFiAdapter=Allow
```
