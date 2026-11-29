# مثال 191863 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الحرف الأول كبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter manyv, map cap, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191863-words-manyv-cap-revorder.apl

# نقسم الجملة لكلمات
# نفلتر ونحوّل ونجمع

دالة تأكد_يساوي(فعلي, متوقع, اسم):
  لو فعلي != متوقع:
    اطبع "فشل:", اسم
    اطبع "  متوقع:", متوقع
    اطبع "  فعلي:", فعلي
    قياسي_نظام_اخرج(1)
  اطبع "ناجح:", اسم

دالة ف(s):
  r = []
  لكل w في s.تقسيم():
    لو طول([c لكل c في w لو c في "aeiou"]) > 1:
      r.أضف(w[0].علوي() + w[1:])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("window data list"), ["Data", "Window"], "حالة 2")
تأكد_يساوي(ف("level purple planet item winter forest"), ["Forest", "Winter", "Item", "Planet", "Purple", "Level"], "حالة 3")
تأكد_يساوي(ف("jumps brown stone dog level apple winter"), ["Winter", "Apple", "Level", "Stone"], "حالة 4")
تأكد_يساوي(ف("radar fox moon the moon ocean moon"), ["Moon", "Ocean", "Moon", "Moon", "Radar"], "حالة 5")
