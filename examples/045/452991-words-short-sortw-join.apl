# مثال 452991 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق حروف الكلمة مرتبة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter short, map sortw, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452991-words-short-sortw-join.apl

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
    لو طول(w) < 5:
      r.أضف("".ضم(sorted(w)))
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("kayak light brown"), "", "حالة 2")
تأكد_يساوي(ف("pencil tent stone bridge data"), "entt aadt", "حالة 3")
تأكد_يساوي(ف("tent window fox planet radar"), "entt fox", "حالة 4")
تأكد_يساوي(ف("list loop pencil dog window fox moon rocket silver"), "ilst loop dgo fox mnoo", "حالة 5")
