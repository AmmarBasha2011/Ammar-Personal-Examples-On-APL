# مثال 454332 — جملة: ناخد الكلمات غير the، نطبّق الحرف الأول كبير، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter nothe, map cap, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454332-words-nothe-cap-join.apl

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
    لو w != "the":
      r.أضف(w[0].علوي() + w[1:])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("radar"), "Radar", "حالة 2")
تأكد_يساوي(ف("forest apple summer light"), "Forest Apple Summer Light", "حالة 3")
تأكد_يساوي(ف("dog jumps light light apple light"), "Dog Jumps Light Light Apple Light", "حالة 4")
تأكد_يساوي(ف("eye summer orange pencil over bridge loop"), "Eye Summer Orange Pencil Over Bridge Loop", "حالة 5")
