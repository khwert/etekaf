import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tasbih_etekaf/ui/my_colors.dart';
import 'package:tasbih_etekaf/provider/dhikr_provider.dart';
import 'package:tasbih_etekaf/ui/textstyle.dart';

class DialogAdd extends StatefulWidget {
  const DialogAdd({super.key});

  @override
  State<DialogAdd> createState() => _DialogAddState();
}

class _DialogAddState extends State<DialogAdd> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _addDhikr() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    final dhikrProvider = Provider.of<DhikrProvider>(context, listen: false);
    dhikrProvider.saveDhikr(text);
    Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.backColor(context),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            "إضافة ذكر",
            textAlign: TextAlign.center,
            style: quoteStyle(26, AppColors.textColor(context)),
          ),
          const SizedBox(height: 20),
          TextField(
            controller: _controller,
            autofocus: true,
            onChanged: (_) => setState(() {}),
            textAlign: TextAlign.right,
            textDirection: TextDirection.rtl,
            style: quoteStyle(22, AppColors.textColor(context)),
            maxLines: 3,
            minLines: 1,
            maxLength: 100,
            keyboardType: TextInputType.multiline,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _addDhikr(),
            decoration: InputDecoration(
              hintText: 'اسم الذكر (مثل: استغفر الله)',
              hintStyle: quoteStyle(
                  20, AppColors.textColor(context).withValues(alpha: 0.6)),
              contentPadding:
                  const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
              filled: true,
              fillColor: AppColors.accentColor(context).withValues(alpha: 0.1),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(
                  color: AppColors.accentColor(context),
                  width: 2,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(
                  color: AppColors.accentColor(context).withValues(alpha: 0.4),
                  width: 1,
                ),
              ),
              alignLabelWithHint: true,
            ),
            cursorColor: AppColors.accentColor(context),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 48,
            child: FilledButton(
              onPressed: () {
                _controller.text.trim().isEmpty ? null : _addDhikr();
              },
              style: FilledButton.styleFrom(
                backgroundColor: _controller.text.trim().isEmpty
                    ? AppColors.cardColor(context)
                    : AppColors.accentColor(context),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 0,
              ),
              child: Text(
                'إضافة',
                style: quoteStyle(20, AppColors.backColor(context)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
