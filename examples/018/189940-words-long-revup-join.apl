# مثال 189940 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق العكس بحروف كبيرة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter long, map revup, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/018/189940-words-long-revup-join.apl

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
    لو طول(w) > 4:
      r.أضف(w[::-1].علوي())
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("stone banana lazy"), "ENOTS ANANAB", "حالة 2")
تأكد_يساوي(ف("the loop moon level"), "LEVEL", "حالة 3")
تأكد_يساوي(ف("tent tent night star orange silver pencil"), "THGIN EGNARO REVLIS LICNEP", "حالة 4")
تأكد_يساوي(ف("item eye stone stone the list tree cloud moon"), "ENOTS ENOTS DUOLC", "حالة 5")
