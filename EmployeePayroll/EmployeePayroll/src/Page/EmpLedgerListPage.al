page 60003 PageEmpLedger
{
    PageType = List;
    SourceTable = "TableEmpLedger";
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Employee Ledger Entries';
    Editable = false;
    
    layout
    {
        area(Content)
        {
             repeater(Entries)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                }

                field("Employee No."; Rec."Employee No.")
                {
                    ApplicationArea = All;
                }

                field("First Name"; Rec."First Name")
                {
                    ApplicationArea = All;
                }

                field("Last Name"; Rec."Last Name")
                {
                    ApplicationArea = All;
                }

                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                }

                field("Salary Month"; Rec."Salary Month")
                {
                    ApplicationArea = All;
                }

                field("Gross Salary"; Rec."Gross Salary")
                {
                    ApplicationArea = All;
                }

                field("Deductions"; Rec."Deductions")
                {
                    ApplicationArea = All;
                }

                field("Net Salary"; Rec."Net Salary")
                {
                    ApplicationArea = All;
                }

                field(Posted; Rec.Posted)
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(PrintSlip)
            {
                Caption = 'Print Salary Slip';
                Image = Print;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    EmpLedger: Record "TableEmpLedger";
                begin
                    EmpLedger.Reset();
                    EmpLedger.Copy(Rec);
                    EmpLedger.SetRecFilter();

                    Report.RunModal(
                        Report::"ReportEmp",
                        true,
                        true,
                        EmpLedger);
                end;
            }

            action(DeleteSelected)
            {
                Caption = 'Delete Selected Entry';
                Image = Delete;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    if Rec.Posted then
                        Error('Posted ledger entries cannot be deleted.');

                    if Confirm('Do you want to delete this entry?', false) then
                        Rec.Delete(true);
                end;
            }
        }
    }

}
    // actions
    // {
    //     area(Processing)
    //     {
    //         action(ActionName)
    //         {
                
    //             trigger OnAction()
    //             begin
                    
    //             end;
    //         }
    //     }
    // }
    
    // var
    //     myInt: Integer;
