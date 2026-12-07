pageextension 50100 "Resource Card" extends "Resource Card"
{
    layout
    {
        addlast(General)
        {
            field("CSD Resource Type"; Rec."CSD Resource Type")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies whether the resource is internal or external.';
            }
            field("CSD Quantity Per Day"; Rec."CSD Quantity Per Day")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the resource quantity per day.';
            }
        }
        addafter("Personal Data")
        {
            group(Room)
            {
                Caption = 'Room';
                Visible = RoomVisible;

                field("CSD Maximum Participants"; Rec."CSD Maximum Participants")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maximum number of participants in the room.';
                }
            }
        }
        modify(Type)
        {
            trigger OnAfterValidate()
            begin
                RoomVisible := Rec.Type <> Rec.Type::Person;
            end;
        }
    }

    trigger OnAfterGetRecord()
    begin
        RoomVisible := Rec.Type <> Rec.Type::Person;
    end;

    var
        RoomVisible: Boolean;
}