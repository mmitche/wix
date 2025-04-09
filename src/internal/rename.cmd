@setlocal
@pushd %~dp0

@set _C=Debug
@set _L=%~dp0..\..\build\logs
:parse_args
@if /i "%1"=="release" set _C=Release
@if not "%1"=="" shift & goto parse_args

@echo Finalize build %_C%

msbuild -Restore RenamePackages\RenamePackages.proj -p:Configuration=%_C% -nologo -t:RenameAndSignPackages -bl:%_L%\rename_packages.binlog || exit /b

@popd
@endlocal
