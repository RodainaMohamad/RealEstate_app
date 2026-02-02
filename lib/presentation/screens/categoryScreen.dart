import 'package:eqarat/localization/app_localizations.dart';
import 'package:eqarat/presentation/widgets/PropertyTypeCard.dart';
import 'package:flutter/material.dart';

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context).t('choose_property_type')),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          PropertyTypeCard(
            title: "فلل",
            image:
                "https://images.unsplash.com/photo-1613977257363-707ba934822f",
          ),
          PropertyTypeCard(
            title: "عقار تجاري",
            image:
                "https://images.unsplash.com/photo-1497366216548-37526070297c",
          ),
          PropertyTypeCard(
            title: "أراضي",
            image:
                "https://images.unsplash.com/photo-1501785888041-af3ef285b470",
          ),
          PropertyTypeCard(
            title: "عمارات وأبراج",
            image:
                "https://images.unsplash.com/photo-1501183638710-841dd1904471",
          ),
          PropertyTypeCard(
            title: "منازل",
            image:
                "https://images.unsplash.com/photo-1568605114967-8130f3a36994",
          ),
          PropertyTypeCard(
            title: "مزارع ومنتجعات",
            image:
                "https://images.unsplash.com/photo-1500530855697-b586d89ba3ee",
          ),
        ],
      ),
    );
  }
}
