page 60004 PageEmpSetupCard
{
    PageType = Card;
    SourceTable = "TableEmpSetup";
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Employee Setup';
    
    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Employee No. Series"; Rec."Employee No. Series")
                {
                    ApplicationArea = All;
                }

                field("Payroll Journal Template"; Rec."Payroll Journal Template")
                {
                    ApplicationArea = All;
                }

                field("Payroll Journal Batch"; Rec."Payroll Journal Batch")
                {
                    ApplicationArea = All;
                }

                field("Payroll Expense Account"; Rec."Payroll Expense Account")
                {
                    ApplicationArea = All;
                }

                field("Salary Payable Account"; Rec."Salary Payable Account")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

   
    trigger OnOpenPage()
begin
    Rec.Reset();
    if not Rec.Get('SETUP') then begin
        Rec.Init();
        Rec."Primary Key" := 'SETUP';
        Rec.Insert();
    end;
end;

}


    
//     actions
//     {
//         area(Processing)
//         {
//             action(ActionName)
//             {
                
//                 trigger OnAction()
//                 begin
                    
//                 end;
//             }
//         }
//     }
    
//     var
//         myInt: Integer;
// }