table 50100 "CSD Seminar Setup"
{
    caption = 'Seminar Setup';
    DataClassification = AccountData;

    fields
    {
        field(10; "Primary Key"; Code[10])
        {
            DataClassification = AccountData;
            Caption = 'Primary Key';
        }
        field(20; "Seminar Nos."; Code[10])
        {
            DataClassification = AccountData;
            Caption = 'Seminar Nos.';
            TableRelation = "No. Series";
        }
        field(30; "Seminar Registration Nos."; Code[10])
        {
            DataClassification = AccountData;
            Caption = 'Seminar Registration Nos.';
            TableRelation = "No. Series";
        }
        field(40; "Posted Seminar Reg. Nos."; Code[10])
        {
            DataClassification = AccountData;
            Caption = 'Posted Seminar Registration Nos.';
            TableRelation = "No. Series";
        }
    }

    keys
    {
        key(Key1; "Primary Key")
        {
            Clustered = true;
        }
    }
}