page 60001 PageEmpMasterList
{
        PageType = List;
    SourceTable = "TableEmpMaster";
    ApplicationArea = All;
    UsageCategory = Lists;
    CardPageId = "PageEmpMasterCard"; // Links list to card page
    Editable = false;
    Caption = 'Employee Master List';

    
    layout
    {
        area(Content)
        {
                        repeater(Employees)
            {
                field("No."; Rec."No.")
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
                field(Department; Rec.Department)
                {
                    ApplicationArea = All;
                }
                field(Designation; Rec.Designation)
                {
                    ApplicationArea = All;
                }
                field(City; Rec.City)
                {
                    ApplicationArea = All;
                }
                field(State; Rec.State)
                {
                    ApplicationArea = All;
                }
                field("Basic Salary"; Rec."Basic Salary")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Net Salary"; Rec."Net Salary")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("PAN No."; Rec."PAN No.")
                {
                    ApplicationArea = All;
                }
                field("Aadhar No."; Rec."Aadhar No.")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action(ViewCard)
            {
                Caption = 'View Employee Card';
                Promoted = true;
                PromotedCategory = Process;
                Image = Card;
                RunObject = Page "PageEmpMasterCard";
                RunPageLink = "No." = field("No.");
            }
        }

        area(Processing)
        {
            action(PostPayroll)
            {
                Caption = 'Post Payroll';
                Promoted = true;
                PromotedCategory = Process;
                Image = Calculate;
                trigger OnAction()
                var
                    EmployeeCard: Page "PageEmpMasterCard";
                begin
                    // Open the Employee Card page for the selected employee
                    EmployeeCard.SetRecord(Rec);
                    EmployeeCard.Run();
                end;
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        if not Confirm(
            'Do you want to create a new Employee record?',
            false)
        then
            Error('Employee creation cancelled by user.');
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