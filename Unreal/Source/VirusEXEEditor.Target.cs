using UnrealBuildTool;

public class VirusEXEEditorTarget : TargetRules
{
    public VirusEXEEditorTarget(TargetInfo Target) : base(Target)
    {
        Type = TargetType.Editor;
        DefaultBuildSettings = BuildSettingsVersion.V5;
        IncludeOrderVersion = EngineIncludeOrderVersion.Unreal5_8;
        ExtraModuleNames.Add("VirusEXE");
    }
}