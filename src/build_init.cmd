@setlocal
@pushd %~dp0

md ..\build\artifacts
md ..\build\logs\crashdumps
md ..\build\logs\TestResults

msbuild -Restore internal\SetBuildNumber\SetBuildNumber.proj -nologo

msbuild -Restore internal\SetSigning\SetSigning.proj -nologo

@popd
@endlocal
