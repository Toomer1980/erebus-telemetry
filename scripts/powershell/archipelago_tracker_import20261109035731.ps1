$AssetDir   = "C:\Users\toome\Desktop\SovereignCore\Strategic_Assets\Archipelago_Tracking"
$MatrixPath = "$AssetDir\asset_matrix.json"
$LogPath    = "C:\Users\toome\Desktop\SovereignCore\Logs\archipelago_eval.log"

# Define initial target topologies for Oracle Systems LLC
$Targets = @(
    @{ AssetName="Exuma Cays Sector";     Isolation=0.85; ResourcePotential=0.72; SovereignIndex=0.60; BaseCost="TBD" },
    @{ AssetName="Fiji Dependency";       Isolation=0.95; ResourcePotential=0.88; SovereignIndex=0.75; BaseCost="TBD" },
    @{ AssetName="Bocas del Toro Chain";  Isolation=0.70; ResourcePotential=0.90; SovereignIndex=0.65; BaseCost="TBD" }
)

$Timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
$Evaluated = @()

foreach ($Target in $Targets) {
    # Calculate Phi-Resonance Asset Score (Weighted for self-replication & isolation)
    $RawScore = ($Target.Isolation * 1.618) + ($Target.ResourcePotential * 2.0) + $Target.SovereignIndex
    $Target | Add-Member -MemberType NoteProperty -Name "PhiScore" -Value [math]::Round($RawScore, 3)
    $Evaluated += $Target
}

# Sort by highest viability and write to the master matrix
$SortedAssets = $Evaluated | Sort-Object PhiScore -Descending
$SortedAssets | ConvertTo-Json -Depth 3 | Set-Content -Path $MatrixPath

# Log the top target
$TopAsset = $SortedAssets[0].AssetName
$TopScore = $SortedAssets[0].PhiScore
$EvalMessage = "[$Timestamp] [ARCHIPELAGO] Matrix updated. Primary Target Locked: $TopAsset (Phi-Score: $TopScore)"

$EvalMessage | Out-File -FilePath $LogPath -Append
Write-Host "[??] [ARCHIPELAGO] Database generated. Top asset isolated for acquisition modeling." -ForegroundColor Blue
Write-Host "      -> Target: $TopAsset" -ForegroundColor Blue
