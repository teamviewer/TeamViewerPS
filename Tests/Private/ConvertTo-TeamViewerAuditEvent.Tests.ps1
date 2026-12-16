BeforeAll {
    $Script:Module_RootPath = (Resolve-Path -Path (Join-Path -Path $PSScriptRoot -ChildPath '..\..'))
    $Script:Module_PrivCmdletsPath = Join-Path -Path $Module_RootPath -ChildPath 'Cmdlets\Private'

    . (Join-Path -Path $Module_PrivCmdletsPath -ChildPath 'ConvertTo-DateTime.ps1')
    . (Join-Path -Path $Module_PrivCmdletsPath -ChildPath 'ConvertTo-TeamViewerAuditEvent.ps1')
}

Describe 'ConvertTo-TeamViewerAuditEvent' {
    It 'Maps audit event and converts event date' {
        $InputObject = [pscustomobject]@{ EventName = 'login'; EventType = 'auth'; Timestamp = '2026-01-01'; Author = 'User'; AuthorEmail = 'user@example.com'; AffectedItem = 'item'; EventDetails = 'details' }

        $Result = ConvertTo-TeamViewerAuditEvent -InputObject $InputObject

        $Result.PSObject.TypeNames[0] | Should -Be 'TeamViewerPS.AuditEvent'
        $Result.CreatedAt | Should -BeOfType ([datetime])

        $Result.AuthorEmail | Should -Be 'user@example.com'
    }
}
