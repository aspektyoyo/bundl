$apps = @(
    @{ Port = 3302; Title = "Пересчет в аптеке" }
    @{ Port = 3303; Title = "Список термометров и гигрометров в аптеке" }
    @{ Port = 3304; Title = "Заявка на получение справки о доходах" }
    @{ Port = 3305; Title = "Реестр доставки на аптеке" }
    @{ Port = 3307; Title = "Сообщения с аптеки" }
    @{ Port = 3308; Title = "Сканирование товара по накладным со склада" }
    @{ Port = 3309; Title = "Отчет по реализации" }
    @{ Port = 3310; Title = "Подача заявления на увольнение" }
    @{ Port = 3311; Title = "Отчет по продажам провизорами товаров" }
    @{ Port = 3312; Title = "Учет огнетушителей" }
    @{ Port = 3313; Title = "Отчет по полкам" }
    @{ Port = 3314; Title = "Бронирование товаров по аптеке" }
    @{ Port = 3315; Title = "Отчет приоритетов аптекам для кураторов" }
    @{ Port = 3316; Title = "Отправка чеков на планшет" }
    @{ Port = 3317; Title = "Выполнение команд по расписанию" }
    @{ Port = 3318; Title = "Акт передачи материальных ценностей" }
    @{ Port = 3319; Title = "Новые софоны" }
    @{ Port = 3320; Title = "Посылки для и от курьера" }
    @{ Port = 3321; Title = "Отправка сообщений через API" }
    @{ Port = 3322; Title = "Договор коллективной материальной ответственности" }
    @{ Port = 3323; Title = "Локальные картинки товаров" }
    @{ Port = 3324; Title = "Взаимодействие с терминалом на аптеке" }
    @{ Port = 3325; Title = "Промоутеры" }
    @{ Port = 3326; Title = "Видео реклама" }
    @{ Port = 3327; Title = "Заявление на отпуск" }
    @{ Port = 3328; Title = "Очереди (Rabbit)" }
    @{ Port = 3329; Title = "Front Office" }
    @{ Port = 3330; Title = "Обмен файлами" }
    @{ Port = 3331; Title = "Менеджер файлов" }
    @{ Port = 3332; Title = "Общий функционал (работа с токеном)" }
    @{ Port = 3333; Title = "Обмен запросами" }
    @{ Port = 3334; Title = "Почтоматы" }
    @{ Port = 3335; Title = "Электронная очередь" }
    @{ Port = 3337; Title = "Выполнение задач по крону" }
    @{ Port = 3338; Title = "Перемещение товара" }
    @{ Port = 3339; Title = "Заявка для аптек" }
    @{ Port = 3340; Title = "Передача всех чеков за вчера" }
    @{ Port = 3343; Title = "Возвраты с аптек" }
    @{ Port = 3344; Title = "Работа с электронным кассовым аппаратом" }
    @{ Port = 3345; Title = "Подсказки" }
    @{ Port = 3346; Title = "Передача данных по витринам" }
    @{ Port = 3347; Title = "Калькулятор зарплаты" }
    @{ Port = 3348; Title = "Приказ о премировании" }
    @{ Port = 3349; Title = "Приход/Расход на кассе аптеки" }
    @{ Port = 3350; Title = "Опросник" }
    @{ Port = 3351; Title = "Для заведующих выработка работников" }
    @{ Port = 3352; Title = "Ключи на доступні ліки" }
    @{ Port = 3353; Title = "Чеки" }
    @{ Port = 3354; Title = "Обмін повідомленнями" }
    @{ Port = 3355; Title = "Заявка MySells" }
    @{ Port = 3356; Title = "Відправлення системних файлів" }
    @{ Port = 3357; Title = "Медогляд" }
    @{ Port = 3358; Title = "Система лояльності" }
    @{ Port = 3359; Title = "Офлайн пересчет" }
    @{ Port = 3360; Title = "Товар дня" }
    @{ Port = 3361; Title = "Синхронизация с API 911" }
    @{ Port = 3362; Title = "Банковский терминал" }
    @{ Port = 3363; Title = "Отправка данных на сервер" }
    @{ Port = 3364; Title = "Прохідна" }
    @{ Port = 5672; Title = "Rabbit MQ - API" }
    @{ Port = 15672; Title = "Rabbit MQ" }
    
)

$listeningPorts = Get-NetTCPConnection -State Listen -ErrorAction SilentlyContinue |
    Select-Object -ExpandProperty LocalPort -Unique

$result = foreach ($app in $apps) {

    $isRunning = $listeningPorts -contains $app.Port

    if (-not $isRunning -or $app.Port -in @(5672,15672)) {
        [PSCustomObject]@{
            Port   = $app.Port
            Title  = $app.Title
            Status = if ($isRunning) { "Работает" } else { "Не работает" }
        }
    }
}

$result | Sort-Object Port | Format-Table -AutoSize
