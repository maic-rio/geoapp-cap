using { manute.pro as db } from '../db/schema';

service MaintenanceService @(path: '/maintenance') {
  entity WorkOrders   as projection on db.WorkOrders
    actions { action closeOrder(); };

  entity Equipments   as projection on db.Equipments;
  entity Technicians  as projection on db.Technicians;

  @readonly entity Categories as projection on db.Categories;
}