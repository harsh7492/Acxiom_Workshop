tableextension 50001 My_Extension extends Item
{
    fields
    {
        field(50003; Aakrity; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(50004; Salary; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        // Add changes to table fields he
    }

    keys
    {
        // Add changes to keys here
    }

    fieldgroups
    {
        // Add changes to field groups here
    }

    var
        myInt: Integer;
}