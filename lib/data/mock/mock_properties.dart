import 'package:eqarat/data/models/property_model.dart';

const List<Property> mockProperties = [
  Property(
    id: 'p1',
    title: 'Modern Downtown Apartment',
    titleAr: 'شقة حديثة في وسط المدينة',
    location: 'North District',
    locationAr: 'حي الشمالية',
    category: 'apartment',
    imageUrl:
        'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?q=80&w=1000&auto=format&fit=crop',
    bedrooms: 4,
    areaSqm: 50,
    priceUsd: 5000,
  ),
  Property(
    id: 'p2',
    title: 'Palm View Villa',
    titleAr: 'فيلا بإطلالة النخيل',
    location: 'Palm Heights',
    locationAr: 'مرتفعات النخيل',
    category: 'villa',
    imageUrl:
        'https://images.unsplash.com/photo-1568605114967-8130f3a36994?q=80&w=1000&auto=format&fit=crop',
    bedrooms: 5,
    areaSqm: 320,
    priceUsd: 175000,
  ),
  Property(
    id: 'p3',
    title: 'Smart Office Space',
    titleAr: 'مساحة مكتبية ذكية',
    location: 'Business Bay',
    locationAr: 'خليج الأعمال',
    category: 'commercial',
    imageUrl:
        'https://images.unsplash.com/photo-1497366216548-37526070297c?q=80&w=1000&auto=format&fit=crop',
    bedrooms: 0,
    areaSqm: 210,
    priceUsd: 98000,
  ),
  Property(
    id: 'p4',
    title: 'Corner Land Plot',
    titleAr: 'قطعة أرض زاوية',
    location: 'Green Belt',
    locationAr: 'الحزام الأخضر',
    category: 'land',
    imageUrl:
        'https://images.unsplash.com/photo-1501785888041-af3ef285b470?q=80&w=1000&auto=format&fit=crop',
    bedrooms: 0,
    areaSqm: 600,
    priceUsd: 64000,
  ),
];
