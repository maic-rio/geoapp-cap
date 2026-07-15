namespace manute.pro;

using { cuid, managed, sap.common.CodeList } from '@sap/cds/common';

entity WorkOrders : cuid, managed {
  title       : String(100);
  description : String;
  status      : String enum { open; in_progress; closed; } default 'open';
  priority    : Integer @assert.range: [1, 5];
  equipment   : Association to Equipments;
  technician  : Association to Technicians;
  category    : Association to Categories;
}

entity Equipments : cuid, managed {
  name         : String(80);
  serialNumber : String(40);
  location     : String(100);
  category     : Association to Categories;
}

entity Technicians : cuid, managed {
  name        : String(80);
  email       : String;
  specialty   : String;
}

entity Categories : CodeList {
  key code     : String(10);
  description  : String;
}