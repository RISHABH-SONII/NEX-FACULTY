Get-ChildItem -Path lib/nexfaculty/screens -Filter *.dart -Recurse | ForEach-Object {
    $content = Get-Content $_.FullName
    $content = $content -replace 'questionsProvider', 'questionWorkflowControllerProvider'
    $content = $content -replace 'submissionDraftProvider', 'submissionDraftControllerProvider'
    $content | Set-Content $_.FullName
}
