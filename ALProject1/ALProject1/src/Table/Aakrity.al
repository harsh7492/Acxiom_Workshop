table 50002 MyTableA
{
    DataClassification = ToBeClassified;
    
    fields
    {
        field(1;Entry_no; Code[100])
        {
            DataClassification = ToBeClassified;
            
        }
        field(2;Name; Text[100])
        {
            DataClassification = ToBeClassified;
            
        }
    }
    
    keys
    {
        key(Key1; Entry_no)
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