using {com.miProject as miProject} from '../db/schema';

service CatalogService {
    entity Products       as projection on miProject.Products;
    entity Suppliers      as projection on miProject.Suppliers;
    entity UnitOfMeasures as projection on miProject.UnitOfMeasures;
    entity Category       as projection on miProject.Categories;
    entity Currency       as projection on miProject.Currencies;
    entity DimensionUnits as projection on miProject.DimensionUnits;
    entity SalesDate      as projection on miProject.SalesDate;
    entity Reviews        as projection on miProject.ProductReview;
    entity Months        as projection on miProject.Months;
    entity Orders         as projection on miProject.Orders;
    entity OrderItems     as projection on miProject.OrderItems;

}
