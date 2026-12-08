codeunit 50146 "CSD Test Seminar Rummer"
{
    Subtype = TestRunner;
    TestIsolation = Codeunit;
    
    trigger OnRun()
    begin
        Codeunit.Run(Codeunit::"CSD Test Seminar");
    end;

}