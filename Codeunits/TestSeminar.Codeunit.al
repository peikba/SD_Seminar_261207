codeunit 50145 "CSD Test Seminar"
{
    Subtype = Test;
   

    // Create a test codeunit that test creating a seminar with code 12345 and Name Solution Development 
    // insert SOLDEV in Seminar Registration Header table with Instructor INSTR and Room Room 01
    // Insert Bill to Customer 10000 in Seminar Registration Line and CT100140 in Contact No

    [Test]
    procedure TestCreateSeminar()
    var
        Seminar: Record "CSD Seminar";
    begin
        PopulateSeminar(Seminar);
        Seminar.INSERT;
    end;

    [Test]
    procedure TestCreateSeminar2()
    var
        Seminar: Record "CSD Seminar";
    begin
        PopulateSeminar(Seminar);
        asserterror Seminar.INSERT;
    end;

    // [Test]
    // procedure CreateSeminarRegistration()
    // var
    //     SeminarReg: Record "CSD Seminar Reg. Header";
    // begin
    //     PopulateSeminarRegistration(SeminarReg, false);
    // end;

    // [Test]
    // procedure CreateSeminarRegistration2()
    // var
    //     Seminar: Record "CSD Seminar";
    //     SeminarReg: Record "CSD Seminar Reg. Header";
    // begin
    //     Seminar.Get('SOLDEV');
    //     Seminar.Blocked := true;
    //     Seminar.Modify();
    //     PopulateSeminarRegistration(SeminarReg, true);
    // end;

    // [Test]
    // procedure CreateSeminarRegistration3()
    // var
    //     Seminar: Record "CSD Seminar";
    //     SeminarReg: Record "CSD Seminar Reg. Header";
    // begin
    //     Seminar.Get('SOLDEV');
    //     Seminar.Blocked := true;
    //     Seminar.Modify();
    //     PopulateSeminarRegistration(SeminarReg, false);
    // end;

    local procedure PopulateSeminar(var inSeminar: Record "CSD Seminar") 
    begin
        inSeminar."No." := 'SOLDEV';
        inSeminar.Name := 'Solution Development';
        inSeminar.Validate("Gen. Prod. Posting Group", 'MISC');
        inSeminar."Maximum Participants" := 10;
        inSeminar."Minimum Participants" := 5;
        inSeminar."Seminar Duration" := 5;
    end;

    // local procedure PopulateSeminarRegistration(var inSeminarReg: Record "CSD Seminar Reg. Header"; TestError: Boolean)
    // var
    //     inSeminarRegLine: Record "CSD Seminar Registration Line";
    //     NextLineNo: Integer;
    // begin

    //     inSeminarReg.Insert(true);
    //     if TestError then begin
    //         asserterror inSeminarReg.Validate("Seminar No.", 'SOLDEV');
    //         exit;
    //     end else
    //         inSeminarReg.Validate("Seminar No.", 'SOLDEV');
    //     inSeminarReg.Validate("Instructor Resource No.", 'INSTR');
    //     inSeminarReg.Validate("Room Resource No.", 'Room 01');
    //     inSeminarReg.Modify();

    //     inSeminarRegLine."Document No." := inSeminarReg."No.";
    //     inSeminarRegLine."Line No." := NextLineNo;
    //     inSeminarRegLine."Bill-to Customer No." := '10000';
    //     inSeminarRegLine."Participant Contact No." := 'CT100140';
    //     inSeminarRegLine.Insert();
    // end;

}