# M.arioone Community Windows installer. Copies text instructions only; no network, admin, registry, or project execution.
$ErrorActionPreference = "Stop"
Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing
[System.System.Windows.Forms.Application]::EnableVisualStyles()
$root=[System.IO.Path]::GetFullPath((Join-Path $PSScriptRoot "../.."))
$en=Join-Path $root "SKILL.md"; $fa=Join-Path $root "SKILL.fa.md"
if(!(Test-Path $en) -or !(Test-Path $fa)){[System.System.Windows.Forms.MessageBox]::Show("Extract the full Community ZIP before running this installer."); exit 1}
$f=New-Object System.Windows.Forms.Form
$f.Text="M.arioone Community Installer"; $f.Size=New-Object System.Drawing.Size(540,370); $f.StartPosition="CenterScreen"; $f.FormBorderStyle="FixedDialog"; $f.MaximizeBox=$false
function Label($t,$x,$y,$w){$c=New-Object System.Windows.Forms.Label; $c.Text=$t; $c.Location=New-Object System.Drawing.Point($x,$y); $c.Size=New-Object System.Drawing.Size($w,25); $f.Controls.Add($c)}
function Combo($items,$x,$y,$w){$c=New-Object System.Windows.Forms.ComboBox; $c.DropDownStyle="DropDownList"; [void]$c.Items.AddRange($items); $c.Location=New-Object System.Drawing.Point($x,$y); $c.Size=New-Object System.Drawing.Size($w,26); $f.Controls.Add($c); $c}
Label "AI tool" 20 20 160
$tool=Combo @("OpenAI Codex","Claude Code","Cursor","Gemini CLI","GitHub Copilot") 210 17 290; $tool.SelectedIndex=0
Label "Skill language / زبان مهارت" 20 62 180
$lang=Combo @("English","فارسی") 210 59 290; $lang.SelectedIndex=0
Label "Installation scope" 20 104 180
$scope=Combo @("All projects (user-level)","This project only") 210 101 290; $scope.SelectedIndex=0
Label "Project/repository folder" 20 146 480
$path=New-Object System.Windows.Forms.TextBox; $path.Location=New-Object System.Drawing.Point(20,173); $path.Size=New-Object System.Drawing.Size(365,25); $f.Controls.Add($path)
$b=New-Object System.Windows.Forms.Button; $b.Text="Browse"; $b.Location=New-Object System.Drawing.Point(397,171); $b.Size=New-Object System.Drawing.Size(103,28); $f.Controls.Add($b)
$b.Add_Click({$d=New-Object System.Windows.Forms.FolderBrowserDialog; if($d.ShowDialog() -eq [System.Windows.Forms.DialogResult]::OK){$path.Text=$d.SelectedPath}})
$hint=New-Object System.Windows.Forms.Label; $hint.Text="Copies skill files only. Restart the AI tool and verify that it detects the skill."; $hint.Location=New-Object System.Drawing.Point(20,213); $hint.Size=New-Object System.Drawing.Size(480,40); $f.Controls.Add($hint)
$status=New-Object System.Windows.Forms.Label; $status.Location=New-Object System.Drawing.Point(20,255); $status.Size=New-Object System.Drawing.Size(480,25); $f.Controls.Add($status)
$go=New-Object System.Windows.Forms.Button; $go.Text="Install"; $go.Location=New-Object System.Drawing.Point(370,290); $go.Size=New-Object System.Drawing.Size(130,32); $f.Controls.Add($go)
$tool.Add_SelectedIndexChanged({if($tool.SelectedItem -eq "GitHub Copilot"){$scope.SelectedIndex=1;$scope.Enabled=$false}else{$scope.Enabled=$true}})
$scope.Add_SelectedIndexChanged({$path.Enabled=($scope.SelectedIndex -eq 1);$b.Enabled=($scope.SelectedIndex -eq 1)})
$path.Enabled=$false; $b.Enabled=$false
$go.Add_Click({
 try {
  $project=($scope.SelectedIndex -eq 1)
  if($project -and !(Test-Path $path.Text -PathType Container)){[System.Windows.Forms.MessageBox]::Show("Choose an existing project folder.");return}
  $rel=switch($tool.SelectedItem){"OpenAI Codex"{if($project){".agents/skills"}else{Join-Path $HOME ".agents/skills"}} "Claude Code"{if($project){".claude/skills"}else{Join-Path $HOME ".claude/skills"}} "Cursor"{if($project){".cursor/skills"}else{Join-Path $HOME ".cursor/skills"}} "Gemini CLI"{if($project){".gemini/skills"}else{Join-Path $HOME ".gemini/skills"}} "GitHub Copilot"{".github/skills"}}
  $base=if($project){Join-Path $path.Text $rel}else{$rel}
  $dest=Join-Path $base "m-arioone-community"
  if(Test-Path $dest){$backup="$dest.backup-$(Get-Date -Format yyyyMMdd-HHmmss)";Move-Item $dest $backup}
  New-Item -ItemType Directory -Force -Path $dest | Out-Null
  $primary=if($lang.SelectedIndex -eq 1){[System.IO.File]::ReadAllText($fa,[System.Text.Encoding]::UTF8).Replace("m-arioone-community-fa","m-arioone-community")}else{[System.IO.File]::ReadAllText($en,[System.Text.Encoding]::UTF8)}
  [System.IO.File]::WriteAllText((Join-Path $dest "SKILL.md"),$primary,(New-Object System.Text.UTF8Encoding -ArgumentList $false))
  $other=if($lang.SelectedIndex -eq 1){$en}else{$fa}
  $otherName=if($lang.SelectedIndex -eq 1){"SKILL.en.md"}else{"SKILL.fa.md"}
  Copy-Item $other (Join-Path $dest $otherName)
  $status.Text="Installed: $dest"
  [System.Windows.Forms.MessageBox]::Show("Files copied successfully. Reload your AI tool and confirm that the skill appears. Copying does not prove it was loaded.")
 } catch {[System.Windows.Forms.MessageBox]::Show($_.Exception.Message,"Install failed")}
})
[void]$f.ShowDialog()
