# مثال 980666 — جملة: ناخد الكلمات غير the، نطبّق أول حرفين، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter nothe, map two, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980666-words-nothe-two-join.apl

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
      r.أضف(w[:2])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("radar list lazy"), "ra li la", "حالة 2")
تأكد_يساوي(ف("light fox list tent"), "li fo li te", "حالة 3")
تأكد_يساوي(ف("night forest planet over over code loop"), "ni fo pl ov ov co lo", "حالة 4")
تأكد_يساوي(ف("dog fox light ocean planet radar winter star forest"), "do fo li oc pl ra wi st fo", "حالة 5")
