report 50103 "CSD Customer Statement"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    //ProcessingOnly = true;
    DefaultRenderingLayout = LayoutName;

    dataset
    {
        dataitem(Customer; Customer)
        {
            RequestFilterFields = "No.", "Salesperson Code";
            column(No_; "No.")
            {
                IncludeCaption = true;
            }
            column(Name; "Name")
            {
                IncludeCaption = true;
            }
            column("Balance_LCY"; "Balance (LCY)")
            {
                IncludeCaption = true;
            }
            column("Salesperson_Code"; "Salesperson Code")
            {
                IncludeCaption = true;
            }
            dataitem("Customer Ledger Entry"; "Cust. Ledger Entry")
            {
                DataItemLink = "Customer No." = field("No.");
                column("Posting_Date"; "Posting Date")
                {
                    IncludeCaption = true;
                }
                column("Amount_LCY"; "Amount (LCY)")
                {
                    IncludeCaption = true;
                }
                column(Document_Type; "Document Type")
                {
                    IncludeCaption = true;
                }
                column(Document_No_; "Document No.")
                {
                    IncludeCaption = true;
                }
            }
        }
        dataitem("Company Information";"Company Information")
        {
            column(Picture;Picture)
            {

            }
            column(CompanyName;CompanyName())
            {
                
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
            LayoutFile = './Layouts/CustomerStatement.Rdl';
        }
    }

    var
        ShowDetails: Boolean;
}