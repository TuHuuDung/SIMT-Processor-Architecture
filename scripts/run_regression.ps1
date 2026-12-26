$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path -Parent $PSScriptRoot
$runDirectory = Join-Path ([System.IO.Path]::GetTempPath()) ("simt-regression-" + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $runDirectory | Out-Null

$baseLaneRtl = @(
    'src/rtl/alu/alu_8bit.v',
    'src/rtl/lane/simt_lane.v',
    'src/rtl/simt/simt_execution_unit.v'
)
$topRtl = $baseLaneRtl + @(
    'src/rtl/control/instruction_unit.v',
    'src/rtl/control/cycle_counter.v',
    'src/rtl/scoreboard/scoreboard.v',
    'src/rtl/scheduler/simple_scheduler.v',
    'src/rtl/scheduler/ready_scheduler.v',
    'src/rtl/top/simt_top.v'
)
$cases = @(
    @{ Name='alu'; Top='tb_alu_8bit'; Rtl=@('src/rtl/alu/alu_8bit.v'); Tb='testbench/unit/tb_alu_8bit.v' },
    @{ Name='lane'; Top='tb_simt_lane'; Rtl=@('src/rtl/alu/alu_8bit.v','src/rtl/lane/simt_lane.v'); Tb='testbench/unit/tb_simt_lane.v' },
    @{ Name='execution_unit'; Top='tb_simt_execution_unit'; Rtl=$baseLaneRtl; Tb='testbench/unit/tb_simt_execution_unit.v' },
    @{ Name='cycle_counter'; Top='tb_cycle_counter'; Rtl=@('src/rtl/control/cycle_counter.v'); Tb='testbench/unit/tb_cycle_counter.v' },
    @{ Name='instruction_unit'; Top='tb_instruction_unit'; Rtl=@('src/rtl/control/instruction_unit.v'); Tb='testbench/unit/tb_instruction_unit.v' },
    @{ Name='scoreboard'; Top='tb_scoreboard'; Rtl=@('src/rtl/scoreboard/scoreboard.v'); Tb='testbench/unit/tb_scoreboard.v' },
    @{ Name='simple_scheduler'; Top='tb_simple_scheduler'; Rtl=@('src/rtl/scheduler/simple_scheduler.v'); Tb='testbench/scheduler/tb_simple_scheduler.v' },
    @{ Name='ready_scheduler'; Top='tb_ready_scheduler'; Rtl=@('src/rtl/scheduler/ready_scheduler.v'); Tb='testbench/scheduler/tb_ready_scheduler.v' },
    @{ Name='simt_4lane'; Top='tb_simt_4lane'; Rtl=$baseLaneRtl; Tb='testbench/integration/tb_simt_4lane.v' },
    @{ Name='simt_top'; Top='tb_simt_top'; Rtl=$topRtl; Tb='testbench/integration/tb_simt_top.v' },
    @{ Name='scheduler_comparison'; Top='tb_scheduler_comparison'; Rtl=$topRtl; Tb='testbench/integration/tb_scheduler_comparison.v' }
)

$failures = 0
Push-Location $repoRoot
try {
    foreach ($case in $cases) {
        $outputFile = Join-Path $runDirectory ($case.Name + '.vvp')
        $compileArgs = @('-g2012','-s',$case.Top,'-o',$outputFile) + $case.Rtl + @($case.Tb)
        $compileOutput = & iverilog @compileArgs 2>&1
        if ($LASTEXITCODE -ne 0) {
            Write-Output ($case.Name + ': COMPILE FAIL')
            $compileOutput | ForEach-Object { Write-Output $_ }
            $failures++
            continue
        }

        $simulationOutput = & vvp $outputFile 2>&1
        $simulationFailed = $LASTEXITCODE -ne 0
        foreach ($line in $simulationOutput) {
            if ([string]$line -match '^(FAIL:|FATAL:|ERROR:)') {
                $simulationFailed = $true
            }
        }

        if ($simulationFailed) {
            Write-Output ($case.Name + ': FAIL')
            $simulationOutput | ForEach-Object { Write-Output $_ }
            $failures++
        } else {
            Write-Output ($case.Name + ': PASS')
        }
    }
} finally {
    Pop-Location
}

Write-Output ("Regression result: " + ($cases.Count - $failures) + '/' + $cases.Count + ' passed')
if ($failures -gt 0) { exit 1 }
