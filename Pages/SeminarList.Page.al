page 50102 "CSD Seminar List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "CSD Seminar";
    Caption = 'Seminars';
    CardPageId = "CSD Seminar Card";

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("No."; Rec."No.") { }
                field(Name; Rec.Name) { }
                field("Seminar Duration"; Rec."Seminar Duration") { }
                field("Seminar Price"; Rec."Seminar Price") { }
                field("Minimum Participants"; Rec."Minimum Participants") { }
            }
        }
        area(FactBoxes)
        {
            systempart(Links; Links)
            {
                ApplicationArea = RecordLinks;
            }
            systempart(Notes; Notes)
            {
                ApplicationArea = Notes;
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(Comments)
            {
                ApplicationArea = All;
                Caption = 'Comments';
                Image = ViewComments;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = page "Comment Sheet";
                RunPageLink = "Table Name" = const("CSD Seminar"),
                              "No." = field("No.");
            }
        }
    }
}