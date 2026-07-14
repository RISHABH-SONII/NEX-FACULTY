$files = "lib/nexfaculty/screens/home_screen.dart", "lib/nexfaculty/screens/login_screen.dart", "lib/nexfaculty/screens/question_review_list_screen.dart", "lib/nexfaculty/screens/question_submission_screen.dart", "lib/nexfaculty/screens/signup_screen.dart", "lib/nexfaculty/screens/tagging_screen.dart", "lib/nexfaculty/screens/upload_source_screen.dart"

foreach ($file in $files) {
    if (Test-Path $file) {
        $content = Get-Content $file
        $content = $content -replace '\.withOpacity\((.*?)\)', '.withValues(alpha: $1)'
        $content | Set-Content $file
    }
}
