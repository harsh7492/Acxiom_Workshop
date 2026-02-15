page 60002 PageEmpMasterCard
{
    PageType = Card;
    SourceTable = "TableEmpMaster";
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Employee Master Card';

    
    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General Information';
                field("No."; Rec."No.")
                {
                    Editable = false;
                    ApplicationArea = All;
                    trigger OnValidate()
                    begin
                        EnsureEmployeeExists();
                    end;
                }

                field("First Name"; Rec."First Name")
                {
                    ApplicationArea = All;
                    trigger OnValidate()
                    begin
                        EnsureEmployeeExists();
                    end;
                }

                field("Last Name"; Rec."Last Name")
                {
                    ApplicationArea = All;
                    trigger OnValidate()
                    begin
                        EnsureEmployeeExists();
                    end;
                }

                field(Department; Rec.Department) { ApplicationArea = All; }
                field(Designation; Rec.Designation) { ApplicationArea = All; }
            }

            group(Address)
            {
                Caption = 'Employee Address';
                field(Address1; Rec.Address) { ApplicationArea = All; }
                field("Address 2"; Rec."Address 2") { ApplicationArea = All; }
                field(City; Rec.City) { ApplicationArea = All; }
                field(State; Rec.State) { ApplicationArea = All; }
                field("Post Code"; Rec."Post Code") { ApplicationArea = All; }
                field("Country/Region Code"; Rec."Country/Region Code") { ApplicationArea = All; }
            }

            group(Salary)
            {
                Caption = 'Employee Salary';
                field("Basic Salary"; Rec."Basic Salary") { ApplicationArea = All; }
                field(HRA; Rec.HRA) { ApplicationArea = All; }
                field("Travelling Allowance"; Rec."Travelling Allowance") { ApplicationArea = All; }
                field(Incentive; Rec.Incentive) { ApplicationArea = All; }
                field("Other Allowance"; Rec."Other Allowance") { ApplicationArea = All; }
                field("PF Amount"; Rec."PF Amount") { ApplicationArea = All; }
                field("Net Salary"; Rec."Net Salary")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
            }

            group(Bank)
            {
                Caption = 'Bank Details';
                field("Bank Account No."; Rec."Bank Account No.") { ApplicationArea = All; }
                field("IFSC Code"; Rec."IFSC Code") { ApplicationArea = All; }
            }

            group(Tax)
            {
                Caption = 'Tax Information';
                field("PAN No."; Rec."PAN No.") { ApplicationArea = All; }
                field("Aadhar No."; Rec."Aadhar No.") { ApplicationArea = All; }
            }
        }

        area(FactBoxes)
        {
            part(EmployeePicture; "Employee Picture")
            {
                ApplicationArea = All;
                Caption = 'Employee Picture';
                SubPageLink = "No." = field("No.");
            }
        }
    }

    actions
{
    area(Processing)
    {
        action(PostPayroll)
        {
            Caption = 'Post Payroll';
            Image = Post;
            Promoted = true;
            PromotedCategory = Process;

            trigger OnAction()
var
    EmpLedger: Record "TableEmpLedger";
    CheckLedger: Record "TableEmpLedger";
    LastLedger: Record "TableEmpLedger";
    NextEntryNo: Integer;
begin
    // 🔹 Check: Already Posted or not
    CheckLedger.Reset();
    CheckLedger.SetRange("Employee No.", Rec."No.");
    CheckLedger.SetRange("Salary Month", Today); // agar month field alag hai to change karo
    CheckLedger.SetRange(Posted, true);

    if CheckLedger.FindFirst() then
        Error(
            'Payroll already posted for Employee %1 for this month.',
            Rec."No."
        );

    // 🔹 Generate Entry No.
    LastLedger.Reset();
    if LastLedger.FindLast() then
        NextEntryNo := LastLedger."Entry No." + 1
    else
        NextEntryNo := 1;

    // 🔹 Insert Ledger Entry
    EmpLedger.Init();
    EmpLedger."Entry No." := NextEntryNo;
    EmpLedger."Employee No." := Rec."No.";
    EmpLedger."First Name" := Rec."First Name";
    EmpLedger."Last Name" := Rec."Last Name";
    EmpLedger."Posting Date" := Today;
    EmpLedger."Salary Month" := Today;
    EmpLedger."Gross Salary" := Rec."Net Salary";
    EmpLedger."Net Salary" := Rec."Net Salary";
    EmpLedger.Posted := true;

    EmpLedger.Insert(true);

    Message('Payroll posted successfully.');
end;


        }
    }
}


    local procedure EnsureEmployeeExists()
    var
        StdEmp: Record Employee;
        EmpPostingGrp: Record "Employee Posting Group";
        FirstName: Text[100];
        LastName: Text[100];
    begin
        if (Rec."No." = '') or (Rec."First Name" = '') then
            exit;

        FirstName := Rec."First Name";
        LastName := Rec."Last Name";

        if StdEmp.Get(Rec."No.") then begin
            if StdEmp."Last Name" = '' then
                StdEmp.Validate("Last Name", LastName);

            if StdEmp."First Name" = '' then
                StdEmp.Validate("First Name", FirstName);

            StdEmp.Modify(true);
        end else begin
            StdEmp.Init();
            StdEmp.Validate("No.", Rec."No.");
            StdEmp.Validate("First Name", FirstName);
            StdEmp.Validate("Last Name", LastName);

            if EmpPostingGrp.FindFirst() then
                StdEmp.Validate("Employee Posting Group", EmpPostingGrp.Code);

            StdEmp.Insert(true);
        end;
    end;

    local procedure GetNextLineNo(JournalTemplate: Code[10]; JournalBatch: Code[10]): Integer
    var
        GenJnlLine: Record "Gen. Journal Line";
    begin
        GenJnlLine.Reset();
        GenJnlLine.SetRange("Journal Template Name", JournalTemplate);
        GenJnlLine.SetRange("Journal Batch Name", JournalBatch);
        if GenJnlLine.FindLast() then
            exit(GenJnlLine."Line No." + 10000)
        else
            exit(10000);
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        if not Confirm('Do you want to create a new Employee record?', false) then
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