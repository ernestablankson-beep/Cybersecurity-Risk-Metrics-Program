# build-workbook.ps1
# ---------------------------------------------------------------------------
# Generates templates/metrics-workbook.xlsx from inline data definitions.
# The workbook ships eight sheets: README, Risk Appetite, Catalog, Scorecard,
# KPI Tracker, Heatmap, Risk Register, Changelog.
#
# No external dependencies -- pure PowerShell + .NET System.IO.Compression.
# Re-run after editing the data sections to regenerate the workbook.
# ---------------------------------------------------------------------------

[CmdletBinding()]
param(
    [string]$OutPath = (Join-Path $PSScriptRoot 'metrics-workbook.xlsx')
)

$ErrorActionPreference = 'Stop'

Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

# ---------- helpers ----------

function ConvertTo-ExcelCol([int]$n) {
    $r = ''
    while ($n -gt 0) {
        $n--
        $r = [char](65 + ($n % 26)) + $r
        $n = [Math]::Floor($n / 26)
    }
    return $r
}

function XmlEsc([string]$s) {
    if ($null -eq $s) { return '' }
    return $s.Replace('&','&amp;').Replace('<','&lt;').Replace('>','&gt;').Replace('"','&quot;').Replace("'",'&apos;')
}

$Script:SST = [System.Collections.Generic.List[string]]::new()
$Script:SSTIndex = @{}
function Add-SharedString([string]$s) {
    if ($null -eq $s) { $s = '' }
    if ($Script:SSTIndex.ContainsKey($s)) { return $Script:SSTIndex[$s] }
    $i = $Script:SST.Count
    $Script:SST.Add($s)
    $Script:SSTIndex[$s] = $i
    return $i
}

# Build a single <c .../> cell.  t = data type, sIdx = style index (0 = default).
# v can be a string (shared string lookup) or a number; type drives interpretation.
function Cell {
    param(
        [string]$Coord,            # e.g. A1
        $Value,                    # string or number
        [int]$Style = 0,
        [ValidateSet('s','n','inlineStr','bool')] [string]$Type = 's'
    )
    if ($null -eq $Value -or $Value -eq '') {
        if ($Style -eq 0) { return "<c r=`"$Coord`"/>" }
        return "<c r=`"$Coord`" s=`"$Style`"/>"
    }
    if ($Type -eq 's') {
        $idx = Add-SharedString -s ([string]$Value)
        return "<c r=`"$Coord`" s=`"$Style`" t=`"s`"><v>$idx</v></c>"
    } elseif ($Type -eq 'n') {
        return "<c r=`"$Coord`" s=`"$Style`"><v>$Value</v></c>"
    } elseif ($Type -eq 'inlineStr') {
        return "<c r=`"$Coord`" s=`"$Style`" t=`"inlineStr`"><is><t>$(XmlEsc $Value)</t></is></c>"
    } elseif ($Type -eq 'bool') {
        $bv = if ([bool]$Value) { 1 } else { 0 }
        return "<c r=`"$Coord`" s=`"$Style`" t=`"b`"><v>$bv</v></c>"
    }
}

# Render a row of cells, where $cells is an array of @{V=...; S=...; T=...}
function Row {
    param([int]$RowNum, [array]$Cells, [double]$Height = 0)
    $sb = [System.Text.StringBuilder]::new()
    $ht = if ($Height -gt 0) { " ht=`"$Height`" customHeight=`"1`"" } else { '' }
    [void]$sb.Append("<row r=`"$RowNum`"$ht>")
    for ($i = 0; $i -lt $Cells.Count; $i++) {
        $col = ConvertTo-ExcelCol ($i + 1)
        $c = $Cells[$i]
        if ($null -eq $c) { continue }
        $t = if ($c.T) { $c.T } else { 's' }
        $s = if ($c.S) { [int]$c.S } else { 0 }
        [void]$sb.Append( (Cell -Coord "$col$RowNum" -Value $c.V -Style $s -Type $t) )
    }
    [void]$sb.Append('</row>')
    return $sb.ToString()
}

# ---------- styles ----------
# fonts:  0 default, 1 bold, 2 bold-white, 3 small-muted, 4 bold-large, 5 bold-italic
# fills:  0 none, 1 gray125, 2 green-soft, 3 amber-soft, 4 red-soft, 5 critical-soft,
#         6 header-dark, 7 hm-low-1, 8 hm-low-2, 9 hm-med-1, 10 hm-med-2, 11 hm-high-1,
#         12 hm-high-2, 13 hm-vhigh, 14 hm-crit, 15 panel-bg, 16 blue-header
# borders: 0 none, 1 thin all
# cellXfs (style indexes used in sheets):
#   0 default
#   1 header  (bold-white on dark, thin border, wrapText, center)
#   2 header-blue
#   3 thin-bordered (default font)
#   4 green band   (default font, green fill, border, center-align)
#   5 amber band
#   6 red band
#   7 critical band
#   8 thin-bordered + bold (sub-headers)
#   9 percent format (0.0%) with border
#  10 integer (0) with border
#  11 wrap-text with border (long descriptions)
#  12 thin-bordered + italic (notes)
#  13 thin-bordered + bold-italic
#  14 panel bg (alt row stripe)
#  15 hm-low-1 (heatmap, lightest green)
#  16 hm-low-2
#  17 hm-med-1
#  18 hm-med-2
#  19 hm-high-1
#  20 hm-high-2
#  21 hm-vhigh
#  22 hm-crit
#  23 risk-marker (white text on dark, bold, centered)
#  24 right-align bordered
#  25 center-align bordered
#  26 small-muted with border
#  27 hyperlink-blue (bold blue, no fill, border)

$STYLES_XML = @'
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<styleSheet xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main">
<numFmts count="3">
<numFmt numFmtId="164" formatCode="0.0%"/>
<numFmt numFmtId="165" formatCode="0"/>
<numFmt numFmtId="166" formatCode="#,##0"/>
</numFmts>
<fonts count="6">
<font><sz val="11"/><name val="Calibri"/><family val="2"/></font>
<font><b/><sz val="11"/><name val="Calibri"/><family val="2"/></font>
<font><b/><sz val="11"/><color rgb="FFFFFFFF"/><name val="Calibri"/><family val="2"/></font>
<font><sz val="10"/><color rgb="FF64748B"/><name val="Calibri"/><family val="2"/></font>
<font><b/><sz val="16"/><color rgb="FF0F172A"/><name val="Calibri"/><family val="2"/></font>
<font><b/><i/><sz val="11"/><name val="Calibri"/><family val="2"/></font>
</fonts>
<fills count="17">
<fill><patternFill patternType="none"/></fill>
<fill><patternFill patternType="gray125"/></fill>
<fill><patternFill patternType="solid"><fgColor rgb="FFDCFCE7"/></patternFill></fill>
<fill><patternFill patternType="solid"><fgColor rgb="FFFEF3C7"/></patternFill></fill>
<fill><patternFill patternType="solid"><fgColor rgb="FFFEE2E2"/></patternFill></fill>
<fill><patternFill patternType="solid"><fgColor rgb="FFFECACA"/></patternFill></fill>
<fill><patternFill patternType="solid"><fgColor rgb="FF1E293B"/></patternFill></fill>
<fill><patternFill patternType="solid"><fgColor rgb="FF86EFAC"/></patternFill></fill>
<fill><patternFill patternType="solid"><fgColor rgb="FFBBF7D0"/></patternFill></fill>
<fill><patternFill patternType="solid"><fgColor rgb="FFD9F99D"/></patternFill></fill>
<fill><patternFill patternType="solid"><fgColor rgb="FFFDE68A"/></patternFill></fill>
<fill><patternFill patternType="solid"><fgColor rgb="FFFBBF24"/></patternFill></fill>
<fill><patternFill patternType="solid"><fgColor rgb="FFF97316"/></patternFill></fill>
<fill><patternFill patternType="solid"><fgColor rgb="FFB91C1C"/></patternFill></fill>
<fill><patternFill patternType="solid"><fgColor rgb="FF7F1D1D"/></patternFill></fill>
<fill><patternFill patternType="solid"><fgColor rgb="FFF8FAFC"/></patternFill></fill>
<fill><patternFill patternType="solid"><fgColor rgb="FF2563EB"/></patternFill></fill>
</fills>
<borders count="2">
<border/>
<border>
<left style="thin"><color rgb="FFD1D5DB"/></left>
<right style="thin"><color rgb="FFD1D5DB"/></right>
<top style="thin"><color rgb="FFD1D5DB"/></top>
<bottom style="thin"><color rgb="FFD1D5DB"/></bottom>
</border>
</borders>
<cellStyleXfs count="1">
<xf numFmtId="0" fontId="0" fillId="0" borderId="0"/>
</cellStyleXfs>
<cellXfs count="28">
<xf numFmtId="0" fontId="0" fillId="0" borderId="0" xfId="0"/>
<xf numFmtId="0" fontId="2" fillId="6" borderId="1" xfId="0" applyFont="1" applyFill="1" applyBorder="1" applyAlignment="1"><alignment horizontal="left" vertical="center" wrapText="1"/></xf>
<xf numFmtId="0" fontId="2" fillId="16" borderId="1" xfId="0" applyFont="1" applyFill="1" applyBorder="1" applyAlignment="1"><alignment horizontal="left" vertical="center" wrapText="1"/></xf>
<xf numFmtId="0" fontId="0" fillId="0" borderId="1" xfId="0" applyBorder="1" applyAlignment="1"><alignment vertical="top" wrapText="1"/></xf>
<xf numFmtId="0" fontId="1" fillId="2" borderId="1" xfId="0" applyFont="1" applyFill="1" applyBorder="1" applyAlignment="1"><alignment horizontal="center" vertical="center"/></xf>
<xf numFmtId="0" fontId="1" fillId="3" borderId="1" xfId="0" applyFont="1" applyFill="1" applyBorder="1" applyAlignment="1"><alignment horizontal="center" vertical="center"/></xf>
<xf numFmtId="0" fontId="1" fillId="4" borderId="1" xfId="0" applyFont="1" applyFill="1" applyBorder="1" applyAlignment="1"><alignment horizontal="center" vertical="center"/></xf>
<xf numFmtId="0" fontId="2" fillId="5" borderId="1" xfId="0" applyFont="1" applyFill="1" applyBorder="1" applyAlignment="1"><alignment horizontal="center" vertical="center"/></xf>
<xf numFmtId="0" fontId="1" fillId="0" borderId="1" xfId="0" applyFont="1" applyBorder="1" applyAlignment="1"><alignment vertical="top" wrapText="1"/></xf>
<xf numFmtId="164" fontId="0" fillId="0" borderId="1" xfId="0" applyNumberFormat="1" applyBorder="1" applyAlignment="1"><alignment horizontal="right" vertical="center"/></xf>
<xf numFmtId="165" fontId="0" fillId="0" borderId="1" xfId="0" applyNumberFormat="1" applyBorder="1" applyAlignment="1"><alignment horizontal="right" vertical="center"/></xf>
<xf numFmtId="0" fontId="0" fillId="0" borderId="1" xfId="0" applyBorder="1" applyAlignment="1"><alignment vertical="top" wrapText="1"/></xf>
<xf numFmtId="0" fontId="3" fillId="0" borderId="1" xfId="0" applyFont="1" applyBorder="1" applyAlignment="1"><alignment vertical="top" wrapText="1"/></xf>
<xf numFmtId="0" fontId="5" fillId="0" borderId="1" xfId="0" applyFont="1" applyBorder="1" applyAlignment="1"><alignment vertical="top" wrapText="1"/></xf>
<xf numFmtId="0" fontId="0" fillId="15" borderId="1" xfId="0" applyFill="1" applyBorder="1" applyAlignment="1"><alignment vertical="top" wrapText="1"/></xf>
<xf numFmtId="0" fontId="0" fillId="7" borderId="1" xfId="0" applyFill="1" applyBorder="1" applyAlignment="1"><alignment horizontal="center" vertical="center"/></xf>
<xf numFmtId="0" fontId="0" fillId="8" borderId="1" xfId="0" applyFill="1" applyBorder="1" applyAlignment="1"><alignment horizontal="center" vertical="center"/></xf>
<xf numFmtId="0" fontId="0" fillId="9" borderId="1" xfId="0" applyFill="1" applyBorder="1" applyAlignment="1"><alignment horizontal="center" vertical="center"/></xf>
<xf numFmtId="0" fontId="0" fillId="10" borderId="1" xfId="0" applyFill="1" applyBorder="1" applyAlignment="1"><alignment horizontal="center" vertical="center"/></xf>
<xf numFmtId="0" fontId="0" fillId="11" borderId="1" xfId="0" applyFill="1" applyBorder="1" applyAlignment="1"><alignment horizontal="center" vertical="center"/></xf>
<xf numFmtId="0" fontId="0" fillId="12" borderId="1" xfId="0" applyFill="1" applyBorder="1" applyAlignment="1"><alignment horizontal="center" vertical="center"/></xf>
<xf numFmtId="0" fontId="2" fillId="13" borderId="1" xfId="0" applyFont="1" applyFill="1" applyBorder="1" applyAlignment="1"><alignment horizontal="center" vertical="center"/></xf>
<xf numFmtId="0" fontId="2" fillId="14" borderId="1" xfId="0" applyFont="1" applyFill="1" applyBorder="1" applyAlignment="1"><alignment horizontal="center" vertical="center"/></xf>
<xf numFmtId="0" fontId="2" fillId="6" borderId="1" xfId="0" applyFont="1" applyFill="1" applyBorder="1" applyAlignment="1"><alignment horizontal="center" vertical="center"/></xf>
<xf numFmtId="0" fontId="0" fillId="0" borderId="1" xfId="0" applyBorder="1" applyAlignment="1"><alignment horizontal="right" vertical="center"/></xf>
<xf numFmtId="0" fontId="0" fillId="0" borderId="1" xfId="0" applyBorder="1" applyAlignment="1"><alignment horizontal="center" vertical="center"/></xf>
<xf numFmtId="0" fontId="3" fillId="0" borderId="0" xfId="0" applyFont="1" applyAlignment="1"><alignment vertical="top" wrapText="1"/></xf>
<xf numFmtId="0" fontId="4" fillId="0" borderId="0" xfId="0" applyFont="1" applyAlignment="1"><alignment vertical="center"/></xf>
</cellXfs>
<cellStyles count="1">
<cellStyle name="Normal" xfId="0" builtinId="0"/>
</cellStyles>
</styleSheet>
'@

# ---------- sheet builders ----------

function Build-Sheet {
    param(
        [string]$Title,
        [string]$ColsXml,            # <cols>...</cols>
        [string]$Rows,               # concatenated <row>...</row>
        [string]$FreezeRows = '1',
        [string]$Merges = '',
        [int]$TabSelected = 0
    )
    $sel = if ($TabSelected -eq 1) { ' tabSelected="1"' } else { '' }
    $pane = if ([int]$FreezeRows -gt 0) {
        "<pane ySplit=`"$FreezeRows`" topLeftCell=`"A$([int]$FreezeRows+1)`" activePane=`"bottomLeft`" state=`"frozen`"/>"
    } else { '' }
    $mergeXml = if ($Merges) { "<mergeCells count=`"$($Merges.Split('|').Count)`">" +
        (($Merges.Split('|') | ForEach-Object { "<mergeCell ref=`"$_`"/>" }) -join '') + '</mergeCells>' } else { '' }
    return @"
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<worksheet xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main" xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships">
<sheetViews><sheetView$sel workbookViewId="0">$pane</sheetView></sheetViews>
<sheetFormatPr defaultRowHeight="16"/>
$ColsXml
<sheetData>
$Rows
</sheetData>
$mergeXml
<pageMargins left="0.5" right="0.5" top="0.5" bottom="0.5" header="0.3" footer="0.3"/>
</worksheet>
"@
}

# ===================================================================
# SHEET 1 -- README
# ===================================================================
$readme_rows = @()
$readme_rows += Row 1 @(@{V='Cybersecurity Risk Metrics Program -- Metrics Workbook'; S=27}) 28
$readme_rows += Row 2 @(@{V='Version 1.0.0 | Generated 2026-05-25'; S=26})
$readme_rows += Row 3 @()
$readme_rows += Row 4 @(@{V='What is in this workbook'; S=1})
$readme_rows += Row 5 @(@{V='Sheet'; S=1}, @{V='Purpose'; S=1})
$sheetIntro = @(
    @('Risk Appetite','The board-approved cyber risk appetite, qualitative and quantitative.'),
    @('Catalog','The full metric definitions catalog (key subset). Owners, thresholds, NIST CSF mapping.'),
    @('Scorecard','Current-period snapshot of board-tier metrics with banded coloring.'),
    @('KPI Tracker','12 months of historical values for the board-tier metrics; drives sparklines and trends.'),
    @('Heatmap','5x5 risk heatmap with top enterprise cyber risks placed.'),
    @('Risk Register','The full risk register with treatment plans and owners.'),
    @('Changelog','Version history of this workbook.')
)
$rn = 6
foreach ($si in $sheetIntro) {
    $readme_rows += Row $rn @(@{V=$si[0]; S=8}, @{V=$si[1]; S=11})
    $rn++
}
$readme_rows += Row $rn @()
$rn++
$readme_rows += Row $rn @(@{V='How to use'; S=1})
$rn++
$howto = @(
    'Replace the values in the Scorecard and KPI Tracker sheets with your own data each month.',
    'Adjust thresholds in the Catalog sheet to match your risk appetite.',
    'Update the Risk Register and Heatmap each quarter ahead of the board pack.',
    'The Catalog, Scorecard and Heatmap sheets feed the executive Power BI dashboard -- keep the schema stable.',
    'The Changelog sheet is the audit trail. Append every material change.'
)
foreach ($h in $howto) {
    $readme_rows += Row $rn @(@{V=" | $h"; S=11})
    $rn++
}
$readme_rows += Row $rn @()
$rn++
$readme_rows += Row $rn @(@{V='Source: github.com/ernestablankson-beep/Cybersecurity-Risk-Metrics-Program | Apache 2.0'; S=26})

$readme_cols = '<cols><col min="1" max="1" width="22"/><col min="2" max="2" width="100"/></cols>'
$readme = Build-Sheet -Title 'README' -ColsXml $readme_cols -Rows ($readme_rows -join "`n") -TabSelected 1

# ===================================================================
# SHEET 2 -- Risk Appetite
# ===================================================================
$ra_rows = @()
$ra_rows += Row 1 @(@{V='Risk Appetite -- Approved by the Board'; S=27}) 28
$ra_rows += Row 2 @(@{V='Effective: 2026-Q2 (annual review cycle)'; S=26})
$ra_rows += Row 3 @()
$ra_rows += Row 4 @(
    @{V='Category'; S=1}, @{V='Appetite Level'; S=1}, @{V='Statement'; S=1},
    @{V='Single-Event Tolerance'; S=1}, @{V='Annual Aggregate'; S=1}, @{V='Notification Trigger'; S=1}
)
$appetite = @(
    @('Confidentiality','Minimal','Customer and employee data sensitivity; we invest in controls commensurate with this stance.','$2M','$8M','Event >$1M -> CRO; >$5M -> Board chair w/in 24h'),
    @('Integrity','Averse','Unauthorized modification of financial reporting or transactional systems is not acceptable.','$5M','$10M','Any integrity event affecting financial reporting -> Audit Committee immediately'),
    @('Availability','Cautious','Brief, infrequent disruption tolerable for cloud-first architecture. Extended outages not acceptable.','4h / Q on revenue systems','12h / yr cumulative','>2h tier-1 -> CIO+CISO; >4h -> CEO'),
    @('Privacy','Minimal','Personal data processed only with clear lawful basis and minimum scope.','500 records / event','2000 / yr','Reportable event under GDPR/CCPA -> DPO + Legal + Board chair'),
    @('Regulatory','Averse','Operate within applicable cyber/privacy regulation; material non-compliance not acceptable.','Zero willful violations','<1 material finding','Reportable matter -> Board chair w/in 24h'),
    @('Reputational','Minimal','Reputation is slow-built, fast-lost. Investment in transparency reflects this.','No top-tier media event','N/A (qualitative)','Front-page coverage -> CEO + Comms w/in 1h')
)
$rn = 5
foreach ($ar in $appetite) {
    $ra_rows += Row $rn @(
        @{V=$ar[0]; S=8}, @{V=$ar[1]; S=8}, @{V=$ar[2]; S=11},
        @{V=$ar[3]; S=11}, @{V=$ar[4]; S=11}, @{V=$ar[5]; S=11}
    )
    $rn++
}
$ra_rows += Row ($rn+1) @(@{V='Quantitative KRI thresholds -- see Catalog sheet. Methodology -- see docs/risk-appetite-framework.md.'; S=26})

$ra_cols = '<cols><col min="1" max="1" width="18"/><col min="2" max="2" width="16"/><col min="3" max="3" width="60"/><col min="4" max="4" width="22"/><col min="5" max="5" width="18"/><col min="6" max="6" width="55"/></cols>'
$ra = Build-Sheet -Title 'Risk Appetite' -ColsXml $ra_cols -Rows ($ra_rows -join "`n")

# ===================================================================
# SHEET 3 -- Catalog
# ===================================================================
$cat_rows = @()
$cat_rows += Row 1 @(@{V='Metric Catalog'; S=27}) 28
$cat_rows += Row 2 @(@{V='Definitions, thresholds, owners. Full prose definitions in docs/metric-definitions.md.'; S=26})
$cat_rows += Row 3 @()
$cat_rows += Row 4 @(
    @{V='ID'; S=1},@{V='Name'; S=1},@{V='Domain'; S=1},@{V='Type'; S=1},@{V='Lag/Lead'; S=1},
    @{V='Direction'; S=1},@{V='Unit'; S=1},
    @{V='Green'; S=4},@{V='Amber'; S=5},@{V='Red'; S=6},@{V='Critical'; S=7},
    @{V='Tier'; S=1},@{V='Owner'; S=1},@{V='Appetite'; S=1},@{V='NIST CSF 2.0'; S=1},@{V='Frequency'; S=1}
)

# (id, name, domain, KPI/KRI, lag/lead, direction, unit, green, amber, red, crit, tier, owner, appetite, csf, freq)
$catalog = @(
    @('IAM-001','% privileged accounts with MFA','Identity','KPI','Lagging','higher_is_better','%','>=99','95-99','90-95','<90','Op/Ex/Bd','IAM Lead','Confidentiality','PR.AA-03','Weekly'),
    @('IAM-002','Stale privileged accounts (>90d)','Identity','KRI','Leading','lower_is_better','count','0','1-5','6-15','>15','Op/Ex','IAM Lead','Confidentiality','PR.AA-05','Weekly'),
    @('IAM-003','% user access reviews on time','Identity','KPI','Lagging','higher_is_better','%','100','95-99','85-95','<85','Op/Ex','IAM Lead','Regulatory','PR.AA-06','Monthly'),
    @('IAM-004','Orphaned accounts','Identity','KRI','Leading','lower_is_better','count','0','1-25','26-100','>100','Op/Ex','IAM Lead','Confidentiality','PR.AA-01','Monthly'),
    @('END-001','% endpoints with EDR healthy','Endpoint','KPI','Lagging','higher_is_better','%','>=99','95-99','90-95','<90','Op/Ex/Bd','Endpoint Lead','Confidentiality','DE.CM-01','Weekly'),
    @('END-002','Endpoints missing last 2 critical patches','Endpoint','KRI','Leading','lower_is_better','count','<=10','11-50','51-200','>200','Op/Ex','Endpoint Lead','Confidentiality','PR.PS-02','Weekly'),
    @('END-003','% endpoints encrypted at rest','Endpoint','KPI','Lagging','higher_is_better','%','>=99','95-99','90-95','<90','Op/Ex','Endpoint Lead','Confidentiality','PR.DS-01','Weekly'),
    @('END-004','Mean dwell time of malicious activity','Endpoint','KRI','Lagging','lower_is_better','hours','<=2','2-8','8-24','>24','Ex/Bd','SOC Manager','Confidentiality','DE.AE-03','Monthly'),
    @('NET-001','% internet-facing services with WAF','Network','KPI','Lagging','higher_is_better','%','>=98','90-98','75-90','<75','Op/Ex','Network Lead','Confidentiality','PR.IR-01','Weekly'),
    @('NET-002','Days since last firewall rule review','Network','KRI','Leading','lower_is_better','days','<=180','181-270','271-365','>365','Op','Network Lead','Confidentiality','PR.IR-01','Monthly'),
    @('NET-003','Egress to high-risk destinations','Network','KRI','Leading','lower_is_better','TB','Baseline','+2sigma','+3sigma','+4sigma','Op/Ex','Network Lead','Confidentiality','DE.CM-01','Weekly'),
    @('DAT-001','% crown-jewel data sets classified','Data','KPI','Lagging','higher_is_better','%','100','90-99','75-90','<75','Op/Ex/Bd','Data Lead','Confidentiality','PR.DS-01','Monthly'),
    @('DAT-002','Sensitive data in unsanctioned locations','Data','KRI','Leading','lower_is_better','count','0','1-10','11-50','>50','Op/Ex','Data Lead','Confidentiality','DE.CM-01','Weekly'),
    @('DAT-003','% data flows w/ documented purpose','Data','KPI','Lagging','higher_is_better','%','>=98','90-98','80-90','<80','Op/Ex','DPO','Privacy','GV.OC-03','Monthly'),
    @('APP-001','% production apps with SAST in CI','AppSec','KPI','Lagging','higher_is_better','%','>=95','85-95','70-85','<70','Op/Ex','AppSec Lead','Confidentiality','PR.PS-06','Monthly'),
    @('APP-002','Critical AppSec vulns aging > SLA','AppSec','KRI','Leading','lower_is_better','count','0','1-5','6-20','>20','Op/Ex','AppSec Lead','Confidentiality','ID.RA-01','Weekly'),
    @('APP-004','Secrets detected in source repos','AppSec','KRI','Leading','lower_is_better','count','0','1-5','6-25','>25','Op/Ex','AppSec Lead','Confidentiality','DE.CM-01','Weekly'),
    @('CLD-001','% cloud accounts compliant to baseline','Cloud','KPI','Lagging','higher_is_better','%','>=95','85-95','70-85','<70','Op/Ex/Bd','Cloud Lead','Confidentiality','PR.PS-01','Weekly'),
    @('CLD-002','Public cloud storage with data','Cloud','KRI','Leading','lower_is_better','count','0','1-3','4-10','>10','Op/Ex/Bd','Cloud Lead','Confidentiality','PR.DS-01','Weekly'),
    @('CLD-003','Critical cloud misconfigs > SLA','Cloud','KRI','Leading','lower_is_better','count','<=5','6-25','26-100','>100','Op/Ex','Cloud Lead','Confidentiality','ID.RA-01','Weekly'),
    @('TPM-001','% critical vendors w/ current assessment','TPRM','KPI','Lagging','higher_is_better','%','>=98','90-98','80-90','<80','Op/Ex/Bd','TPRM Lead','Regulatory','GV.SC-01','Monthly'),
    @('TPM-002','Critical vendors w/ overdue remediation','TPRM','KRI','Leading','lower_is_better','count','0','1-3','4-10','>10','Op/Ex','TPRM Lead','Regulatory','GV.SC-05','Monthly'),
    @('TPM-003','Concentration risk -- top-5 vendor share','TPRM','KRI','Leading','lower_is_better','%','<60','60-75','75-90','>90','Ex/Bd','TPRM Lead','Availability','GV.SC-06','Quarterly'),
    @('INC-001','Mean time to detect (hours)','IR','KRI','Lagging','lower_is_better','hours','<=24','24-72','72-168','>168','Ex/Bd','SOC Manager','Confidentiality','DE.AE-03','Monthly'),
    @('INC-002','Mean time to contain (hours)','IR','KPI','Lagging','lower_is_better','hours','<=4','4-12','12-24','>24','Op/Ex/Bd','IR Lead','Confidentiality','RS.MI-01','Monthly'),
    @('INC-003','Mean time to recover (hours)','IR','KPI','Lagging','lower_is_better','hours','<=24','24-72','72-120','>120','Ex/Bd','IR Lead','Availability','RC.RP-01','Monthly'),
    @('INC-004','Incidents reopened within 30 days','IR','KRI','Leading','lower_is_better','count','0','1-2','3-5','>5','Ex','IR Lead','Integrity','RS.AN-04','Monthly'),
    @('VLN-001','% criticals remediated within SLA','Vuln','KPI','Lagging','higher_is_better','%','>=95','85-95','70-85','<70','Op/Ex/Bd','Vuln Lead','Confidentiality','RS.MI-02','Weekly'),
    @('VLN-002','Critical vulns internet-facing >7d','Vuln','KRI','Leading','lower_is_better','count','<=2','3-10','11-30','>30','Op/Ex/Bd','Vuln Lead','Confidentiality','ID.RA-01','Daily'),
    @('VLN-005','CISA KEV catalog overlap > SLA','Vuln','KRI','Leading','lower_is_better','count','0','1-5','6-15','>15','Op/Ex/Bd','Vuln Lead','Confidentiality','ID.RA-02','Weekly'),
    @('AWR-001','Phishing simulation click rate','Awareness','KRI','Leading','lower_is_better','%','<=5','5-8','8-12','>12','Op/Ex/Bd','Awareness Lead','Confidentiality','PR.AT-01','Monthly'),
    @('AWR-002','Phishing simulation report rate','Awareness','KPI','Leading','higher_is_better','%','>=40','25-40','10-25','<10','Op/Ex','Awareness Lead','Confidentiality','PR.AT-01','Monthly'),
    @('AWR-004','Mandatory training completion','Awareness','KPI','Lagging','higher_is_better','%','>=95','85-95','70-85','<70','Op/Ex','Awareness Lead','Regulatory','PR.AT-01','Quarterly'),
    @('CMP-001','Open cyber audit findings','Compliance','KRI','Lagging','lower_is_better','count','0','1-3','4-10','>10','Ex/Bd','GRC Lead','Regulatory','GV.OV-01','Monthly'),
    @('CMP-002','Control exceptions > 90 days','Compliance','KRI','Leading','lower_is_better','count','<=5','6-15','16-40','>40','Ex','GRC Lead','Regulatory','GV.OV-02','Monthly'),
    @('CMP-003','Control coverage vs framework','Compliance','KPI','Lagging','higher_is_better','%','>=95','85-95','75-85','<75','Ex/Bd','GRC Lead','Regulatory','GV.OV-03','Quarterly'),
    @('XDC-001','Composite cyber risk score','Cross','KRI','Lagging','lower_is_better','score','<=25','25-50','50-75','>75','Ex/Bd','Metrics Owner','Composite','GV.OV','Monthly'),
    @('XDC-002','Cyber control effectiveness index','Cross','KPI','Lagging','higher_is_better','score','>=85','70-85','55-70','<55','Ex/Bd','Metrics Owner','Composite','GV.OV','Monthly')
)
$rn = 5
foreach ($m in $catalog) {
    $cat_rows += Row $rn @(
        @{V=$m[0]; S=8}, @{V=$m[1]; S=11}, @{V=$m[2]; S=11}, @{V=$m[3]; S=25}, @{V=$m[4]; S=25},
        @{V=$m[5]; S=11}, @{V=$m[6]; S=25},
        @{V=$m[7]; S=4}, @{V=$m[8]; S=5}, @{V=$m[9]; S=6}, @{V=$m[10]; S=7},
        @{V=$m[11]; S=25}, @{V=$m[12]; S=11}, @{V=$m[13]; S=11}, @{V=$m[14]; S=25}, @{V=$m[15]; S=25}
    )
    $rn++
}

$cat_cols = '<cols><col min="1" max="1" width="10"/><col min="2" max="2" width="42"/><col min="3" max="3" width="14"/><col min="4" max="4" width="8"/><col min="5" max="5" width="10"/><col min="6" max="6" width="18"/><col min="7" max="7" width="8"/><col min="8" max="11" width="11"/><col min="12" max="12" width="11"/><col min="13" max="13" width="18"/><col min="14" max="14" width="16"/><col min="15" max="15" width="14"/><col min="16" max="16" width="11"/></cols>'
$cat = Build-Sheet -Title 'Catalog' -ColsXml $cat_cols -Rows ($cat_rows -join "`n") -FreezeRows 4

# ===================================================================
# SHEET 4 -- Scorecard (current period snapshot)
# ===================================================================
$sc_rows = @()
$sc_rows += Row 1 @(@{V='Executive Scorecard -- May 2026'; S=27}) 28
$sc_rows += Row 2 @(@{V='Inside risk appetite. Composite risk score 31 (Amber), down 3 pts QoQ.'; S=26})
$sc_rows += Row 3 @()
$sc_rows += Row 4 @(
    @{V='ID'; S=1},@{V='Metric'; S=1},@{V='Current'; S=1},@{V='Prior Period'; S=1},
    @{V='QoQ D'; S=1},@{V='Band'; S=1},@{V='Direction'; S=1},@{V='Owner'; S=1}
)
# id, name, current, prior, delta, bandStyle(4=g,5=a,6=r,7=c), bandLabel, direction, owner
$sc = @(
    @('XDC-001','Composite cyber risk score',31,34,'-3',5,'Amber','v Better','Metrics Owner'),
    @('VLN-002','Critical vulns internet-facing >7d',6,18,'-12',5,'Amber','v Better','P. Shah'),
    @('INC-002','Mean time to contain (hours)',3.7,6.0,'-2.3',4,'Green','v Better','M. Chen'),
    @('IAM-001','% privileged accounts with MFA',0.997,0.989,'+0.8pp',4,'Green','^ Better','A. Williams'),
    @('AWR-001','Phishing simulation click rate',0.064,0.089,'-2.5pp',5,'Amber','v Better','J. Park'),
    @('CLD-002','Public cloud storage with data',0,2,'-2',4,'Green','v Better','S. Eriksson'),
    @('TPM-001','% critical vendors w/ current assessment',0.896,0.947,'-5.1pp',6,'Red','v Worse','O. Reyes'),
    @('CMP-001','Open cyber audit findings',2,2,'flat',5,'Amber','-> Flat','D. Hahn')
)
$rn = 5
foreach ($s in $sc) {
    # render current/prior with appropriate number format if it looks like %
    $isPct = ($s[1] -match '%')
    $curCell = @{V=$s[2]; T='n'; S=$(if ($isPct) {9} else {10})}
    $priCell = @{V=$s[3]; T='n'; S=$(if ($isPct) {9} else {10})}
    $sc_rows += Row $rn @(
        @{V=$s[0]; S=8}, @{V=$s[1]; S=11}, $curCell, $priCell,
        @{V=$s[4]; S=25}, @{V=$s[6]; S=$s[5]}, @{V=$s[7]; S=25}, @{V=$s[8]; S=11}
    )
    $rn++
}

$sc_cols = '<cols><col min="1" max="1" width="10"/><col min="2" max="2" width="42"/><col min="3" max="3" width="11"/><col min="4" max="4" width="13"/><col min="5" max="5" width="11"/><col min="6" max="6" width="10"/><col min="7" max="7" width="13"/><col min="8" max="8" width="16"/></cols>'
$scSheet = Build-Sheet -Title 'Scorecard' -ColsXml $sc_cols -Rows ($sc_rows -join "`n") -FreezeRows 4

# ===================================================================
# SHEET 5 -- KPI Tracker (12 months x 8 metrics)
# ===================================================================
$tr_rows = @()
$tr_rows += Row 1 @(@{V='KPI Tracker -- 12 months'; S=27}) 28
$tr_rows += Row 2 @(@{V='Update monthly with actual values. Bands recalculate in Scorecard.'; S=26})
$tr_rows += Row 3 @()
$months = @('Metric','2025-06','2025-07','2025-08','2025-09','2025-10','2025-11','2025-12','2026-01','2026-02','2026-03','2026-04','2026-05')
$tr_headerCells = @()
foreach ($m in $months) { $tr_headerCells += @{V=$m; S=1} }
$tr_rows += Row 4 $tr_headerCells

# (label, 12 values)
$tracker = @(
    @('XDC-001 Composite risk score', 45,43,41,39,37,34,33,32,30,33,35,31),
    @('VLN-002 Crit vulns int-facing >7d', 28,25,22,21,19,18,15,13,11,9,7,6),
    @('INC-002 MTTC (hours)', 14,12,11,9,8,7,6,5,4.2,3.8,4.0,3.7),
    @('IAM-001 Priv MFA %', 0.949,0.961,0.968,0.975,0.980,0.986,0.989,0.994,0.995,0.996,0.996,0.997),
    @('AWR-001 Phishing click %', 0.120,0.115,0.105,0.100,0.091,0.084,0.077,0.073,0.070,0.067,0.065,0.064),
    @('CLD-002 Public buckets w/ data', 8,7,6,5,4,3,2,1,1,0,0,0),
    @('TPM-001 Vendor cov %', 0.867,0.890,0.913,0.924,0.935,0.941,0.952,0.947,0.931,0.916,0.906,0.896),
    @('CMP-001 Open audit findings', 7,6,5,5,4,3,3,2,2,2,2,2)
)
$rn = 5
foreach ($t in $tracker) {
    $cells = @(@{V=$t[0]; S=8})
    for ($i = 1; $i -le 12; $i++) {
        $v = $t[$i]
        $isPct = ($t[0] -match '%')
        $cells += @{V=$v; T='n'; S=$(if ($isPct) {9} else {10})}
    }
    $tr_rows += Row $rn $cells
    $rn++
}

$tr_cols = '<cols><col min="1" max="1" width="38"/><col min="2" max="13" width="10"/></cols>'
$trSheet = Build-Sheet -Title 'KPI Tracker' -ColsXml $tr_cols -Rows ($tr_rows -join "`n") -FreezeRows 4

# ===================================================================
# SHEET 6 -- Heatmap
# ===================================================================
$hm_rows = @()
$hm_rows += Row 1 @(@{V='Risk Heatmap -- 5 x 5'; S=27}) 28
$hm_rows += Row 2 @(@{V='Likelihood (rows, top = highest) x Impact (columns, left = lowest). Score = L x I.'; S=26})
$hm_rows += Row 3 @()
# Column header
$hm_rows += Row 4 @(
    @{V=''; S=1},@{V='Insignificant (1)'; S=1},@{V='Minor (2)'; S=1},@{V='Moderate (3)'; S=1},
    @{V='Major (4)'; S=1},@{V='Catastrophic (5)'; S=1}
)
# Row labels and cell colors. Cells contain LxI score (or risk label if placed)
# Style indexes for heatmap: 15..22 (hm-low-1 .. hm-crit)
function HmCell([int]$score, [string]$label = '') {
    $s = switch ($score) {
        {$_ -le 2} {15; break}
        {$_ -le 4} {16; break}
        {$_ -le 6} {17; break}
        {$_ -le 9} {18; break}
        {$_ -le 12} {19; break}
        {$_ -le 16} {20; break}
        {$_ -le 19} {21; break}
        default {22}
    }
    $v = if ($label) { "$score $label" } else { "$score" }
    return @{V=$v; S=$s}
}
# Risks: 1@(L4,I3) 2@(L3,I3) 3@(L3,I4) 4@(L2,I3) 5@(L2,I4) 6@(L1,I4)
$hm_rows += Row 5 @(@{V='Almost Certain (5)'; S=8}, (HmCell 5), (HmCell 10), (HmCell 15), (HmCell 20), (HmCell 25))
$hm_rows += Row 6 @(@{V='Likely (4)'; S=8}, (HmCell 4), (HmCell 8), (HmCell 12 '<< R1'), (HmCell 16), (HmCell 20))
$hm_rows += Row 7 @(@{V='Possible (3)'; S=8}, (HmCell 3), (HmCell 6), (HmCell 9 '<< R2'), (HmCell 12 '<< R3'), (HmCell 15))
$hm_rows += Row 8 @(@{V='Unlikely (2)'; S=8}, (HmCell 2), (HmCell 4), (HmCell 6 '<< R4'), (HmCell 8 '<< R5'), (HmCell 10))
$hm_rows += Row 9 @(@{V='Rare (1)'; S=8}, (HmCell 1), (HmCell 2), (HmCell 3), (HmCell 4 '<< R6'), (HmCell 5))

$hm_rows += Row 10 @()
$hm_rows += Row 11 @(@{V='Risk Legend'; S=1})
$hm_rows += Row 12 @(@{V='#'; S=1}, @{V='Risk'; S=1}, @{V='Position'; S=1}, @{V='Movement'; S=1}, @{V='Owner'; S=1}, @{V='Status'; S=1})
$risks = @(
    @('R1','Ransomware on critical infrastructure','L=4, I=3 (score 12)','Down from L=4, I=4','CISO','In progress', 5),
    @('R2','Third-party data breach','L=3, I=3 (score 9)','Flat','TPRM Lead','Overdue', 6),
    @('R3','Privilege escalation in cloud','L=3, I=4 (score 12)','Flat','Cloud Sec Lead','On track', 4),
    @('R4','Insider data exfiltration','L=2, I=3 (score 6)','Down from L=3, I=3','Data Protection Lead','On track', 4),
    @('R5','Critical vendor outage','L=2, I=4 (score 8)','Up from L=2, I=3','TPRM Lead','At risk', 5),
    @('R6','DDoS on customer portal','L=1, I=4 (score 4)','Flat','Network Sec Lead','On track', 4)
)
$rn = 13
foreach ($r in $risks) {
    $hm_rows += Row $rn @(
        @{V=$r[0]; S=8}, @{V=$r[1]; S=11}, @{V=$r[2]; S=11},
        @{V=$r[3]; S=11}, @{V=$r[4]; S=11}, @{V=$r[5]; S=$r[6]}
    )
    $rn++
}

$hm_cols = '<cols><col min="1" max="1" width="20"/><col min="2" max="6" width="20"/></cols>'
$hmSheet = Build-Sheet -Title 'Heatmap' -ColsXml $hm_cols -Rows ($hm_rows -join "`n") -FreezeRows 4

# ===================================================================
# SHEET 7 -- Risk Register
# ===================================================================
$rr_rows = @()
$rr_rows += Row 1 @(@{V='Enterprise Cyber Risk Register'; S=27}) 28
$rr_rows += Row 2 @(@{V='Top enterprise cyber risks with treatment plans, owners, and target close dates.'; S=26})
$rr_rows += Row 3 @()
$rr_rows += Row 4 @(
    @{V='ID'; S=1},@{V='Risk'; S=1},@{V='Category'; S=1},@{V='Likelihood'; S=1},@{V='Impact'; S=1},
    @{V='Score'; S=1},@{V='Trend'; S=1},@{V='Owner'; S=1},@{V='Treatment Plan'; S=1},
    @{V='Target Close'; S=1},@{V='Status'; S=1}
)
$rrData = @(
    @('R1','Ransomware on critical infrastructure','Confidentiality / Availability',4,3,12,'Down','CISO','PAW rollout 70%, offline backup test program active','2026-09-30','In progress', 5),
    @('R2','Third-party data breach','Confidentiality / Privacy / Regulatory',3,3,9,'Flat','TPRM Lead','Force vendor remediation; re-paper DPAs; alternate vendors identified','2026-06-30','Overdue', 6),
    @('R3','Privilege escalation in cloud','Confidentiality / Integrity',3,4,12,'Flat','Cloud Sec Lead','CIEM rollout 80%; just-in-time elevation pilot','2026-09-30','On track', 4),
    @('R4','Insider data exfiltration','Confidentiality',2,3,6,'Down','Data Protection Lead','UEBA tuned Q1; joiners-movers-leavers program active','Ongoing','On track', 4),
    @('R5','Critical vendor outage','Availability',2,4,8,'Up','TPRM + Engineering','Multi-vendor RFP; live failover test scheduled Q3','2026-09-15','At risk', 5),
    @('R6','DDoS on customer portal','Availability',1,4,4,'Flat','Network Sec Lead','CDN+WAF in place; failover validated Q4 2025','Ongoing','On track', 4)
)
$rn = 5
foreach ($r in $rrData) {
    $rr_rows += Row $rn @(
        @{V=$r[0]; S=8}, @{V=$r[1]; S=11}, @{V=$r[2]; S=11},
        @{V=$r[3]; T='n'; S=10}, @{V=$r[4]; T='n'; S=10}, @{V=$r[5]; T='n'; S=10},
        @{V=$r[6]; S=25}, @{V=$r[7]; S=11}, @{V=$r[8]; S=11},
        @{V=$r[9]; S=25}, @{V=$r[10]; S=$r[11]}
    )
    $rn++
}

$rr_cols = '<cols><col min="1" max="1" width="6"/><col min="2" max="2" width="38"/><col min="3" max="3" width="28"/><col min="4" max="6" width="9"/><col min="7" max="7" width="9"/><col min="8" max="8" width="22"/><col min="9" max="9" width="50"/><col min="10" max="10" width="14"/><col min="11" max="11" width="14"/></cols>'
$rrSheet = Build-Sheet -Title 'Risk Register' -ColsXml $rr_cols -Rows ($rr_rows -join "`n") -FreezeRows 4

# ===================================================================
# SHEET 8 -- Changelog
# ===================================================================
$cl_rows = @()
$cl_rows += Row 1 @(@{V='Changelog'; S=27}) 28
$cl_rows += Row 2 @()
$cl_rows += Row 3 @(@{V='Version'; S=1}, @{V='Date'; S=1}, @{V='Change'; S=1}, @{V='Author'; S=1})
$cl = @(
    @('1.0.0','2026-05-25','Initial release. 30+ metric catalog, 12 months tracker, 5x5 heatmap, 6-risk register, risk appetite v1.','Metrics Program Owner')
)
$rn = 4
foreach ($c in $cl) {
    $cl_rows += Row $rn @(@{V=$c[0]; S=8}, @{V=$c[1]; S=25}, @{V=$c[2]; S=11}, @{V=$c[3]; S=11})
    $rn++
}
$cl_cols = '<cols><col min="1" max="1" width="10"/><col min="2" max="2" width="14"/><col min="3" max="3" width="80"/><col min="4" max="4" width="24"/></cols>'
$clSheet = Build-Sheet -Title 'Changelog' -ColsXml $cl_cols -Rows ($cl_rows -join "`n")

# ===================================================================
# ASSEMBLE PACKAGE
# ===================================================================

$Sheets = @(
    @{Name='README';        Xml=$readme},
    @{Name='Risk Appetite'; Xml=$ra},
    @{Name='Catalog';       Xml=$cat},
    @{Name='Scorecard';     Xml=$scSheet},
    @{Name='KPI Tracker';   Xml=$trSheet},
    @{Name='Heatmap';       Xml=$hmSheet},
    @{Name='Risk Register'; Xml=$rrSheet},
    @{Name='Changelog';     Xml=$clSheet}
)

# Build shared strings XML
$sstXml = '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>' + "`n" +
          "<sst xmlns=`"http://schemas.openxmlformats.org/spreadsheetml/2006/main`" count=`"$($Script:SST.Count)`" uniqueCount=`"$($Script:SST.Count)`">"
$sb = [System.Text.StringBuilder]::new()
[void]$sb.Append($sstXml)
foreach ($s in $Script:SST) {
    [void]$sb.Append("<si><t xml:space=`"preserve`">$(XmlEsc $s)</t></si>")
}
[void]$sb.Append('</sst>')
$sstXml = $sb.ToString()

# Build workbook.xml
$wbSheets = ''
for ($i = 0; $i -lt $Sheets.Count; $i++) {
    $wbSheets += "<sheet name=`"$(XmlEsc $Sheets[$i].Name)`" sheetId=`"$($i+1)`" r:id=`"rId$($i+1)`"/>"
}
$workbookXml = @"
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<workbook xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main" xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships">
<sheets>$wbSheets</sheets>
</workbook>
"@

# workbook.xml.rels
$wbRels = '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>' + "`n" +
          '<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">'
for ($i = 0; $i -lt $Sheets.Count; $i++) {
    $wbRels += "<Relationship Id=`"rId$($i+1)`" Type=`"http://schemas.openxmlformats.org/officeDocument/2006/relationships/worksheet`" Target=`"worksheets/sheet$($i+1).xml`"/>"
}
$styleRid = $Sheets.Count + 1
$sstRid = $Sheets.Count + 2
$wbRels += "<Relationship Id=`"rId$styleRid`" Type=`"http://schemas.openxmlformats.org/officeDocument/2006/relationships/styles`" Target=`"styles.xml`"/>"
$wbRels += "<Relationship Id=`"rId$sstRid`" Type=`"http://schemas.openxmlformats.org/officeDocument/2006/relationships/sharedStrings`" Target=`"sharedStrings.xml`"/>"
$wbRels += '</Relationships>'

# [Content_Types].xml
$ct = '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>' + "`n" +
      '<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">' +
      '<Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>' +
      '<Default Extension="xml" ContentType="application/xml"/>' +
      '<Override PartName="/xl/workbook.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.sheet.main+xml"/>'
for ($i = 0; $i -lt $Sheets.Count; $i++) {
    $ct += "<Override PartName=`"/xl/worksheets/sheet$($i+1).xml`" ContentType=`"application/vnd.openxmlformats-officedocument.spreadsheetml.worksheet+xml`"/>"
}
$ct += '<Override PartName="/xl/styles.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.styles+xml"/>'
$ct += '<Override PartName="/xl/sharedStrings.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.sharedStrings+xml"/>'
$ct += '<Override PartName="/docProps/core.xml" ContentType="application/vnd.openxmlformats-package.core-properties+xml"/>'
$ct += '<Override PartName="/docProps/app.xml" ContentType="application/vnd.openxmlformats-officedocument.extended-properties+xml"/>'
$ct += '</Types>'

# _rels/.rels
$rootRels = @'
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">
<Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/officeDocument" Target="xl/workbook.xml"/>
<Relationship Id="rId2" Type="http://schemas.openxmlformats.org/package/2006/relationships/metadata/core-properties" Target="docProps/core.xml"/>
<Relationship Id="rId3" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/extended-properties" Target="docProps/app.xml"/>
</Relationships>
'@

# docProps
$now = [DateTime]::UtcNow.ToString('yyyy-MM-ddTHH:mm:ssZ')
$coreXml = @"
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<cp:coreProperties xmlns:cp="http://schemas.openxmlformats.org/package/2006/metadata/core-properties" xmlns:dc="http://purl.org/dc/elements/1.1/" xmlns:dcterms="http://purl.org/dc/terms/" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance">
<dc:title>Cybersecurity Risk Metrics Workbook</dc:title>
<dc:creator>Cybersecurity Risk Metrics Program</dc:creator>
<cp:lastModifiedBy>Cybersecurity Risk Metrics Program</cp:lastModifiedBy>
<dcterms:created xsi:type="dcterms:W3CDTF">$now</dcterms:created>
<dcterms:modified xsi:type="dcterms:W3CDTF">$now</dcterms:modified>
</cp:coreProperties>
"@

$appXml = @'
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Properties xmlns="http://schemas.openxmlformats.org/officeDocument/2006/extended-properties" xmlns:vt="http://schemas.openxmlformats.org/officeDocument/2006/docPropsVTypes">
<Application>Cybersecurity Risk Metrics Program -- build-workbook.ps1</Application>
<DocSecurity>0</DocSecurity>
<ScaleCrop>false</ScaleCrop>
<LinksUpToDate>false</LinksUpToDate>
<SharedDoc>false</SharedDoc>
<HyperlinksChanged>false</HyperlinksChanged>
<AppVersion>1.0</AppVersion>
</Properties>
'@

# ---------- assemble package as a ZipArchive with OOXML-compliant forward-slash entry names ----------
# OOXML spec requires forward slashes in part names; do not use CreateFromDirectory because it emits backslashes on Windows.

if (Test-Path $OutPath) { Remove-Item $OutPath -Force }

$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
$out = [System.IO.File]::Open($OutPath, [System.IO.FileMode]::Create)
try {
    $zip = New-Object System.IO.Compression.ZipArchive($out, [System.IO.Compression.ZipArchiveMode]::Create)
    try {
        $entries = @(
            @{Name = '[Content_Types].xml';         Content = $ct},
            @{Name = '_rels/.rels';                 Content = $rootRels},
            @{Name = 'xl/workbook.xml';             Content = $workbookXml},
            @{Name = 'xl/_rels/workbook.xml.rels';  Content = $wbRels},
            @{Name = 'xl/styles.xml';               Content = $STYLES_XML},
            @{Name = 'xl/sharedStrings.xml';        Content = $sstXml},
            @{Name = 'docProps/core.xml';           Content = $coreXml},
            @{Name = 'docProps/app.xml';            Content = $appXml}
        )
        for ($i = 0; $i -lt $Sheets.Count; $i++) {
            $entries += @{Name = "xl/worksheets/sheet$($i+1).xml"; Content = $Sheets[$i].Xml}
        }
        foreach ($e in $entries) {
            $entry = $zip.CreateEntry($e.Name, [System.IO.Compression.CompressionLevel]::Optimal)
            $es = $entry.Open()
            try {
                $bytes = $utf8NoBom.GetBytes($e.Content)
                $es.Write($bytes, 0, $bytes.Length)
            } finally { $es.Dispose() }
        }
    } finally { $zip.Dispose() }
} finally { $out.Dispose() }

Write-Host "Wrote $OutPath ($((Get-Item $OutPath).Length) bytes; $($Sheets.Count) sheets; $($Script:SST.Count) shared strings)"
