namespace com.miProject;

// entity Customer {
//     key ID    : Integer;
//         Name  : String;
//         Email : String;
// };

define type Name        : String(20);

type Address {
    Stree      : String;
    City       : String;
    State      : String(2);
    PostalCode : String(5);
    Country    : String(3)
};

type EmailsAddresses_01 : array of {
    kind  : String;
    email : String;

};

type Gender             : String enum {
    male;
    female;
}

entity Orders {
    key ID       : UUID;
        Date     : Date;
        Customer : String;
        Item     : Composition of many OrderItems
                       on Item.Order = $self;
        // Item     : Composition of many {
        //                key Position : UUID;
        //                    Order    : Association to Orders;
        //                    Product  : Association to Products;
        //                    Quantity : Integer;
        //            }
        
// ClientGender : Gender;
// status       : Integer enum {
//     submitted = 1;
//     fulfiller = 2;
//     shipped = 3;
//     cancel = -1
// };
// Priority     : String @assert.range enum {
//     high;
//     medium;
//     low
// }
}

entity OrderItems {
    key ID       : UUID;
        Order    : Association to Orders;
        Product  : Association to Products;
        Quantity : Integer;
}

entity Emails {
    email_01 : EmailsAddresses_01;
}

entity Products {
    key ID               : UUID;
        Name             : String default 'NoName';
        Description      : String;
        ImageUrl         : String;
        ReleaseDate      : DateTime default $now;
        DiscontinuedDate : DateTime;
        Price            : Decimal(16, 2);
        Height           : Decimal(16, 2);
        Width            : Decimal(16, 2);
        Depth            : Decimal(16, 2);
        Quantity         : Decimal(16, 2);
        Supplier         : Association to one Suppliers;
        UnitOfMeasure    : Association to UnitOfMeasures;
        Currency         : Association to Currencies;
        DimensionUnit    : Association to DimensionUnits;
        Category         : Association to Categories;
        ToSalesDate      : Association to many SalesDate
                               on ToSalesDate.Product = $self;
        Reviews          : Association to many ProductReview
                               on Reviews.Product = $self;
// supplier_Id      : UUID;
// ToSupplier       : Association to one Suppliers
//                        on ToSupplier.ID = supplier_Id;
// UnitOfMeasure_Id: String(2);
// ToUnitOfMeasure: Association to UnitOfMeasures
//                     on ToUnitOfMeasure.ID = UnitOfMeasure_Id;


};

entity Suppliers {
    key ID      : UUID;
        Name    : String;
        Address : Address;
        Email   : String;
        Phone   : String;
        Fax     : String;
        Product : Association to many Products
                      on Product.Supplier = $self;

};


entity Categories {
    key ID   : String(1);
        Name : String;
};

entity StockAvailability {
    key Id          : Integer;
        Description : String;
};

entity Currencies {
    key ID          : String(3);
        Description : String;

};

entity UnitOfMeasures {
    key ID          : String(2);
        Description : String;
};

entity DimensionUnits {
    key ID          : String(2);
        Description : String;
};

entity Months {
    key ID               : String(2);
        Description      : String;
        ShortDescription : String(3);
};

entity ProductReview {
    key ID      : UUID;
        Name    : String;
        Rating  : Integer;
        Comment : String;
        Product : Association to Products
};

entity SalesDate {
    key ID            : UUID;
        DeliveryDate  : DateTime;
        Revenue       : Decimal(16, 2);
        Product       : Association to Products;
        Currency      : Association to Currencies;
        DeliveryMonth : Association to Months;


};

entity SelProducts  as select from Products;

entity SelProducts1 as
    select from Products
    left join ProductReview
        on Products.Name = ProductReview.Name
    {

        Rating,
        Products.Name,
        sum(Price) as TotalPrice
    }
    group by
        Rating,
        Products.Name
    order by
        Rating;

entity ProjProducts as projection on Products;

// entity ParamProducts(pName: String) as
//     select from Products {
//         Name,
//         Price,
//         Quantity

//     }
//     where
//         Name = :pName;

// entity ProjParamProducts(pName:String) as projection on Products where Name =:pName;

extend Products with {
    PriceCondition     : String(2);
    PriceDetermination : String(3);

}

entity Course {
    key ID      : UUID;
        Student : Association to many StudentCourse
                      on Student.Course = $self
}

entity Student {
    key ID     : UUID;
        Course : Association to many StudentCourse
                     on Course.Student = $self

}

entity StudentCourse {
    key ID      : UUID;
        Student : Association to many Student;
        Course  : Association to many Course;

}

// entity Car {
//     key ID                 : UUID;
//         name               : String;
//         virtual discount_1 : Decimal;
//         virtual discount_2 : Decimal;

// }
