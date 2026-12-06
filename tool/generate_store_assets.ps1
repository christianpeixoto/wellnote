$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing

$output = Join-Path (Get-Location) 'store_assets'
New-Item -ItemType Directory -Force -Path $output | Out-Null

$green = [System.Drawing.Color]::FromArgb(47, 105, 87)
$darkGreen = [System.Drawing.Color]::FromArgb(33, 79, 65)
$ink = [System.Drawing.Color]::FromArgb(23, 37, 31)
$muted = [System.Drawing.Color]::FromArgb(105, 119, 111)
$mint = [System.Drawing.Color]::FromArgb(220, 235, 227)
$background = [System.Drawing.Color]::FromArgb(245, 247, 244)
$line = [System.Drawing.Color]::FromArgb(231, 236, 232)
$white = [System.Drawing.Color]::White

function New-Canvas([int]$width, [int]$height, [System.Drawing.Color]$color) {
    $bitmap = New-Object System.Drawing.Bitmap($width, $height)
    $graphics = [System.Drawing.Graphics]::FromImage($bitmap)
    $graphics.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
    $graphics.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::AntiAliasGridFit
    $graphics.Clear($color)
    return @{ Bitmap = $bitmap; Graphics = $graphics }
}

function New-Brush([System.Drawing.Color]$color) {
    return New-Object System.Drawing.SolidBrush($color)
}

function Draw-Text($g, [string]$text, [float]$x, [float]$y, [float]$size, [System.Drawing.Color]$color, [bool]$bold = $false) {
    $style = [System.Drawing.FontStyle]::Regular
    if ($bold) { $style = [System.Drawing.FontStyle]::Bold }
    $font = New-Object System.Drawing.Font('Segoe UI', $size, $style, [System.Drawing.GraphicsUnit]::Pixel)
    $brush = New-Brush $color
    $g.DrawString($text, $font, $brush, $x, $y)
    $font.Dispose()
    $brush.Dispose()
}

function Draw-RoundRect($g, [float]$x, [float]$y, [float]$w, [float]$h, [float]$radius, [System.Drawing.Color]$fill, [System.Drawing.Color]$stroke = [System.Drawing.Color]::Transparent) {
    $path = New-Object System.Drawing.Drawing2D.GraphicsPath
    $diameter = $radius * 2
    $path.AddArc($x, $y, $diameter, $diameter, 180, 90)
    $path.AddArc($x + $w - $diameter, $y, $diameter, $diameter, 270, 90)
    $path.AddArc($x + $w - $diameter, $y + $h - $diameter, $diameter, $diameter, 0, 90)
    $path.AddArc($x, $y + $h - $diameter, $diameter, $diameter, 90, 90)
    $path.CloseFigure()
    $brush = New-Brush $fill
    $g.FillPath($brush, $path)
    if ($stroke.A -gt 0) {
        $pen = New-Object System.Drawing.Pen($stroke, 2)
        $g.DrawPath($pen, $path)
        $pen.Dispose()
    }
    $brush.Dispose()
    $path.Dispose()
}

function Draw-Line($g, [float]$x1, [float]$y1, [float]$x2, [float]$y2, [System.Drawing.Color]$color, [float]$width = 2) {
    $pen = New-Object System.Drawing.Pen($color, $width)
    $pen.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
    $pen.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
    $g.DrawLine($pen, $x1, $y1, $x2, $y2)
    $pen.Dispose()
}

function Draw-Circle($g, [float]$x, [float]$y, [float]$diameter, [System.Drawing.Color]$color) {
    $brush = New-Brush $color
    $g.FillEllipse($brush, $x, $y, $diameter, $diameter)
    $brush.Dispose()
}

function Save-Canvas($canvas, [string]$name) {
    $path = Join-Path $output $name
    $canvas.Bitmap.Save($path, [System.Drawing.Imaging.ImageFormat]::Png)
    $canvas.Graphics.Dispose()
    $canvas.Bitmap.Dispose()
    Write-Output "Created $path"
}

function Draw-Chart($g, [float]$x, [float]$y, [float]$w, [float]$h, [bool]$labels = $true) {
    foreach ($fraction in @(0.18, 0.5, 0.82)) {
        $gy = $y + $h * $fraction
        Draw-Line $g $x $gy ($x + $w) $gy $line 2
    }
    $points = @(
        [System.Drawing.PointF]::new($x + 4, $y + $h * 0.55),
        [System.Drawing.PointF]::new($x + $w * 0.5, $y + $h * 0.25),
        [System.Drawing.PointF]::new($x + $w - 4, $y + $h * 0.4)
    )
    $pen = New-Object System.Drawing.Pen($green, 7)
    $pen.LineJoin = [System.Drawing.Drawing2D.LineJoin]::Round
    $pen.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
    $pen.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
    $g.DrawLines($pen, $points)
    $pen.Dispose()
    foreach ($point in $points) {
        Draw-Circle $g ($point.X - 8) ($point.Y - 8) 16 $white
        Draw-Circle $g ($point.X - 5) ($point.Y - 5) 10 $green
    }
    if ($labels) {
        Draw-Text $g 'AUG' $x ($y + $h + 18) 17 $muted $false
        Draw-Text $g 'OCT' ($x + $w * 0.45) ($y + $h + 18) 17 $muted $false
        Draw-Text $g 'DEC' ($x + $w - 52) ($y + $h + 18) 17 $muted $false
    }
}

function Draw-Header($g, [string]$title) {
    Draw-Text $g '9:41' 54 28 26 $ink $true
    Draw-Text $g 'LTE  100%' 916 28 18 $ink $true
    Draw-Text $g $title 54 96 42 $ink $true
    Draw-Text $g 'Demo profile  |  Saved on phone' 56 153 20 $muted $false
    Draw-RoundRect $g 880 96 72 64 22 $white $line
    Draw-Line $g 915 140 915 113 $green 4
    Draw-Line $g 904 125 915 113 $green 4
    Draw-Line $g 926 125 915 113 $green 4
    Draw-Line $g 900 145 930 145 $green 4
    Draw-Circle $g 976 112 8 $muted
    Draw-Circle $g 976 130 8 $muted
    Draw-Circle $g 976 148 8 $muted
    Draw-Line $g 0 190 1080 190 $line 2
}

function Draw-Nav($g, [int]$selected) {
    $top = 1740
    $navColor = [System.Drawing.Color]::FromArgb(250, 251, 249)
    $brush = New-Brush $navColor
    $g.FillRectangle($brush, 0, $top, 1080, 180)
    $brush.Dispose()
    Draw-Line $g 0 $top 1080 $top $line 2
    $labels = @('Overview', 'Lab results', 'Trends', 'Visit summary')
    $cx = @(135, 405, 675, 945)
    for ($i = 0; $i -lt 4; $i++) {
        $color = $muted
        if ($i -eq $selected) {
            $color = $green
            Draw-RoundRect $g ($cx[$i] - 58) 1760 116 54 25 $mint
        }
        switch ($i) {
            0 {
                Draw-RoundRect $g ($cx[$i] - 17) 1773 34 31 7 $color
                Draw-Line $g ($cx[$i] - 7) 1781 ($cx[$i] - 7) 1797 $white 3
                Draw-Line $g ($cx[$i] + 7) 1781 ($cx[$i] + 7) 1797 $white 3
            }
            1 {
                Draw-Circle $g ($cx[$i] - 15) 1772 30 $color
                Draw-Circle $g ($cx[$i] - 7) 1780 14 $navColor
                Draw-Line $g ($cx[$i] - 11) 1807 ($cx[$i] + 12) 1807 $color 4
            }
            2 {
                Draw-Line $g ($cx[$i] - 17) 1804 ($cx[$i] - 3) 1790 $color 4
                Draw-Line $g ($cx[$i] - 3) 1790 ($cx[$i] + 6) 1797 $color 4
                Draw-Line $g ($cx[$i] + 6) 1797 ($cx[$i] + 19) 1778 $color 4
            }
            3 {
                Draw-RoundRect $g ($cx[$i] - 15) 1771 30 37 5 $color
                Draw-Line $g ($cx[$i] - 7) 1782 ($cx[$i] + 8) 1782 $white 3
                Draw-Line $g ($cx[$i] - 7) 1791 ($cx[$i] + 8) 1791 $white 3
            }
        }
        Draw-Text $g $labels[$i] ($cx[$i] - 68) 1824 16 $color ($i -eq $selected)
    }
}

function Draw-Base($title, [int]$selected) {
    $canvas = New-Canvas 1080 1920 $background
    Draw-Header $canvas.Graphics $title
    Draw-Nav $canvas.Graphics $selected
    return $canvas
}

function Draw-ResultCard($g, [float]$y, [string]$name, [string]$value, [string]$date, [string]$unit) {
    Draw-RoundRect $g 46 $y 988 155 26 $white $line
    Draw-Text $g $name 76 ($y + 22) 28 $ink $true
    Draw-Text $g $date 76 ($y + 70) 20 $muted $false
    Draw-Text $g $value 745 ($y + 24) 34 $green $true
    Draw-Text $g $unit 870 ($y + 35) 18 $muted $false
}

# Store icon
$icon = New-Canvas 512 512 $green
$g = $icon.Graphics
$rect = New-Object System.Drawing.Rectangle(0, 0, 512, 512)
$gradient = New-Object System.Drawing.Drawing2D.LinearGradientBrush($rect, $green, $darkGreen, 45)
$g.FillRectangle($gradient, $rect)
$gradient.Dispose()
Draw-Circle $g 344 -28 236 ([System.Drawing.Color]::FromArgb(35, 255, 255, 255))
Draw-RoundRect $g 112 80 288 352 50 ([System.Drawing.Color]::FromArgb(249, 252, 250))
Draw-Line $g 154 248 358 248 $line 3
Draw-Line $g 154 300 358 300 $line 3
Draw-Line $g 154 352 358 352 $line 3
Draw-Line $g 164 342 254 296 $green 15
Draw-Line $g 254 296 322 280 $green 15
Draw-Line $g 322 280 368 216 $green 15
foreach ($p in @(@(164,342), @(254,296), @(322,280), @(368,216))) {
    Draw-Circle $g ($p[0] - 11) ($p[1] - 11) 22 $green
    Draw-Circle $g ($p[0] - 4) ($p[1] - 4) 8 $white
}
Save-Canvas $icon 'app-icon-512.png'

# Feature graphic
$feature = New-Canvas 1024 500 $darkGreen
$g = $feature.Graphics
$rect = New-Object System.Drawing.Rectangle(0, 0, 1024, 500)
$gradient = New-Object System.Drawing.Drawing2D.LinearGradientBrush($rect, [System.Drawing.Color]::FromArgb(20, 40, 32), $green, 0)
$g.FillRectangle($gradient, $rect)
$gradient.Dispose()
Draw-Text $g 'Wellnote' 64 82 54 $white $true
Draw-Text $g 'Lab results, organized over time.' 68 174 28 ([System.Drawing.Color]::FromArgb(233, 242, 237)) $true
Draw-Text $g 'Profiles  |  Trends  |  Visit summaries' 68 222 21 ([System.Drawing.Color]::FromArgb(208, 226, 216)) $false
Draw-Text $g 'OFFLINE  |  ENCRYPTED ON YOUR DEVICE' 68 368 16 ([System.Drawing.Color]::FromArgb(193, 216, 204)) $true
Draw-RoundRect $g 545 42 425 410 28 $white
Draw-Text $g 'Your trends' 578 75 21 $ink $true
Draw-Text $g 'Demo profile' 578 109 15 $muted $false
Draw-Text $g 'Glucose' 578 173 17 $muted $false
Draw-Text $g '92' 578 200 44 $ink $true
Draw-Text $g 'mg/dL' 655 220 16 $muted $false
Draw-Chart $g 578 275 350 100 $false
Draw-Text $g 'AUG' 578 395 12 $muted $false
Draw-Text $g 'OCT' 730 395 12 $muted $false
Draw-Text $g 'DEC' 884 395 12 $muted $false
Save-Canvas $feature 'feature-graphic-1024x500.png'

# Overview screenshot
$screen = Draw-Base 'Overview' 0
$g = $screen.Graphics
Draw-RoundRect $g 46 220 275 42 20 $mint
Draw-Text $g 'FICTIONAL DEMO DATA' 66 229 17 $green $true
Draw-Text $g 'A clearer picture over time.' 52 284 37 $ink $true
Draw-Text $g 'Keep results together from different labs,' 54 337 22 $muted $false
Draw-Text $g 'and bring them to your next appointment.' 54 367 22 $muted $false
foreach ($item in @(@(46, '6', 'Results'), @(380, '4', 'Test types'), @(714, 'Dec 1', 'Latest'))) {
    Draw-RoundRect $g $item[0] 430 316 186 24 $white $line
    Draw-Text $g $item[1] ($item[0] + 22) 474 34 $ink $true
    Draw-Text $g $item[2] ($item[0] + 22) 532 19 $muted $false
}
Draw-Text $g 'Your trends' 50 655 28 $ink $true
Draw-Text $g 'Numeric results - same unit' 52 692 18 $muted $false
Draw-RoundRect $g 46 731 988 420 24 $white $line
Draw-Text $g 'Glucose - mg/dL' 78 761 24 $ink $true
Draw-Text $g '92' 78 802 46 $green $true
Draw-Chart $g 300 810 660 220
Draw-Text $g 'Fictional example values' 78 1086 17 $muted $false
Draw-Text $g 'Recent results' 50 1190 28 $ink $true
Draw-Text $g 'As entered' 52 1228 18 $muted $false
Draw-ResultCard $g 1268 'Glucose' '92' 'DEC 01, 2025' 'mg/dL'
Draw-ResultCard $g 1438 'HbA1c' '5.4' 'DEC 01, 2025' '%'
Draw-Text $g 'Preview uses fictional sample values.' 54 1638 17 $muted $false
Draw-Nav $g 0
Save-Canvas $screen 'screenshot-01-overview.png'

# Results screenshot
$screen = Draw-Base 'Lab results' 1
$g = $screen.Graphics
Draw-RoundRect $g 46 224 988 76 18 $white $line
Draw-Circle $g 76 247 26 $muted
Draw-Circle $g 83 254 12 $white
Draw-Line $g 101 273 114 286 $muted 4
Draw-Text $g 'Search results' 128 244 21 $muted $false
Draw-RoundRect $g 764 322 270 58 20 $white $line
Draw-Text $g 'Import CSV' 805 337 20 $green $true
Draw-Text $g '6 results' 54 405 18 $muted $true
Draw-ResultCard $g 450 'Glucose' '92' 'DEC 01, 2025' 'mg/dL'
Draw-ResultCard $g 622 'HbA1c' '5.4' 'DEC 01, 2025' '%'
Draw-ResultCard $g 794 'LDL cholesterol' '110' 'NOV 20, 2025' 'mg/dL'
Draw-ResultCard $g 966 'Glucose' '95' 'OCT 12, 2025' 'mg/dL'
Draw-ResultCard $g 1138 'Vitamin D' '32' 'OCT 03, 2025' 'ng/mL'
Draw-ResultCard $g 1310 'Glucose' '89' 'AUG 18, 2025' 'mg/dL'
Draw-Text $g 'Results are shown as entered.' 54 1480 18 $muted $false
Draw-Text $g 'Example values are fictional.' 54 1512 18 $muted $false
Draw-RoundRect $g 828 1540 210 88 44 $green
Draw-Circle $g 870 1571 26 $white
Draw-Line $g 883 1571 883 1597 $green 4
Draw-Line $g 870 1584 896 1584 $green 4
Draw-Text $g 'Add result' 914 1567 20 $white $true
Save-Canvas $screen 'screenshot-02-results.png'

# Trends screenshot
$screen = Draw-Base 'Trends' 2
$g = $screen.Graphics
Draw-Text $g 'Compare your recorded values' 54 232 24 $ink $true
Draw-Text $g 'over time.' 54 267 24 $ink $true
Draw-RoundRect $g 46 326 988 88 18 $white $line
Draw-Text $g 'Test and unit' 74 339 16 $muted $false
Draw-Text $g 'Glucose - mg/dL' 74 365 23 $ink $true
Draw-Text $g 'v' 966 353 28 $green $true
Draw-RoundRect $g 46 438 988 732 24 $white $line
Draw-Text $g 'Glucose - mg/dL' 82 474 28 $ink $true
Draw-Text $g '3 results  |  Aug 18 - Dec 1, 2025' 84 518 19 $muted $false
Draw-Text $g '100' 78 616 18 $muted $false
Draw-Text $g '90' 78 740 18 $muted $false
Draw-Text $g '80' 78 864 18 $muted $false
Draw-Chart $g 174 600 770 370 $false
Draw-Text $g 'AUG 18' 165 1004 17 $muted $false
Draw-Text $g 'OCT 12' 490 1004 17 $muted $false
Draw-Text $g 'DEC 01' 842 1004 17 $muted $false
Draw-Text $g 'Recorded values only - not medical advice.' 82 1098 17 $muted $false
Draw-RoundRect $g 46 1202 988 208 24 $mint
Draw-Text $g 'Your results, over time' 78 1237 23 $green $true
Draw-Text $g 'Trends show values you have recorded. Reference' 78 1282 18 $ink $false
Draw-Text $g 'ranges and interpretation can vary. Discuss results' 78 1313 18 $ink $false
Draw-Text $g 'with your clinician.' 78 1344 18 $ink $false
Save-Canvas $screen 'screenshot-03-trends.png'

# Visit summary screenshot
$screen = Draw-Base 'Visit summary' 3
$g = $screen.Graphics
Draw-Text $g 'Bring your results together for' 54 228 22 $muted $false
Draw-Text $g 'your next appointment.' 54 261 22 $muted $false
Draw-RoundRect $g 46 316 988 240 24 $white $line
Draw-Text $g 'Health visit summary' 80 346 28 $ink $true
Draw-Text $g '6 results  |  Prepared Dec 2, 2025' 82 392 18 $muted $false
Draw-RoundRect $g 78 438 284 72 20 $white $line
Draw-Text $g 'Copy summary' 103 459 19 $green $true
Draw-RoundRect $g 380 438 272 72 20 $white $line
Draw-Text $g 'Export to PDF' 405 459 19 $green $true
Draw-Text $g 'Results are grouped by exam' 54 588 19 $muted $false
Draw-RoundRect $g 46 632 988 322 24 $white $line
Draw-Text $g 'Glucose' 80 662 26 $ink $true
Draw-Text $g 'DEC 01, 2025' 80 710 18 $muted $false
Draw-Text $g '92 mg/dL' 805 710 20 $ink $true
Draw-Line $g 80 753 1000 753 $line 2
Draw-Text $g 'OCT 12, 2025' 80 777 18 $muted $false
Draw-Text $g '95 mg/dL' 805 777 20 $ink $true
Draw-Line $g 80 820 1000 820 $line 2
Draw-Text $g 'AUG 18, 2025' 80 840 18 $muted $false
Draw-Text $g '89 mg/dL' 805 840 20 $ink $true
Draw-Chart $g 85 875 880 48 $false
Draw-RoundRect $g 46 972 988 164 24 $white $line
Draw-Text $g 'HbA1c' 80 1000 26 $ink $true
Draw-Text $g 'DEC 01, 2025' 80 1049 18 $muted $false
Draw-Text $g '5.4 %' 850 1049 20 $ink $true
Draw-RoundRect $g 46 1152 988 164 24 $white $line
Draw-Text $g 'LDL cholesterol' 80 1180 26 $ink $true
Draw-Text $g 'NOV 20, 2025' 80 1229 18 $muted $false
Draw-Text $g '110 mg/dL' 825 1229 20 $ink $true
Draw-RoundRect $g 46 1332 988 164 24 $white $line
Draw-Text $g 'Vitamin D' 80 1360 26 $ink $true
Draw-Text $g 'OCT 03, 2025' 80 1409 18 $muted $false
Draw-Text $g '32 ng/mL' 825 1409 20 $ink $true
Draw-Text $g 'Fictional sample data. Check original reports' 54 1520 17 $muted $false
Draw-Text $g 'and discuss results with your clinician.' 54 1550 17 $muted $false
Save-Canvas $screen 'screenshot-04-visit-summary.png'
