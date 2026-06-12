

$Host.UI.RawUI.WindowTitle = "[ I/O MONITOR ] Sistemas Operacionais"
try { $Host.UI.RawUI.BackgroundColor = "Black"; Clear-Host } catch {}



function Titulo-ASCII {
    $linhas = @(
        "  ██╗ ██╗ ██████╗     ███╗   ███╗ ██████╗ ███╗  ██╗",
        "  ██║ ██║██╔═══██╗    ████╗ ████║██╔═══██╗████╗ ██║",
        "  ██║ ██║██║   ██║    ██╔████╔██║██║   ██║██╔██╗██║",
        "  ██║ ██║██║   ██║    ██║╚██╔╝██║██║   ██║██║╚████║",
        "  ╚████╔╝╚██████╔╝    ██║ ╚═╝ ██║╚██████╔╝██║ ╚███║",
        "   ╚═══╝  ╚═════╝     ╚═╝     ╚═╝ ╚═════╝ ╚═╝  ╚══╝"
    )
    $cores = @("Yellow","Yellow","Yellow","Yellow","Yellow","Yellow")
    for ($i = 0; $i -lt $linhas.Count; $i++) {
        Write-Host $linhas[$i] -ForegroundColor $cores[$i]
    }
}

function Pausar {
    Write-Host ""
    Write-Host "  Pressione ENTER para voltar ao menu..." -ForegroundColor DarkGray
    Read-Host | Out-Null
}

function BarraUso {
    param([int]$Pct, [int]$Sz = 26)
    $cor   = if ($Pct -gt 85) { "Red" } elseif ($Pct -gt 60) { "Yellow" } else { "Cyan" }
    $f     = [math]::Round($Sz * $Pct / 100)
    $v     = $Sz - $f
    $fill  = ([string][char]0x2588) * $f
    $empty = ([string][char]0x2591) * $v
    Write-Host "  [" -NoNewline -ForegroundColor DarkGray
    Write-Host $fill  -NoNewline -ForegroundColor $cor
    Write-Host $empty -NoNewline -ForegroundColor DarkGray
    Write-Host "] " -NoNewline -ForegroundColor DarkGray
    Write-Host "$Pct%" -ForegroundColor $cor
}

function Caixa-Linha { Write-Host "  |$(([string][char]0x2500) * 52)|" -ForegroundColor DarkCyan }
function Caixa-Vazia { Write-Host "  |$((' ') * 52)|" -ForegroundColor DarkCyan }

function Caixa-Row {
    param([string]$Txt, [string]$Cor = "White")
    $pad = 52 - $Txt.Length
    if ($pad -lt 0) { $pad = 0; $Txt = $Txt.Substring(0,52) }
    Write-Host "  |" -NoNewline -ForegroundColor DarkCyan
    Write-Host $Txt  -NoNewline -ForegroundColor $Cor
    Write-Host (' ' * $pad) -NoNewline
    Write-Host "|" -ForegroundColor DarkCyan
}

function Secao-Titulo {
    param([string]$Label, [string]$Cor = "Yellow")
    Write-Host ""
    Write-Host "  +--[ " -NoNewline -ForegroundColor DarkCyan
    Write-Host $Label -NoNewline -ForegroundColor $Cor
    $pad = 46 - $Label.Length
    if ($pad -lt 0) { $pad = 0 }
    Write-Host (" ]" + ("-" * $pad) + "+") -ForegroundColor DarkCyan
}


function Header {
    $os     = Get-CimInstance Win32_OperatingSystem
    $upObj  = (Get-Date) - $os.LastBootUpTime
    $uptime = "{0}d {1}h {2}min" -f $upObj.Days, $upObj.Hours, $upObj.Minutes
    $data   = Get-Date -Format "dd/MM/yyyy  HH:mm:ss"

    Write-Host ""
    Titulo-ASCII
    Write-Host ""
    Write-Host "  +----------------------------------------------------+" -ForegroundColor DarkCyan
    Write-Host "  |" -NoNewline -ForegroundColor DarkCyan
    Write-Host "   MONITOR DE SUBSISTEMAS DE E/S  --  v1.0          " -NoNewline -ForegroundColor Cyan
    Write-Host "|" -ForegroundColor DarkCyan
    Write-Host "  |" -NoNewline -ForegroundColor DarkCyan
    $info = "   $data   |   up: $uptime"
    $pad  = 52 - $info.Length; if ($pad -lt 0) { $pad = 0 }
    Write-Host ($info + (' ' * $pad)) -NoNewline -ForegroundColor DarkGray
    Write-Host "|" -ForegroundColor DarkCyan
    Write-Host "  +----------------------------------------------------+" -ForegroundColor DarkCyan
    Write-Host ""
}

function Tela-Loading {
    Clear-Host
    Write-Host ""
    Write-Host ""

    $linhas = @(
        "  ███╗   ███╗ ██████╗ ███╗  ██╗██╗████████╗ ██████╗ ██████╗ ",
        "  ████╗ ████║██╔═══██╗████╗ ██║██║╚══██╔══╝██╔═══██╗██╔══██╗",
        "  ██╔████╔██║██║   ██║██╔██╗██║██║   ██║   ██║   ██║██████╔╝",
        "  ██║╚██╔╝██║██║   ██║██║╚████║██║   ██║   ██║   ██║██╔══██╗",
        "  ██║ ╚═╝ ██║╚██████╔╝██║ ╚███║██║   ██║   ╚██████╔╝██║  ██║",
        "  ╚═╝     ╚═╝ ╚═════╝ ╚═╝  ╚══╝╚═╝   ╚═╝    ╚═════╝ ╚═╝  ╚═╝"
    )
    $cores = @("Yellow","Yellow","Yellow","Yellow","Yellow","Yellow")
    for ($i = 0; $i -lt $linhas.Count; $i++) {
        Write-Host $linhas[$i] -ForegroundColor $cores[$i]
        Start-Sleep -Milliseconds 60
    }

    Write-Host ""
    Write-Host "         Sistemas Operacionais  --  Monitor de E/S" -ForegroundColor DarkGray
    Write-Host ""

  
    $etapas = @(
        @("Inicializando subsistemas", "Yellow"),
        @("Detectando hardware",       "Yellow"),
        @("Mapeando discos fisicos",   "Yellow"),
        @("Varrendo barramentos USB",  "Yellow"),
        @("Lendo processos de I/O",    "Yellow"),
        @("Carregando interface",      "Yellow"),
        @("Pronto!",                   "Yellow")
    )

    $total = $etapas.Count

    for ($e = 0; $e -lt $total; $e++) {
        $label = $etapas[$e][0]
        $cor   = $etapas[$e][1]
        $pct   = [math]::Round((($e + 1) / $total) * 100)
        $barSz = 36
        $f     = [math]::Round($barSz * $pct / 100)
        $v     = $barSz - $f
        $fill  = ([string][char]0x2588) * $f
        $empty = ([string][char]0x2591) * $v

        # Spinner
        $frames = @("-", "\", "|", "/")
        for ($i = 0; $i -lt 5; $i++) {
            $s = $frames[$i % 4]
            Write-Host "`r  [$s] $label..." -NoNewline -ForegroundColor $cor
            Start-Sleep -Milliseconds 60
        }
        Write-Host "`r  [+] $label...        " -ForegroundColor $cor

        Write-Host ""
        Write-Host "         LOADING..." -ForegroundColor Yellow
        Write-Host "  [" -NoNewline -ForegroundColor DarkGray
        Write-Host $fill  -NoNewline -ForegroundColor Yellow
        Write-Host $empty -NoNewline -ForegroundColor DarkGray
        Write-Host "]  $pct%" -ForegroundColor Yellow
        Write-Host "         PLEASE WAIT" -ForegroundColor DarkGray
        Write-Host ""

        if ($e -lt $total - 1) {
           
            try {
                for ($l = 0; $l -lt 4; $l++) {
                    [System.Console]::SetCursorPosition(0, [System.Console]::CursorTop - 1)
                    Write-Host (' ' * 70)
                    [System.Console]::SetCursorPosition(0, [System.Console]::CursorTop - 1)
                }
            } catch {
                
            }
        }
    }

    Start-Sleep -Milliseconds 500
}



function Ver-Discos {
    Clear-Host; Header
    Secao-Titulo "DISCOS FISICOS" "Yellow"
    Caixa-Vazia

    $discos = Get-PhysicalDisk | Select-Object FriendlyName, MediaType, HealthStatus,
        @{Name="GB";Expression={[math]::Round($_.Size/1GB,1)}}

    $i = 1
    foreach ($d in $discos) {
        $corS = if ($d.HealthStatus -eq "Healthy") { "Green" } else { "Red" }
        $corT = if ($d.MediaType -eq "SSD") { "Cyan" } else { "Yellow" }
        Caixa-Row "  [ DISCO $i ]  $($d.FriendlyName)" "White"
        Caixa-Row ("    Tipo   : " + $d.MediaType)      $corT
        Caixa-Row ("    Saude  : " + $d.HealthStatus)   $corS
        Caixa-Row ("    Tamanho: " + $d.GB + " GB")     "Cyan"
        Caixa-Linha; $i++
    }

    Caixa-Row "  Total de discos: $($discos.Count)" "Green"
    Caixa-Vazia
    Write-Host "  +------------------------------------------------------+" -ForegroundColor DarkCyan
    Pausar
}


function Ver-USB {
    Clear-Host; Header
    Secao-Titulo "DISPOSITIVOS USB" "Cyan"

    $usb = Get-PnpDevice | Where-Object { $_.InstanceId -like "USB*" }

    Write-Host "  |" -NoNewline -ForegroundColor DarkCyan
    Write-Host (" {0,-38} {1,-12}" -f " DISPOSITIVO", "STATUS") -NoNewline -ForegroundColor Yellow
    Write-Host " |" -ForegroundColor DarkCyan
    Caixa-Linha

    foreach ($u in $usb) {
        $corSt = switch ($u.Status) {
            "OK"      { "Green" }
            "Error"   { "Red" }
            "Unknown" { "DarkGray" }
            default   { "Yellow" }
        }
        $nome = if ($u.FriendlyName.Length -gt 36) { $u.FriendlyName.Substring(0,33) + "..." } else { $u.FriendlyName }
        Write-Host "  |" -NoNewline -ForegroundColor DarkCyan
        Write-Host (" {0,-38}" -f $nome) -NoNewline -ForegroundColor White
        Write-Host ("{0,-12}" -f $u.Status) -NoNewline -ForegroundColor $corSt
        Write-Host " |" -ForegroundColor DarkCyan
    }

    Caixa-Linha
    Caixa-Row "  Total: $($usb.Count) dispositivos" "Green"
    Write-Host "  +------------------------------------------------------+" -ForegroundColor DarkCyan
    Pausar
}



function Ver-Impressoras {
    Clear-Host; Header
    Secao-Titulo "IMPRESSORAS" "Magenta"
    Caixa-Vazia

    $impressoras = $null
    try { $impressoras = @(Get-Printer -ErrorAction Stop) } catch { $impressoras = @() }

    if ($impressoras.Count -eq 0) {
        Caixa-Row "  (!) Nenhuma impressora encontrada." "Yellow"
        Caixa-Vazia
        Caixa-Row "  Possiveis causas:"                       "DarkGray"
        Caixa-Row "    > Nenhuma impressora instalada"        "DarkGray"
        Caixa-Row "    > Servico Spooler inativo"             "DarkGray"
        Caixa-Row "    > Permissao insuficiente"              "DarkGray"
        Caixa-Vazia
        Caixa-Row "  Dica: Get-Service -Name Spooler"         "Cyan"
    } else {
        foreach ($p in $impressoras) {
            $shared = if ($p.Shared) { "Compartilhada" } else { "Local" }
            $corSh  = if ($p.Shared) { "Green" } else { "DarkGray" }
            Caixa-Row "  Nome   : $($p.Name)"       "White"
            Caixa-Row "  Driver : $($p.DriverName)" "Yellow"
            Caixa-Row "  Tipo   : $shared"          $corSh
            Caixa-Linha
        }
        Caixa-Row "  Total: $($impressoras.Count) impressora(s)" "Green"
    }

    Caixa-Vazia
    Write-Host "  +------------------------------------------------------+" -ForegroundColor DarkCyan
    Pausar
}



function Ver-EspacoDisco {
    Clear-Host; Header
    Secao-Titulo "ESPACO DOS DISCOS" "Yellow"

    $drives = Get-PSDrive -PSProvider FileSystem | Where-Object { $_.Used -ne $null }

    foreach ($d in $drives) {
        $total  = $d.Free + $d.Used
        $pct    = if ($total -gt 0) { [math]::Round(($d.Used / $total) * 100) } else { 0 }
        $livre  = [math]::Round($d.Free / 1GB, 1)
        $usado  = [math]::Round($d.Used / 1GB, 1)
        $totalG = [math]::Round($total  / 1GB, 1)

        Caixa-Vazia
        Caixa-Row "   Drive $($d.Name):\   Total: $totalG GB" "White"
        Write-Host "  |  " -NoNewline -ForegroundColor DarkCyan
        BarraUso $pct 28
        Caixa-Row "   Livre: $livre GB     Usado: $usado GB" "DarkGray"
    }

    Caixa-Vazia
    Write-Host "  +------------------------------------------------------+" -ForegroundColor DarkCyan
    Pausar
}


function Ver-RAM {
    Clear-Host; Header
    Secao-Titulo "MEMORIA RAM" "Cyan"
    Caixa-Vazia

    $os    = Get-CimInstance Win32_OperatingSystem
    $livre = [math]::Round($os.FreePhysicalMemory     / 1MB, 1)
    $total = [math]::Round($os.TotalVisibleMemorySize / 1MB, 1)
    $usado = [math]::Round($total - $livre, 1)
    $pct   = [math]::Round(($usado / $total) * 100)

    Caixa-Row "   Total  :  $total GB" "White"
    Caixa-Row "   Usado  :  $usado GB" "Yellow"
    Caixa-Row "   Livre  :  $livre GB" "Green"
    Caixa-Vazia

    Write-Host "  |  " -NoNewline -ForegroundColor DarkCyan
    BarraUso $pct 28

    Caixa-Vazia
    Write-Host "  +------------------------------------------------------+" -ForegroundColor DarkCyan
    Pausar
}

# ==========================================
# PROCESSOS I/O
# ==========================================

function Ver-ProcessosIO {
    Clear-Host; Header
    Secao-Titulo "TOP 10 -- PROCESSOS COM MAIOR LEITURA I/O" "Red"

    Write-Host "  |" -NoNewline -ForegroundColor DarkCyan
    Write-Host (" {0,3}  {1,-20}  {2,-7}  {3,-12}" -f " # ", "PROCESSO", "PID", "LEITURA (MB)") -NoNewline -ForegroundColor Yellow
    Write-Host " |" -ForegroundColor DarkCyan
    Caixa-Linha

    $procs = Get-Process | Sort-Object IOReadBytes -Descending | Select-Object -First 10 Name, Id, IOReadBytes
    $rank  = 1

    foreach ($p in $procs) {
        $mb  = [math]::Round($p.IOReadBytes / 1MB, 1)
        $cor = if ($rank -le 3) { "Red" } elseif ($rank -le 6) { "Yellow" } else { "DarkGray" }
        $nom = if ($p.Name.Length -gt 20) { $p.Name.Substring(0,17) + "..." } else { $p.Name }

        Write-Host "  |" -NoNewline -ForegroundColor DarkCyan
        Write-Host (" {0,3}  {1,-20}  {2,-7}  " -f $rank, $nom, $p.Id) -NoNewline -ForegroundColor White
        Write-Host ("{0,-12}" -f "$mb MB") -NoNewline -ForegroundColor $cor
        Write-Host " |" -ForegroundColor DarkCyan
        $rank++
    }

    Caixa-Linha
    Write-Host "  +------------------------------------------------------+" -ForegroundColor DarkCyan
    Pausar
}

# ==========================================
# INFO SISTEMA
# ==========================================

function Info-Sistema {
    Clear-Host; Header
    Secao-Titulo "INFORMACOES DO SISTEMA" "Green"
    Caixa-Vazia

    $os    = Get-CimInstance Win32_OperatingSystem
    $cpu   = (Get-CimInstance Win32_Processor | Select-Object -First 1).Name
    $up    = (Get-Date) - $os.LastBootUpTime
    $upStr = "{0}d {1}h {2}min" -f $up.Days, $up.Hours, $up.Minutes

    $linhas = @(
        @("  Sistema    ", $os.Caption,       "White"),
        @("  Versao     ", $os.Version,       "Cyan"),
        @("  Computador ", $env:COMPUTERNAME, "Yellow"),
        @("  Usuario    ", $env:USERNAME,     "Magenta"),
        @("  CPU        ", $cpu,              "White"),
        @("  Uptime     ", $upStr,            "Green")
    )

    foreach ($l in $linhas) {
        $key = $l[0]; $val = $l[1]
        if ($val.Length -gt 36) { $val = $val.Substring(0,33) + "..." }
        $content = $key + ": " + $val
        $pad = 52 - $content.Length; if ($pad -lt 0) { $pad = 0 }

        Write-Host "  |" -NoNewline -ForegroundColor DarkCyan
        Write-Host $key -NoNewline -ForegroundColor DarkGray
        Write-Host ": " -NoNewline -ForegroundColor DarkGray
        Write-Host ($val + (' ' * $pad)) -NoNewline -ForegroundColor $l[2]
        Write-Host "|" -ForegroundColor DarkCyan
    }

    Caixa-Vazia
    Write-Host "  +------------------------------------------------------+" -ForegroundColor DarkCyan
    Pausar
}

# ==========================================
# RELATORIO TXT
# ==========================================

function Relatorio-TXT {
    Clear-Host; Header
    Secao-Titulo "GERANDO RELATORIO TXT" "Yellow"
    Caixa-Vazia
    Caixa-Row "  Coletando dados do sistema..." "DarkGray"

    $data    = Get-Date -Format "yyyy-MM-dd_HH-mm"
    $arquivo = "Relatorio_IO_$data.txt"

    "============================================" | Out-File $arquivo
    "   RELATORIO DE SUBSISTEMAS DE E/S"          | Out-File $arquivo -Append
    "   Data: $(Get-Date)"                         | Out-File $arquivo -Append
    "   Computador: $env:COMPUTERNAME"             | Out-File $arquivo -Append
    "============================================" | Out-File $arquivo -Append
    "`n=== DISCOS ==="                             | Out-File $arquivo -Append
    Get-PhysicalDisk                               | Out-File $arquivo -Append
    "`n=== IMPRESSORAS ==="                        | Out-File $arquivo -Append
    try {
        $imp = @(Get-Printer -ErrorAction Stop)
        if ($imp.Count -eq 0) { "Nenhuma impressora." | Out-File $arquivo -Append }
        else { $imp | Out-File $arquivo -Append }
    } catch { "Erro ao listar impressoras." | Out-File $arquivo -Append }
    "`n=== USB ==="                                | Out-File $arquivo -Append
    Get-PnpDevice | Where-Object { $_.InstanceId -like "USB*" } | Out-File $arquivo -Append
    "`n=== TOP 10 PROCESSOS I/O ==="               | Out-File $arquivo -Append
    Get-Process | Sort-Object IOReadBytes -Descending |
        Select-Object -First 10 Name, Id, IOReadBytes | Out-File $arquivo -Append

    Caixa-Vazia
    Caixa-Row "  [OK] Salvo em: $arquivo" "Green"
    Caixa-Vazia
    Write-Host "  +------------------------------------------------------+" -ForegroundColor DarkCyan
    Pausar
}

# ==========================================
# RELATORIO CSV
# ==========================================

function Relatorio-CSV {
    Clear-Host; Header
    Secao-Titulo "EXPORTANDO CSV" "Cyan"
    Caixa-Vazia
    Caixa-Row "  Exportando para Discos.csv..." "DarkGray"

    Get-PhysicalDisk | Export-Csv "Discos.csv" -NoTypeInformation

    Caixa-Vazia
    Caixa-Row "  [OK] Arquivo criado: Discos.csv" "Green"
    Caixa-Vazia
    Write-Host "  +------------------------------------------------------+" -ForegroundColor DarkCyan
    Pausar
}

# ==========================================
# START
# ==========================================

Tela-Loading

do {
    Clear-Host
    Header

    Write-Host "  +--[ MENU PRINCIPAL ]----------------------------------+" -ForegroundColor DarkCyan
    Write-Host "  |                                                      |" -ForegroundColor DarkCyan
    Write-Host "  |   " -NoNewline -ForegroundColor DarkCyan
    Write-Host "DISPOSITIVOS                                      " -NoNewline -ForegroundColor Yellow
    Write-Host "|" -ForegroundColor DarkCyan
    Write-Host "  |    " -NoNewline -ForegroundColor DarkCyan
    Write-Host "[1]" -NoNewline -ForegroundColor Red
    Write-Host "  Discos Fisicos                               |" -ForegroundColor White
    Write-Host "  |    " -NoNewline -ForegroundColor DarkCyan
    Write-Host "[2]" -NoNewline -ForegroundColor Red
    Write-Host "  Dispositivos USB                             |" -ForegroundColor White
    Write-Host "  |    " -NoNewline -ForegroundColor DarkCyan
    Write-Host "[3]" -NoNewline -ForegroundColor Red
    Write-Host "  Impressoras                                  |" -ForegroundColor White
    Write-Host "  |    " -NoNewline -ForegroundColor DarkCyan
    Write-Host "[4]" -NoNewline -ForegroundColor Red
    Write-Host "  Espaco dos Discos                            |" -ForegroundColor White
    Write-Host "  |                                                      |" -ForegroundColor DarkCyan
    Write-Host "  |   " -NoNewline -ForegroundColor DarkCyan
    Write-Host "SISTEMA                                           " -NoNewline -ForegroundColor Cyan
    Write-Host "|" -ForegroundColor DarkCyan
    Write-Host "  |    " -NoNewline -ForegroundColor DarkCyan
    Write-Host "[5]" -NoNewline -ForegroundColor Green
    Write-Host "  Memoria RAM                                  |" -ForegroundColor White
    Write-Host "  |    " -NoNewline -ForegroundColor DarkCyan
    Write-Host "[6]" -NoNewline -ForegroundColor Green
    Write-Host "  Processos com Maior E/S                      |" -ForegroundColor White
    Write-Host "  |    " -NoNewline -ForegroundColor DarkCyan
    Write-Host "[7]" -NoNewline -ForegroundColor Green
    Write-Host "  Informacoes do Sistema                       |" -ForegroundColor White
    Write-Host "  |                                                      |" -ForegroundColor DarkCyan
    Write-Host "  |   " -NoNewline -ForegroundColor DarkCyan
    Write-Host "RELATORIOS                                        " -NoNewline -ForegroundColor Magenta
    Write-Host "|" -ForegroundColor DarkCyan
    Write-Host "  |    " -NoNewline -ForegroundColor DarkCyan
    Write-Host "[8]" -NoNewline -ForegroundColor Yellow
    Write-Host "  Gerar Relatorio TXT                          |" -ForegroundColor White
    Write-Host "  |    " -NoNewline -ForegroundColor DarkCyan
    Write-Host "[9]" -NoNewline -ForegroundColor Yellow
    Write-Host "  Exportar CSV                                 |" -ForegroundColor White
    Write-Host "  |                                                      |" -ForegroundColor DarkCyan
    Write-Host "  |    " -NoNewline -ForegroundColor DarkCyan
    Write-Host "[0]" -NoNewline -ForegroundColor Red
    Write-Host "  Sair                                         |" -ForegroundColor DarkGray
    Write-Host "  |                                                      |" -ForegroundColor DarkCyan
    Write-Host "  +------------------------------------------------------+" -ForegroundColor DarkCyan
    Write-Host ""
    Write-Host "  -> " -NoNewline -ForegroundColor Cyan
    $opcao = Read-Host

    switch ($opcao) {
        "1" { Ver-Discos }
        "2" { Ver-USB }
        "3" { Ver-Impressoras }
        "4" { Ver-EspacoDisco }
        "5" { Ver-RAM }
        "6" { Ver-ProcessosIO }
        "7" { Info-Sistema }
        "8" { Relatorio-TXT }
        "9" { Relatorio-CSV }
        "0" {
            Clear-Host
            Write-Host ""
            Write-Host "  .--------------------------------------------------." -ForegroundColor DarkCyan
            Write-Host "  |                                                  |" -ForegroundColor DarkCyan
            Write-Host "  |         Encerrando o monitor...                  |" -ForegroundColor DarkGray
            Write-Host "  |         Ate logo!  <3                            |" -ForegroundColor Green
            Write-Host "  |                                                  |" -ForegroundColor DarkCyan
            Write-Host "  '--------------------------------------------------'" -ForegroundColor DarkCyan
            Write-Host ""
        }
        default {
            Write-Host ""
            Write-Host "  (!) Opcao invalida. Tente novamente." -ForegroundColor Red
            Start-Sleep 2
        }
    }

} while ($opcao -ne "0")