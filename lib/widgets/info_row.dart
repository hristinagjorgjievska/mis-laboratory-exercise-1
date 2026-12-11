import 'package:material_ui/material_ui.dart';

class InfoRow extends StatelessWidget{
  final IconData iconData;
  final String text;

  const InfoRow({
    super.key,
    required this.iconData,
    required this.text
  });

  @override
  Widget build(BuildContext context){
    return Row(
      children: [
        Icon(iconData),
        const SizedBox(width: 10),
        Expanded(child: Text(text)),
      ],
    );
  }
}