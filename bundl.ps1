# Список портов для проверки
$ports = @(3302,3303,3304,3307,3309,3310,3311,3312,3315,3316,3319,3320,3321,3322,3323,3324,3325,3326,3327,3328,3329,3330,3331,3332,3333,3334,3337,3339,3340,3343,3344,3345,3346,3347,3348,3350,3351,3352,3353,3354,3355,3358,3359,3360,3361,3362,3363,3364,15672)

$bad = $false

# Получаем список слушающих портов один раз (быстрее, чем дергать netstat в цикле)
$netstatOutput = netstat -ano | Select-String "LISTENING"

foreach ($port in $ports) {
    $pattern = "0\.0\.0\.0:$port\b"
    $found = $netstatOutput | Select-String $pattern

    if ($found) {
        Write-Host "Порт $port работает" -ForegroundColor Green
    } else {
        Write-Host "Порт $port НЕ РАБОТАЕТ" -ForegroundColor Red
        $bad = $true
    }
}

if ($bad) {
    Write-Host "=== Обнаружены нерабочие порты, перезапуск pm2 ===" -ForegroundColor Yellow
    pm2 kill
    pm2 resurrect
} else {
    Write-Host "=== Все порты рабочие ===" -ForegroundColor Green
}