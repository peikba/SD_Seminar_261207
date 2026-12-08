page 50100 "CSD Seminar Setup"
{
    Caption = 'Seminar Setup';
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "CSD Seminar Setup";
    ModifyAllowed = true;
    DeleteAllowed=false;
    InsertAllowed = false;
    
    layout
    {
        area(Content)
        {
            group("Number Series")
            {
                Caption = 'Number Series';
                field("Seminar Nos."; Rec."Seminar Nos.")
                {
                    ApplicationArea = All;
                }
                field("Seminar Registration Nos.";Rec."Seminar Registration Nos.")
                {
                    ApplicationArea = All;
                }
                field("Posted Seminar Reg. Nos.";Rec."Posted Seminar Reg. Nos.")
                {
                    ApplicationArea = All;
                }   
            }
        }
    }
 trigger OnOpenPage()
 begin
    if not Rec.Get() then begin
        Rec.Init();
        Rec.Insert();
    end;
 end;   
}