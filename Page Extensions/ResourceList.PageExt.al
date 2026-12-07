pageextension 50101 "CSD Resource List" extends "Resource List"
{
    layout
    {
        addafter(Type)
        {
            field("CSD Resource Type"; Rec."CSD Resource Type")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies whether the resource is internal or external.';
            }
            field("CSD Maximum Participants"; Rec."CSD Maximum Participants")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the maximum number of participants in the room.';
                Visible = MaximumParticipantsVisible;
            }
        }
        modify(Type)
        {
            Visible = TypeVisible;
        }
    }

    trigger OnOpenPage()
    var
    begin
        TypeVisible := (rec.GetFilter(Type) = '');
        MaximumParticipantsVisible := (rec.GetFilter(Type) = format(rec.Type::machine));
    end;

    var
        TypeVisible: Boolean;
        MaximumParticipantsVisible: Boolean;
}