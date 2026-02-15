table 80001 TableEmpledger
{
    DataClassification = ToBeClassified;
    
    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            Editable = false;
        }

        field(2; "Employee No."; Code[20])
        {
            Caption = 'Employee No.';
            TableRelation = "TableEmpMaster"."No.";
        }

        field(3; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
        }

        field(4; "Salary Month"; Date)
        {
            Caption = 'Salary Month';
        }

        field(5; "Gross Salary"; Decimal)
        {
            Caption = 'Gross Salary';
        }

        field(6; Deductions; Decimal)
        {
            Caption = 'Deductions';
        }

        field(7; "Net Salary"; Decimal)
        {
            Caption = 'Net Salary';
        }

        field(8; Posted; Boolean)
        {
            Caption = 'Posted';
            Editable = false;
        }

        field(9; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }

        field(10; "First Name"; Text[100])
        {
            Caption = 'First Name';
        }

        field(11; "Last Name"; Text[100])
        {
            Caption = 'Last Name';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }

        key(Employee; "Employee No.", "Posting Date")
        {
        }
    }

   
    trigger OnInsert()
var
    LastLedger: Record TableEmpLedger;
begin
    if "Entry No." = 0 then begin
        LastLedger.Reset();
        if LastLedger.FindLast() then
            "Entry No." := LastLedger."Entry No." + 1
        else
            "Entry No." := 1;
    end;
end;

}
    
    
//     keys
//     {
//         key(Key1; MyField)
//         {
//             Clustered = true;
//         }
//     }
    
//     fieldgroups
//     {
//         // Add changes to field groups here
//     }
    
//     var
//         myInt: Integer;
    
//     trigger OnInsert()
//     begin
        
//     end;
    
//     trigger OnModify()
//     begin
        
//     end;
    
//     trigger OnDelete()
//     begin
        
//     end;
    
//     trigger OnRename()
//     begin
        
//     end;
    
// }