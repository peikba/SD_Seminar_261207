tableextension 50100 "CSD Resource" extends Resource
{
    caption = 'Resource';

    fields
    {
        field(50101; "CSD Resource Type"; Option)
        {
            Caption = 'Resource Type';
            DataClassification = CustomerContent;
            OptionMembers = Internal,External;
            OptionCaption = 'Internal,External';
        }
        field(50102; "CSD Maximum Participants"; Integer)
        {
            Caption = 'Maximum Participants';
            DataClassification = CustomerContent;
        }
        field(50103; "CSD Quantity Per Day"; Decimal)
        {
            Caption = 'Quantity Per Day';
            DataClassification = CustomerContent;
        }
        modify("Profit %")
        {
            trigger OnBeforeValidate()
            begin
                Rec.TestField("Unit Cost");
            end;
        }
    }
}