table 60001 TableEmpSetup
{
    DataClassification = ToBeClassified;
    
    
        fields
    {
        field(1; "Primary Key"; Code[10])
        {
            DataClassification = SystemMetadata;
            Editable = false;
        }

        field(2; "Employee No. Series"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }

        field(3; "Payroll Journal Template"; Code[10])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Gen. Journal Template".Name;
        }

        field(4; "Payroll Journal Batch"; Code[10])
        {
            DataClassification = ToBeClassified;
            TableRelation =
                "Gen. Journal Batch".Name
                where("Journal Template Name" = field("Payroll Journal Template"));
        }

        field(5; "Payroll Expense Account"; Code[20])
        {
            TableRelation = "G/L Account"."No.";
            DataClassification = ToBeClassified;
        }

        field(6; "Salary Payable Account"; Code[20])
        {
            TableRelation = "G/L Account"."No.";
            DataClassification = ToBeClassified;
        }

    }
    
    keys
    {
        key(Key1; "Primary Key")
        {
            Clustered = true;
        }
    }
    
    fieldgroups
    {
        // Add changes to field groups here
    }
    
    var
        myInt: Integer;
    
    trigger OnInsert()
    begin
        
    end;
    
    trigger OnModify()
    begin
        
    end;
    
    trigger OnDelete()
    begin
        
    end;
    
    trigger OnRename()
    begin
        
    end;
    
}