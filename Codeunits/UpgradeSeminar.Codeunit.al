codeunit 50148 "CSD Upgrade Seminar"
{
    Subtype = Upgrade;


    trigger OnCheckPreconditionsPerCompany()
    var
        myInt: Integer;
    begin
        //Check that all is ready for upgrade
    end;

    trigger OnUpgradePerCompany()
    begin
        if not UpgradeTag.HasUpgradeTag(UpgradeForSeptember2023Lab) then
            UpgradeForSeptember2023();
        if not UpgradeTag.HasUpgradeTag(UpgradeForNovember2023Lab) then
            UpgradeForNovember2023();
    end;

    trigger OnValidateUpgradePerCompany()
    var
        myInt: Integer;
    begin
        // Validate that the uppgrade code function
    end;

    local procedure UpgradeForSeptember2023()
    begin
        UpgradeTag.SetUpgradeTag(UpgradeForSeptember2023Lab);
        // Do the September upgrade code 
    end;

    local procedure UpgradeForNovember2023()
    begin
        UpgradeTag.SetUpgradeTag(UpgradeForNovember2023Lab);
        // Do the November upgrade code 
    end;

    var
        UpgradeTag: Codeunit "Upgrade Tag";
        UpgradeForSeptember2023Lab: Label 'UpgradeForSeptember2023';
        UpgradeForNovember2023Lab: Label 'UpgradeForNovember2023';
}