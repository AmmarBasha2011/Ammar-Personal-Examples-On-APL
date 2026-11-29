# مثال 717883 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الحرف الأول كبير، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter manyv, map cap, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717883-words-manyv-cap-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("tent market purple"), "Market Purple", "حالة 2")
تأكد_يساوي(ف("list star data tent"), "Data", "حالة 3")
تأكد_يساوي(ف("tent river list window brown rocket moon"), "River Window Rocket Moon", "حالة 4")
تأكد_يساوي(ف("river light apple dog brown lazy"), "River Apple", "حالة 5")
