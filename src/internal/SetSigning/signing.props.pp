<Project>
  <PropertyGroup>
    <SigningPropsImported>true</SigningPropsImported>
    <VSWhereExe>{vswhereexe}</VSWhereExe>
    <MicroBuildCorePath>{microbuildcorepath}</MicroBuildCorePath>
    <SignToolMSBuildExe>{signtoolmsbuildexe}</SignToolMSBuildExe>
    <MicrosoftDotNetSignToolProps>{microsoftdotnetsigntoolprops}</MicrosoftDotNetSignToolProps>

    <!-- These values can be set when calling devbuild.cmd or configured through environment variables -->
    <TestSign Condition="'$(TestSign)'==''">true</TestSign>
    <DryRun Condition="'$(OfficialBuild)' != 'true'">true</DryRun>
    <DryRun Condition="'$(OfficialBuild)' == 'true'">false</DryRun>
  </PropertyGroup>

  <!-- Avoid contention writing to the same signing log by splitting it based on the project name, configuration, TFM, Platform, etc.
       We can also just generate a random filename or GUID, but this keeps the artifacts organized. -->
  <PropertyGroup Condition="'$(TargetFramework)' != ''">
    <SignLogDir>$(RootBuildFolder)logs\signing\$(MSBuildProjectName)\$(Configuration)\$(TargetFramework)</SignLogDir>
    <SignTempDir>$(RootBuildFolder)tmp\signing\$(MSBuildProjectName)\$(Configuration)\$(TargetFramework)</SignTempDir>
  </PropertyGroup>

  <PropertyGroup Condition="'$(MSBuildProjectExtension)' == '.vcxproj'">
    <SignLogDir>$(RootBuildFolder)logs\signing\$(MSBuildProjectName)\$(Configuration)\$(Platform)</SignLogDir>
    <SignTempDir>$(RootBuildFolder)tmp\signing\$(MSBuildProjectName)\$(Configuration)\$(Platform)</SignTempDir>
  </PropertyGroup>

  <!-- Clear out any defaults from .NET tools -->
  <ItemGroup>
    <FileExtensionSignInfo Remove=".dll" />
    <FileExtensionSignInfo Remove=".exe" />
    <FileExtensionSignInfo Remove=".cab" />
    <FileExtensionSignInfo Remove=".nupkg" />
    <FileExtensionSignInfo Include=".dll;.exe;.cab;.msi" CertificateName="3PartySHA2" />
    <FileExtensionSignInfo Include=".nupkg" CertificateName="NuGet" />
  </ItemGroup>
</Project>
