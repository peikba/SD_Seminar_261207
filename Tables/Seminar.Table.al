table 50101 "CSD Seminar"
{
    Caption = 'Seminar';
    DataClassification = CustomerContent;

    fields
    {
        field(10; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';

            trigger OnValidate();
            begin
                if "No." <> xRec."No." then begin
                    SeminarSetup.Get();
                    "No. Series" := '';
                end;
                NoSeries.TestManual(SeminarSetup."Seminar Nos.");
            end;
        }
        field(20; "Name"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Name';

            trigger OnValidate()
            begin
                if "Search Name" = UpperCase(xRec.Name) then
                    "Search Name" := Name;
            end;
        }
        field(30; "Seminar Duration"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Seminar Duration';
            DecimalPlaces = 0 : 1;
        }
        field(40; "Minimum Participants"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Minimum Participants';
        }
        field(50; "Maximum Participants"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Maximum Participants';
        }
        field(60; "Search Name"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Search Name';
        }
        field(70; Blocked; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Blocked';
        }
        field(80; "Last Date Modified"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Date Modified';
            Editable = false;
        }
        field(90; Comment; Boolean)
        {
            Caption = 'Comment';
            FieldClass = FlowField;
            CalcFormula = Exist("Comment Line" WHERE("Table Name" = CONST("CSD Seminar"), "No." = FIELD("No.")));
            Editable = false;
        }
        field(100; "Seminar Price"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Seminar Price';
            AutoFormatType = 1;
        }
        field(110; "Gen. Prod. Posting Group"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Gen. Prod. Posting Group';
            TableRelation = "Gen. Product Posting Group";

            trigger OnValidate()
            begin
                if GenProductPostingGroup.ValidateVatProdPostingGroup(GenProductPostingGroup, "Gen. Prod. Posting Group") then
                    Validate("VAT Prod. Posting Group", GenProductPostingGroup."Def. VAT Prod. Posting Group");
            end;
        }
        field(120; "VAT Prod. Posting Group"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'VAT Prod. Posting Group';
            TableRelation = "VAT Product Posting Group";
        }
        field(130; "No. Series"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'No. Series';
            Editable = false;
            TableRelation = "No. Series";
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
    }

    trigger OnInsert()
    begin
        if "No." = '' then begin
            SeminarSetup.Get();
            SeminarSetup.TestField("Seminar Nos.");
            NoSeries.TestAutomatic(SeminarSetup."Seminar Nos.");
            if ("No. Series" = '') or not NoSeries.AreRelated(SeminarSetup."Seminar Nos.", "No. Series") then
                "No. Series" := SeminarSetup."Seminar Nos.";
            "No." := NoSeries.GetNextNo("No. Series");
        end;
    end;

    trigger OnModify()
    begin
        "Last Date Modified" := Today();
    end;

    trigger OnRename()
    begin
        "Last Date Modified" := Today();
    end;

    trigger OnDelete()
    begin
        CommentLine.SetRange("Table Name", CommentLine."Table Name"::"CSD Seminar");
        CommentLine.SetRange("No.", "No.");
        CommentLine.DeleteAll();
    end;

    procedure AssistEdit(OldSeminar: Record "CSD Seminar"): Boolean
    var
        Seminar: Record "CSD Seminar";
    begin
        Seminar := Rec;
        SeminarSetup.Get();
        SeminarSetup.TestField("Seminar Nos.");
        if NoSeries.LookupRelatedNoSeries(SeminarSetup."Seminar Nos.", OldSeminar."No. Series", Seminar."No. Series") then begin
            Seminar."No." := NoSeries.GetNextNo(Seminar."No. Series");
            Rec := Seminar;
            exit(true);
        end;
        exit(false);
    end;

    var
        SeminarSetup: Record "CSD Seminar Setup";
        CommentLine: Record "Comment Line";
        GenProductPostingGroup: Record "Gen. Product Posting Group";
        NoSeries: Codeunit "No. Series";
}