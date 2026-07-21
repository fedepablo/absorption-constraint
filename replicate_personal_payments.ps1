$ErrorActionPreference = 'Stop'

# Public microdata: Epoch AI / Ipsos KnowledgePanel, March 2026.
$sourceUrl = 'https://epoch.ai/data/ipsos_mar_2026_individual_level_data.csv'
$downloadPath = Join-Path ([System.IO.Path]::GetTempPath()) 'ipsos_mar_2026_individual_level_data.csv'
$expectedSourceSha256 = '5FD9B2CBB7D0236DADC9FBADD60E566DE6EF3ACE404F4165D2797D2F562751E8'
Invoke-WebRequest -UseBasicParsing $sourceUrl -OutFile $downloadPath
$actualSourceSha256 = (Get-FileHash -Algorithm SHA256 -LiteralPath $downloadPath).Hash.ToUpperInvariant()
if ($actualSourceSha256 -ne $expectedSourceSha256) {
    throw "Source data checksum mismatch. Expected $expectedSourceSha256 but received $actualSourceSha256. The upstream file may have changed; do not treat the resulting estimates as the archived version."
}

# Match the 18--64 population in Brynjolfsson et al. (2026) and remove claims
# of paid access to BZS3_7, the questionnaire's fictitious validation product.
$data = Import-Csv $downloadPath | Where-Object {
    [int]$_.ppage -ge 18 -and
    [int]$_.ppage -le 64 -and
    $_.BZS3_7 -notin @('1', '2')
}

$spendingServices = 1..6 # Six named real products; 7 is fictitious.
$accessServices = 1..6 + 8 # Access rates also include ``other''.
$population = 206.29e6
$consumerSurplus = 172.3e9
$z90 = 1.645

# Monthly codes: 1 zero/covered, 2 <30, 3 30--99, 6 100--299,
# 4 >=300, 5 unsure. Annual codes are documented in the questionnaire.
$maps = @{
    lower = @{
        monthly = @{'1'=0; '2'=0;  '3'=30;   '6'=100;   '4'=300; '5'=0}
        annual  = @{'1'=0; '2'=0;  '3'=100;  '4'=200;   '7'=300; '5'=1000; '6'=0}
        other   = @{'1'=0; '2'=0;  '3'=100;  '4'=200;   '5'=300; '6'=1000; '7'=0}
    }
    midpoint = @{
        monthly = @{'1'=0; '2'=15; '3'=64.5; '6'=199.5; '4'=300; '5'=0}
        annual  = @{'1'=0; '2'=50; '3'=149.5;'4'=249.5; '7'=649.5;'5'=1000; '6'=0}
        other   = @{'1'=0; '2'=50; '3'=149.5;'4'=249.5; '5'=649.5;'6'=1000; '7'=0}
    }
    upper = @{
        monthly = @{'1'=0; '2'=30; '3'=99;  '6'=299; '4'=300; '5'=0}
        annual  = @{'1'=0; '2'=100;'3'=199; '4'=299; '7'=999; '5'=1000; '6'=0}
        other   = @{'1'=0; '2'=100;'3'=199; '4'=299; '5'=999; '6'=1000; '7'=0}
    }
}

$weightSum = ($data | Measure-Object -Property Weights -Sum).Sum
$summary = @()

foreach ($scheme in @('lower', 'midpoint', 'upper')) {
    $observations = @()
    foreach ($row in $data) {
        $annualSpend = 0.0
        $hasOtherSchedule = $false

        foreach ($service in $spendingServices) {
            if ($row.("BZS3_$service") -ne '1') { continue }
            $schedule = $row.("BZS4_$service")
            if ($schedule -eq '1') {
                $annualSpend += 12 * [double]$maps[$scheme].monthly[$row.("BZS5a_$service")]
            }
            if ($schedule -eq '2') {
                $annualSpend += [double]$maps[$scheme].annual[$row.("BZS5b_$service")]
            }
            if ($schedule -in @('3', '4', '5')) { $hasOtherSchedule = $true }
        }

        # BZS5c asks for the aggregate across non-monthly/non-annual schedules.
        if ($hasOtherSchedule) {
            $annualSpend += [double]$maps[$scheme].other[$row.BZS5c]
        }
        $observations += [pscustomobject]@{y=$annualSpend; w=[double]$row.Weights}
    }

    $weightedTotal = ($observations | ForEach-Object {$_.w * $_.y} | Measure-Object -Sum).Sum
    $mean = $weightedTotal / $weightSum
    $n = $observations.Count
    $linearizedSS = ($observations | ForEach-Object {
        [math]::Pow($_.w * ($_.y - $mean), 2)
    } | Measure-Object -Sum).Sum
    # Epoch's Taylor-linearized estimator for its unclustered, unstratified design,
    # extended from a weighted proportion to the continuous spending outcome.
    $varianceMean = ($n / ($n - 1.0)) * $linearizedSS / [math]::Pow($weightSum, 2)
    $seMean = [math]::Sqrt($varianceMean)
    $revenue = $mean * $population
    $seRevenue = $population * $seMean
    $revenue90Low = [math]::Max(0.0, $revenue - $z90 * $seRevenue)
    $revenue90High = $revenue + $z90 * $seRevenue
    $paymentToValue = $revenue / ($revenue + $consumerSurplus)
    $paymentToValue90Low = $revenue90Low / ($revenue90Low + $consumerSurplus)
    $paymentToValue90High = $revenue90High / ($revenue90High + $consumerSurplus)

    $summary += [pscustomobject]@{
        Imputation = $scheme
        MeanAnnualDollars = [math]::Round($mean, 2)
        RevenueBillions = [math]::Round($revenue / 1e9, 2)
        RevenueSEBillions = [math]::Round($seRevenue / 1e9, 2)
        Revenue90LowBillions = [math]::Round($revenue90Low / 1e9, 2)
        Revenue90HighBillions = [math]::Round($revenue90High / 1e9, 2)
        PaymentToMeasuredValuePct = [math]::Round(100 * $paymentToValue, 2)
        Ratio90LowPct = [math]::Round(100 * $paymentToValue90Low, 2)
        Ratio90HighPct = [math]::Round(100 * $paymentToValue90High, 2)
        ArithmeticComplementPct = [math]::Round(100 * (1 - $paymentToValue), 2)
    }
}

$access = foreach ($row in $data) {
    $personal = $false
    $employer = $false
    foreach ($service in $accessServices) {
        if ($row.("BZS3_$service") -eq '1') { $personal = $true }
        if ($row.("BZS3_$service") -eq '2') { $employer = $true }
    }
    [pscustomobject]@{w=[double]$row.Weights; personal=$personal; employer=$employer}
}

$accessRates = [pscustomobject]@{
    N = $data.Count
    PersonalPct = [math]::Round(100 * (($access | Where-Object personal | Measure-Object w -Sum).Sum / $weightSum), 2)
    EmployerPct = [math]::Round(100 * (($access | Where-Object employer | Measure-Object w -Sum).Sum / $weightSum), 2)
    EitherPct = [math]::Round(100 * (($access | Where-Object {$_.personal -or $_.employer} | Measure-Object w -Sum).Sum / $weightSum), 2)
    OtherPersonalPct = [math]::Round(100 * (($data | Where-Object {$_.BZS3_8 -eq '1'} | Measure-Object Weights -Sum).Sum / $weightSum), 2)
}

$eitherRate = (($access | Where-Object {$_.personal -or $_.employer} | Measure-Object w -Sum).Sum / $weightSum)
$otherPersonalRate = (($data | Where-Object {$_.BZS3_8 -eq '1'} | Measure-Object Weights -Sum).Sum / $weightSum)
$sensitivities = foreach ($monthlyPrice in @(20, 40)) {
    $stressRevenue = $population * $eitherRate * 12 * $monthlyPrice
    [pscustomobject]@{
        Scenario = "One account per any-paid-access adult at `$$monthlyPrice/month"
        RevenueBillions = [math]::Round($stressRevenue / 1e9, 2)
        PaymentToMeasuredValuePct = [math]::Round(100 * $stressRevenue / ($stressRevenue + $consumerSurplus), 2)
    }
}
$otherTwentyRevenue = $population * $otherPersonalRate * 12 * 20

$accessRates | Format-List
$summary | Format-List
$sensitivities | Format-Table -AutoSize
"Illustrative added revenue if personally paying 'Other' respondents pay `$20/month: `$$([math]::Round($otherTwentyRevenue / 1e9, 2))bn"
