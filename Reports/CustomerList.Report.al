report 50102 "CSD Customer List"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    //ProcessingOnly = true;
    DefaultRenderingLayout = LayoutName;

    dataset
    {
        dataitem(Customer; Customer)
        {
            RequestFilterFields = "No.","Salesperson Code";
            column(No_;"No.")
            {
                Caption = 'No.';    
            }
            column(Name;"Name")
            {
                Caption = 'Name';
            }
            column("Balance_LCY";"Balance (LCY)")
            {
                Caption = 'Balance (LCY)';  
            }
            column("Salesperson_Code";"Salesperson Code")
            {
                Caption = 'Salesperson Code';
            }
         }
    }

    requestpage
    {
        AboutTitle = 'Teaching tip title';
        AboutText = 'Teaching tip content';
        layout
        {
            area(Content)
            {
                group(Options)
                {
                    field(ShowDetails; ShowDetails)
                    {

                    }
                }
            }
        }

    }

    rendering
    {
        layout(LayoutName)
        {
            Type = RDLC;
            LayoutFile = './Layouts/CustomerList.Rdl';
        }
    }

    var
        ShowDetails: Boolean;
}